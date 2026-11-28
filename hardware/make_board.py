"""Generate synoptic.brd (EAGLE 9 XML) matching synoptic.sch: placement and two layer routing.

The board is 150 x 100 mm with four M3 holes 4 mm from the corners (as the standoffs of the box).
Before ordering it, measure the distance between the two pin rows of the ESP32 DevKit (25.4 mm here).

Run with: python make_board.py   (after make_schematic.py)
"""
import heapq
import math
import os
import random
from xml.etree import ElementTree as ET
from xml.sax.saxutils import quoteattr as q

import make_schematic as sch

HERE = os.path.dirname(os.path.abspath(__file__))
BOARD_W, BOARD_H = 150.0, 100.0
G = 0.635                   # routing grid, mm
CLEARANCE = 0.25
SIGNAL_W, POWER_W = 0.4, 0.9
VIA_D, VIA_DRILL = 1.2, 0.6
EDGE = 1.0
HOLES = [(4, 4), (BOARD_W - 4, 4), (4, BOARD_H - 4), (BOARD_W - 4, BOARD_H - 4)]
HOLE_DRILL, HOLE_KEEP = 3.2, 3.2    # radius kept free around a hole for the screw head
POWER = ('+5V', 'GND')


def snap(v):
    return round(round(v / G) * G, 4)


def placement(channels):
    """reference -> (x, y)"""
    pos = {'M1': (21, 54), 'J22': (21, 12), 'C7': (36, 14), 'R43': (40, 85)}
    for chip in range(1, 7):
        row, col = (chip - 1) // 3, (chip - 1) % 3
        x0, y = 43 + col * 34, 66 if row == 0 else 35
        pos[f'U{chip}'] = (x0 + 5, y)
        pos[f'C{chip}'] = (x0 + 5, y + 14)
        mine = [c for c in channels if c['chip'] == chip]
        for k, c in enumerate(mine):
            for j, ref in enumerate((f'R{2 * c["n"] - 1}', f'R{2 * c["n"]}')):
                pos[ref] = (x0 + 21, y + 9.5 - (2 * k + j) * 2.7)
    # LED connectors along the top and bottom edges
    for c in channels:
        n = c['n']
        pos[f'J{n}'] = (46.5 + (n - 1) * 8.4, 91.5) if n <= 12 else (47 + (n - 13) * 10.5, 9)
    return {ref: (snap(x), snap(y)) for ref, (x, y) in pos.items()}


def netlist(sheets, devices):
    """parts: ref -> (package, value); nets: name -> [(ref, pad)]."""
    parts, nets = {}, {}
    for sheet in sheets:
        for ref, dev, value, _, _ in sheet['parts']:
            parts[ref] = (devices[dev][1], value, devices[dev][3])
        connections = [(ref, pin, net) for ref, pin, net in sheet['stubs']]
        for net, a, b in sheet['links']:
            connections += [(a[0], a[1], net), (b[0], b[1], net)]
        for ref, pin, net in connections:
            nets.setdefault(net, []).append((ref, parts[ref][2][pin]))
    return parts, nets


