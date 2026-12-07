"""Test print of the connector seat (a corner of the box) and of its fork, in stl/jack_seat_test.stl.

Plain Python, no Fusion needed. The sizes are read from build_synoptic.py; the shape repeats the
"seat of the DC jack" block of that script. Run: python make_jack_test.py

The file holds closed shells: the seat on its base, the side wall with the round hole (they overlap
slightly and the slicer merges them) and the fork, lying flat beside them.
"""
import ast
import collections
import math
import os
import struct

HERE = os.path.dirname(os.path.abspath(__file__))
tree = ast.parse(open(os.path.join(HERE, 'build_synoptic.py'), encoding='utf-8').read())
c = {}
for node in tree.body:
    name = getattr(getattr(node, 'targets', [None])[0], 'id', '')
    if name.startswith('JACK_') or name in ('RIM', 'LEDGE', 'BACK_T'):
        c[name] = ast.literal_eval(node.value)

OUT = os.path.join(HERE, 'stl', 'jack_seat_test.stl')
LENGTH, HALF_WIDTH, HEIGHT = 40.0, 12.0, 16.0   # mm: from the side wall, around the seat, from the back
STEP = 0.01                                     # a step in the outline is a very short slope
wall, floor = c['RIM'] + c['LEDGE'], c['BACK_T']
profile, thick = c['JACK_PROFILE'], c['JACK_WALL']
seat_end, half_end = profile[-1]
top = floor + c['JACK_SEAT_H']
groove_start = c['JACK_STOP_X']
groove_end = groove_start + c['JACK_FORK_T'] + c['JACK_FORK_PLAY']


def half_at(x):
    for (x0, h0), (x1, h1) in zip(profile, profile[1:]):
        if x0 <= x <= x1:
            return h0 + (h1 - h0) * (x - x0) / (x1 - x0)
    return half_end if x > seat_end else profile[0][1]


# stations along x: (x, half inner width, half outer width)
stations = []


def station(x, inner, outer):
    if stations and x <= stations[-1][0]:
        x = stations[-1][0] + STEP
    stations.append((x, inner, outer))


for x in sorted({0.0, wall, *(p[0] for p in profile if p[0] < c['JACK_BLOCK_X'])}):
    station(x, half_at(x), half_at(x) + thick)
bx, bh = c['JACK_BLOCK_X'], c['JACK_BLOCK_HALF']
station(bx, half_at(bx), half_at(bx) + thick)
station(bx, half_at(bx), bh)
station(groove_start, half_end, bh)
station(groove_start, half_end + c['JACK_GROOVE'], bh)
station(groove_end, half_end + c['JACK_GROOVE'], bh)
station(groove_end, half_end, bh)
station(seat_end, half_end, bh)
station(LENGTH, half_end, bh)

triangles = []


def triangle(p, q, r):
    g = [q[i] - p[i] for i in range(3)]
    h = [r[i] - p[i] for i in range(3)]
    n = [g[1] * h[2] - g[2] * h[1], g[2] * h[0] - g[0] * h[2], g[0] * h[1] - g[1] * h[0]]
    size = math.sqrt(sum(v * v for v in n))
    assert size > 1e-9, 'degenerate triangle'
    triangles.append(([v / size for v in n], p, q, r))


def quad(a, b, d, e):
    triangle(a, b, d)
    triangle(a, d, e)


def blocks(counts, solid, point):
    """Outer surface of the solid blocks of a (possibly deformed) grid."""
    full = {(i, j, k) for i in range(counts[0]) for j in range(counts[1]) for k in range(counts[2])
            if solid(i, j, k)}
    for cell in sorted(full):
        for axis in range(3):
            u, v = (axis + 1) % 3, (axis + 2) % 3
            for side in (0, 1):
                neighbour = list(cell)
                neighbour[axis] += 1 if side else -1
                if tuple(neighbour) in full:
                    continue
                corners = []
                for du, dv in ((0, 0), (1, 0), (1, 1), (0, 1)):
                    n = list(cell)
                    n[axis] += side
                    n[u] += du
                    n[v] += dv
                    corners.append(tuple(round(value, 4) for value in point(*n)))
                quad(*(corners if side else corners[::-1]))