class Router:
    def __init__(self):
        self.nx, self.ny = int(BOARD_W / G) + 1, int(BOARD_H / G) + 1
        # for each kind of copper to be added: who forbids each cell (0 free, net id, -1 nobody may)
        self.kinds = {'signal': SIGNAL_W / 2, 'power': POWER_W / 2, 'via': VIA_D / 2}
        self.block = {k: [[0] * (self.nx * self.ny) for _ in range(2)] for k in self.kinds}
        edge_cells = [(i, j) for i in range(self.nx) for j in range(self.ny)]
        for kind, half in self.kinds.items():
            for i, j in edge_cells:
                x, y = i * G, j * G
                if min(x, y, BOARD_W - x, BOARD_H - y) < EDGE + half:
                    for layer in range(2):
                        self.block[kind][layer][j * self.nx + i] = -1
        for x, y in HOLES:
            self.mark(x, y, HOLE_KEEP, -1, (0, 1))

    def mark(self, x, y, radius, net, layers):
        for kind, half in self.kinds.items():
            reach = radius + half + CLEARANCE
            for j in range(max(0, int((y - reach) / G)), min(self.ny, int((y + reach) / G) + 2)):
                for i in range(max(0, int((x - reach) / G)), min(self.nx, int((x + reach) / G) + 2)):
                    if math.hypot(i * G - x, j * G - y) < reach - 1e-6:
                        for layer in layers:
                            cell = self.block[kind][layer]
                            k = j * self.nx + i
                            cell[k] = net if cell[k] in (0, net) else -1

    def search(self, sources, targets, net, kind):
        """A* from a set of (layer, cell) to another one; returns the list of nodes or None."""
        grid, vias = self.block[kind], self.block['via']
        nx = self.nx
        goals = [(k % nx, k // nx) for _, k in targets]
        gx, gy = sum(g[0] for g in goals) / len(goals), sum(g[1] for g in goals) / len(goals)
        spread = max(abs(g[0] - gx) + abs(g[1] - gy) for g in goals)

        def estimate(k):
            return max(0.0, abs(k % nx - gx) + abs(k // nx - gy) - spread) * 0.9

        best = {s: 0.0 for s in sources}
        parent = {s: None for s in sources}
        queue = [(estimate(s[1]), 0.0, s) for s in sources]
        heapq.heapify(queue)
        steps = ((1, 1.0), (-1, 1.0), (nx, 1.0), (-nx, 1.0),
                 (nx + 1, 1.414), (nx - 1, 1.414), (-nx + 1, 1.414), (-nx - 1, 1.414))
        while queue:
            _, cost, node = heapq.heappop(queue)
            if cost > best[node]:
                continue
            if node in targets:
                path = []
                while node is not None:
                    path.append(node)
                    node = parent[node]
                return path[::-1]
            layer, k = node
            moves = []
            for step, length in steps:
                m = k + step
                if 0 <= m < len(grid[layer]) and abs(m % nx - k % nx) <= 1 and grid[layer][m] in (0, net):
                    moves.append(((layer, m), length))
            if vias[0][k] in (0, net) and vias[1][k] in (0, net):
                moves.append(((1 - layer, k), 8.0))
            for nxt, length in moves:
                total = cost + length
                if total < best.get(nxt, 1e18):
                    best[nxt] = total
                    parent[nxt] = node
                    heapq.heappush(queue, (total + estimate(nxt[1]), total, nxt))
        return None


def route(parts, nets, pads, order):
    """pads: (ref, pad) -> (x, y, diameter). Returns (tracks, vias, failed net or None)."""
    router = Router()
    ids = {name: i + 1 for i, name in enumerate(nets)}
    owner = {key: ids[name] for name, keys in nets.items() for key in keys}
    for key, (x, y, d) in pads.items():
        router.mark(x, y, d / 2, owner.get(key, -1), (0, 1))
    tracks, vias = [], []
    for name in order:
        net = ids[name]
        kind, width = ('power', POWER_W) if name in POWER else ('signal', SIGNAL_W)
        cell = {key: int(round(pads[key][1] / G)) * router.nx + int(round(pads[key][0] / G)) for key in nets[name]}
        remaining = list(nets[name])
        first = remaining.pop(0)
        tree = {(0, cell[first]), (1, cell[first])}
        while remaining:
            anchor = [(k % router.nx, k // router.nx) for _, k in tree]
            remaining.sort(key=lambda key: min(abs(cell[key] % router.nx - a) + abs(cell[key] // router.nx - b)
                                               for a, b in anchor))
            key = remaining.pop(0)
            targets = {(0, cell[key]), (1, cell[key])}
            path = router.search(tree, targets, net, kind)
            if path is None and kind == 'power':         # squeeze with a thin track
                path = router.search(tree, targets, net, 'signal')
                used = SIGNAL_W
            else:
                used = width
            if path is None:
                return tracks, vias, name
            point = lambda node: (round(node[1] % router.nx * G, 4), round(node[1] // router.nx * G, 4))
            for a, b in zip(path, path[1:]):
                (ax, ay), (bx, by) = point(a), point(b)
                if a[0] != b[0]:
                    vias.append((name, ax, ay))
                    router.mark(ax, ay, VIA_D / 2, net, (0, 1))
                    continue
                tracks.append((name, a[0], ax, ay, bx, by, used))
                for f in (0, 0.5, 1):
                    router.mark(ax + (bx - ax) * f, ay + (by - ay) * f, used / 2, net, (a[0],))
            # the exact pad centre may be off grid
            x, y, _ = pads[key]
            end = point(path[-1])
            if math.hypot(end[0] - x, end[1] - y) > 1e-3:
                tracks.append((name, path[-1][0], end[0], end[1], x, y, used))
            tree.update(path)
            tree.update(targets)
        x, y, _ = pads[first]
        grid_point = (round(cell[first] % router.nx * G, 4), round(cell[first] // router.nx * G, 4))
        if math.hypot(grid_point[0] - x, grid_point[1] - y) > 1e-3:
            for layer in (0, 1):
                if any(t[0] == name and t[1] == layer and (t[2], t[3]) == grid_point for t in tracks):
                    tracks.append((name, layer, x, y, grid_point[0], grid_point[1], SIGNAL_W))
    return tracks, vias, None


def segment_distance(a, b, c, d):
    def point_segment(p, u, v):
        dx, dy = v[0] - u[0], v[1] - u[1]
        t = 0 if dx == dy == 0 else max(0, min(1, ((p[0] - u[0]) * dx + (p[1] - u[1]) * dy) / (dx * dx + dy * dy)))
        return math.hypot(p[0] - u[0] - t * dx, p[1] - u[1] - t * dy)

    def side(p, u, v):
        return (v[0] - u[0]) * (p[1] - u[1]) - (v[1] - u[1]) * (p[0] - u[0])

    if side(a, c, d) * side(b, c, d) < 0 and side(c, a, b) * side(d, a, b) < 0:
        return 0.0
    return min(point_segment(a, c, d), point_segment(b, c, d), point_segment(c, a, b), point_segment(d, a, b))


def design_check(nets, pads, tracks, vias):
    """Independent check of clearances and of the connectivity of every net."""
    owner = {key: name for name, keys in nets.items() for key in keys}
    items = []      # (net, layers, a, b, radius)
    for key, (x, y, d) in pads.items():
        items.append((owner.get(key, f'free {key}'), {0, 1}, (x, y), (x, y), d / 2))
    items += [(n, {layer}, (ax, ay), (bx, by), w / 2) for n, layer, ax, ay, bx, by, w in tracks]
    items += [(n, {0, 1}, (x, y), (x, y), VIA_D / 2) for n, x, y in vias]
    parent = list(range(len(items)))

    def find(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    violations, minimum = [], 9.0
    boxes = [(min(a[0], b[0]) - r, max(a[0], b[0]) + r, min(a[1], b[1]) - r, max(a[1], b[1]) + r)
             for _, _, a, b, r in items]
    for i in sorted(range(len(items)), key=lambda k: boxes[k][0]):
        n1, l1, a, b, r1 = items[i]
        for j in range(len(items)):
            if j <= i or boxes[j][0] > boxes[i][1] + 1 or boxes[j][1] < boxes[i][0] - 1 \
                    or boxes[j][2] > boxes[i][3] + 1 or boxes[j][3] < boxes[i][2] - 1:
                continue
            n2, l2, c, d, r2 = items[j]
            if not l1 & l2:
                continue
            gap = segment_distance(a, b, c, d) - r1 - r2
            if n1 == n2:
                if gap <= 1e-6:
                    parent[find(i)] = find(j)
            else:
                minimum = min(minimum, gap)
                if gap < 0.2:
                    violations.append((n1, n2, round(gap, 3), a))
    broken = []
    index = {key: i for i, key in enumerate(pads)}
    for name, keys in nets.items():
        if len({find(index[k]) for k in keys}) > 1:
            broken.append(name)
    return violations, broken, minimum


def main():
    channels = sch.read_channels()
    library, devices, _ = sch.build_library()
    parts, nets = netlist(sch.build_sheets(channels),
                          {k: v for k, v in devices.items()})
    lib = ET.fromstring(library)
    footprints = {p.get('name'): {pad.get('name'): (float(pad.get('x')), float(pad.get('y')),
                                                    float(pad.get('diameter')), float(pad.get('drill')))
                                  for pad in p.iter('pad')} for p in lib.iter('package')}
    where = placement(channels)
    assert set(where) == set(parts), set(where) ^ set(parts)
    pads = {(ref, pad): (round(where[ref][0] + x, 4), round(where[ref][1] + y, 4), d)
            for ref, (package, _, _) in parts.items() for pad, (x, y, d, _) in footprints[package].items()}

    def span(name):
        xs = [pads[k][0] for k in nets[name]]
        ys = [pads[k][1] for k in nets[name]]
        return max(xs) - min(xs) + max(ys) - min(ys)

    order = sorted((n for n in nets if n not in POWER), key=span) + ['+5V', 'GND']
    rng = random.Random(1)
    for attempt in range(60):
        tracks, vias, failed = route(parts, nets, pads, order)
        if failed is None:
            break
        print(f'attempt {attempt + 1}: {failed} not routed')
        order.remove(failed)
        order.insert(0 if attempt % 7 else rng.randrange(len(order)), failed)
    else:
        raise SystemExit('routing failed')
    violations, broken, minimum = design_check(nets, pads, tracks, vias)
    print(f'parts {len(parts)}, nets {len(nets)}, track segments {len(tracks)}, vias {len(vias)}')
    print(f'clearance violations {len(violations)} (smallest gap {minimum:.3f} mm), broken nets {broken}')
    for v in violations[:10]:
        print('  ', v)
    assert not violations and not broken
    write(lib, parts, nets, where, tracks, vias)


def merge(tracks):
    """Join consecutive collinear segments."""
    out = []
    for t in tracks:
        if out:
            n, layer, ax, ay, bx, by, w = out[-1]
            if (n, layer, w) == (t[0], t[1], t[6]) and (bx, by) == (t[2], t[3]):
                if abs((bx - ax) * (t[5] - t[3]) - (by - ay) * (t[4] - t[2])) < 1e-6 \
                        and (bx - ax) * (t[4] - t[2]) + (by - ay) * (t[5] - t[3]) > 0:
                    out[-1] = (n, layer, ax, ay, t[4], t[5], w)
                    continue
        out.append(t)
    return out


def write(lib, parts, nets, where, tracks, vias):
    packages = ET.tostring(lib.find('packages'), encoding='unicode')
    plain = ''
    corners = [(0, 0), (BOARD_W, 0), (BOARD_W, BOARD_H), (0, BOARD_H)]
    for a, b in zip(corners, corners[1:] + corners[:1]):
        plain += sch.wire(*a, *b, 0.2, 20)
    plain += ''.join(f'<hole x="{x}" y="{y}" drill="{HOLE_DRILL}"/>' for x, y in HOLES)
    plain += sch.text(40, 1.6, 'House synoptic - ESP32 + 6x74HCT595', 1.5, 21)
    elements = ''.join(f'<element name="{ref}" library="synoptic" package={q(package)} value={q(value)} '
                       f'x="{where[ref][0]}" y="{where[ref][1]}"/>' for ref, (package, value, _) in parts.items())
    signals = ''
    done = merge(tracks)
    for name, keys in nets.items():
        body = ''.join(f'<contactref element="{ref}" pad="{pad}"/>' for ref, pad in keys)
        body += ''.join(sch.wire(ax, ay, bx, by, w, 1 if layer == 0 else 16)
                        for n, layer, ax, ay, bx, by, w in done if n == name)
        body += ''.join(f'<via x="{x}" y="{y}" extent="1-16" drill="{VIA_DRILL}" diameter="{VIA_D}"/>'
                        for n, x, y in vias if n == name)
        signals += f'<signal name={q(name)}>{body}</signal>'
    layers = [(1, 'Top', 4), (16, 'Bottom', 1), (17, 'Pads', 2), (18, 'Vias', 2), (19, 'Unrouted', 6),
              (20, 'Dimension', 15), (21, 'tPlace', 7), (23, 'tOrigins', 15), (25, 'tNames', 7),
              (27, 'tValues', 7), (44, 'Drills', 7), (45, 'Holes', 7)]
    layer_xml = ''.join(f'<layer number="{n}" name="{name}" color="{color}" fill="1" visible="yes" active="yes"/>'
                        for n, name, color in layers)
    doc = ('<?xml version="1.0" encoding="utf-8"?>\n<!DOCTYPE eagle SYSTEM "eagle.dtd">\n'
           '<eagle version="9.6.2"><drawing><settings><setting alwaysvectorfont="no"/>'
           '<setting verticaltext="up"/></settings>'
           '<grid distance="0.635" unitdist="mm" unit="mm" style="lines" multiple="1" display="no" '
           'altdistance="0.1" altunitdist="mm" altunit="mm"/>'
           f'<layers>{layer_xml}</layers><board><plain>{plain}</plain>'
           f'<libraries><library name="synoptic">{packages}</library></libraries>'
           '<attributes/><variantdefs/><classes><class number="0" name="default" width="0" drill="0"/></classes>'
           f'<elements>{elements}</elements><signals>{signals}</signals></board></drawing></eagle>\n')
    path = os.path.join(HERE, 'synoptic.brd')
    with open(path, 'w', encoding='utf-8', newline='\n') as f:
        f.write(doc)
    ET.parse(path)
    print('written', os.path.normpath(path))


if __name__ == '__main__':
    main()