# base of the box and seat
zs = [0.0, floor, top]


def seat_point(i, j, k):
    x, inner, outer = stations[i]
    return x, (-HALF_WIDTH, -outer, -inner, inner, outer, HALF_WIDTH)[j] + HALF_WIDTH, zs[k]


blocks((len(stations) - 1, 5, 2),
       lambda i, j, k: k == 0 or (j in (1, 3) and wall <= stations[i][0] and stations[i + 1][0] <= seat_end),
       seat_point)

# side wall with the round hole: a rectangle around a circle, joined by strips
radius, cy, cz = c['JACK_HOLE_D'] / 2, HALF_WIDTH, floor + c['JACK_AXIS']
low, high = (0.0, floor - 0.05), (2 * HALF_WIDTH, HEIGHT)
angles = {2 * math.pi * i / 72 for i in range(72)}
angles |= {math.atan2(z - cz, y - cy) % (2 * math.pi) for y in (low[0], high[0]) for z in (low[1], high[1])}
ring = []
for a in sorted(angles):
    dy, dz = math.cos(a), math.sin(a)
    limits = []
    if abs(dy) > 1e-9:
        limits.append(((high[0] if dy > 0 else low[0]) - cy) / dy)
    if abs(dz) > 1e-9:
        limits.append(((high[1] if dz > 0 else low[1]) - cz) / dz)
    far = min(limits)
    ring.append(((round(cy + radius * dy, 4), round(cz + radius * dz, 4)),
                 (round(cy + far * dy, 4), round(cz + far * dz, 4))))
for (i0, o0), (i1, o1) in zip(ring, ring[1:] + ring[:1]):
    front, back = (lambda p: (0.0, *p)), (lambda p: (wall + STEP, *p))
    quad(front(i0), front(i1), front(o1), front(o0))        # normal towards -x
    quad(back(i0), back(o0), back(o1), back(i1))            # +x
    quad(front(o0), front(o1), back(o1), back(o0))          # outside
    quad(front(i0), back(i0), back(i1), front(i1))          # hole

# fork, lying flat beside the test piece
half_fork = half_end + c['JACK_GROOVE'] - 0.15
across = [-half_fork, -c['JACK_NOTCH_W'] / 2, c['JACK_NOTCH_W'] / 2, half_fork]
up = [0.0, c['JACK_NOTCH_H'], c['JACK_FORK_H']]
blocks((3, 2, 1), lambda i, j, k: j == 1 or i != 1,
       lambda i, j, k: (LENGTH / 2 + across[i], 2 * HALF_WIDTH + 4 + up[j], (0.0, c['JACK_FORK_T'])[k]))

used = collections.Counter((t[1 + i], t[1 + (i + 1) % 3]) for t in triangles for i in range(3))
bad = sum(1 for (a, b), n in used.items() if n != 1 or used.get((b, a)) != 1)
assert bad == 0, 'open or doubled edges: %d' % bad
volume = sum((a[0] * (b[1] * d[2] - b[2] * d[1]) - a[1] * (b[0] * d[2] - b[2] * d[0])
              + a[2] * (b[0] * d[1] - b[1] * d[0])) / 6 for _, a, b, d in triangles)
with open(OUT, 'wb') as f:
    f.write(b'connector seat test piece and fork'.ljust(80, b' ') + struct.pack('<I', len(triangles)))
    for normal, *corners in triangles:
        f.write(struct.pack('<12fH', *normal, *(v for p in corners for v in p), 0))
print('triangles %d, volume %.2f cm3, open edges %d, hole d %.1f at %.1f above the seat floor'
      % (len(triangles), volume / 1000, bad, c['JACK_HOLE_D'], c['JACK_AXIS']))
