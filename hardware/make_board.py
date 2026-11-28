"""Generate synoptic.brd (EAGLE 9 XML) matching synoptic.sch: placement and two layer routing.

The board is 94 x 94 mm with four M3 holes 3.5 mm from the corners (as the standoffs of the box).
Before ordering it, measure the distance between the two pin rows of the ESP32 DevKit (25.4 mm here).

Run with: python make_board.py   (after make_schematic.py)
"""
import heapq
import math
import os
from xml.etree import ElementTree as ET
from xml.sax.saxutils import quoteattr as q

import make_schematic as sch

HERE = os.path.dirname(os.path.abspath(__file__))
BOARD_W, BOARD_H = 94.0, 94.0
G = 0.635                   # routing grid, mm
CLEARANCE = 0.22
SIGNAL_W, POWER_W = 0.4, 0.7
VIA_D, VIA_DRILL = 1.2, 0.6
EDGE = 1.0
CORNER_R = 3.5              # rounded board corners
HOLES = [(3.5, 3.5), (BOARD_W - 3.5, 3.5), (3.5, BOARD_H - 3.5), (BOARD_W - 3.5, BOARD_H - 3.5)]
HOLE_DRILL, HOLE_KEEP = 3.2, 3.0    # radius kept free around a hole for the screw head
POWER = ('+5V', 'GND')


def snap(v):
    return round(round(v / G) * G, 4)


def placement(channels):
    """reference -> (x, y): DevKit on the left, six registers in two columns, LED connectors top and bottom."""
    pos = {'M1': (17, 45), 'J22': (15, 7.5), 'C7': (28, 9), 'R43': (24, 74)}
    for chip in range(1, 7):
        row, col = (chip - 1) // 2, (chip - 1) % 2
        x0, y = 32.5 + col * 29, (71, 46, 21)[row]
        pos[f'U{chip}'] = (x0 + 18, y)
        pos[f'C{chip}'] = (x0 + 18, y + 13.2)
        mine = [c for c in channels if c['chip'] == chip]
        for k, c in enumerate(mine):
            for j, ref in enumerate((f'R{2 * c["n"] - 1}', f'R{2 * c["n"]}')):
                pos[ref] = (x0 + 6, y + 9.5 - (2 * k + j) * 2.7)
    for c in channels:
        n = c['n']
        if n <= 11:                                           # one strip along the top
            pos[f'J{n}'] = (8.89 + (n - 1) * 7.62, 87.63)
        else:                                                 # one strip down the right edge (turned)
            pos[f'J{n}'] = (90.17, 81.28 - (n - 12) * 7.62)
    return {ref: (snap(x), snap(y)) for ref, (x, y) in pos.items()}


def rotation(ref):
    """The connectors on the right edge are vertical, pin 1 (red) on top."""
    return 'R270' if ref.startswith('J') and 12 <= int(ref[1:]) <= 21 else None


def turned(ref, x, y):
    return (y, -x) if rotation(ref) == 'R270' else (x, y)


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
    """Negotiated congestion routing on two layers: nets may overlap at first, then the price of the
    contested cells rises and they are ripped up and routed again until no clearance is violated."""

    def __init__(self):
        self.nx, self.ny = int(BOARD_W / G) + 1, int(BOARD_H / G) + 1
        size = self.nx * self.ny
        # for each kind of copper to be added: fixed obstacles (0 free, net id, -1 nobody) and usage by tracks
        self.kinds = {'signal': SIGNAL_W / 2, 'power': POWER_W / 2, 'via': VIA_D / 2}
        self.static = {k: [[0] * size for _ in range(2)] for k in self.kinds}
        self.usage = {k: [[0] * size for _ in range(2)] for k in self.kinds}
        self.history = [[0.0] * size for _ in range(2)]
        self.present = 0.6
        for kind, half in self.kinds.items():
            reach = EDGE + half
            for j in range(self.ny):
                for i in range(self.nx):
                    x, y = i * G, j * G
                    dx = max(CORNER_R - x, x - (BOARD_W - CORNER_R), 0)
                    dy = max(CORNER_R - y, y - (BOARD_H - CORNER_R), 0)
                    if min(x, y, BOARD_W - x, BOARD_H - y) < reach or (dx and dy and math.hypot(dx, dy) > CORNER_R - reach):
                        for layer in range(2):
                            self.static[kind][layer][j * self.nx + i] = -1
        for x, y in HOLES:
            self.obstacle(x, y, HOLE_KEEP, -1)

    def disc(self, x, y, reach):
        for j in range(max(0, int((y - reach) / G)), min(self.ny, int((y + reach) / G) + 2)):
            for i in range(max(0, int((x - reach) / G)), min(self.nx, int((x + reach) / G) + 2)):
                if math.hypot(i * G - x, j * G - y) < reach - 1e-6:
                    yield j * self.nx + i

    def obstacle(self, x, y, radius, net):
        """A pad or a hole: fixed, on both layers."""
        for kind, half in self.kinds.items():
            for k in self.disc(x, y, radius + half + CLEARANCE):
                for layer in range(2):
                    cell = self.static[kind][layer]
                    cell[k] = net if cell[k] in (0, net) else -1

    def cover(self, tracks, vias):
        """Cells that this copper forbids to other nets: {(kind, layer): set}."""
        out = {(kind, layer): set() for kind in self.kinds for layer in range(2)}
        for kind, half in self.kinds.items():
            for _, layer, ax, ay, bx, by, w in tracks:
                for f in (0, 0.5, 1):
                    out[kind, layer].update(self.disc(ax + (bx - ax) * f, ay + (by - ay) * f,
                                                      w / 2 + half + CLEARANCE))
            for _, x, y in vias:
                cells = list(self.disc(x, y, VIA_D / 2 + half + CLEARANCE))
                out[kind, 0].update(cells)
                out[kind, 1].update(cells)
        return out

    def add(self, covered, sign):
        for (kind, layer), cells in covered.items():
            usage = self.usage[kind][layer]
            for k in cells:
                usage[k] += sign

    def search(self, sources, targets, net, kind):
        """A* from a set of (layer, cell) to another one; returns the list of nodes or None.

        The state also holds the direction of travel: straight runs are preferred, 45 degree bends are
        cheap, right angles expensive and sharper turns forbidden. The top layer prefers horizontal
        tracks and the bottom layer vertical ones.
        """
        fixed, usage, via_fixed, via_usage = (self.static[kind], self.usage[kind],
                                              self.static['via'], self.usage['via'])
        nx, ny, history, present = self.nx, self.ny, self.history, self.present
        goals = [(k % nx, k // nx) for _, k in targets]
        gx0, gx1 = min(g[0] for g in goals), max(g[0] for g in goals)
        gy0, gy1 = min(g[1] for g in goals), max(g[1] for g in goals)

        def estimate(k):
            x, y = k % nx, k // nx
            dx, dy = max(gx0 - x, 0, x - gx1), max(gy0 - y, 0, y - gy1)
            return max(dx, dy) + 0.414 * min(dx, dy)

        # directions in order around the circle, so that the difference of indexes is the turn
        dirs = ((1, 0), (1, 1), (0, 1), (-1, 1), (-1, 0), (-1, -1), (0, -1), (1, -1))
        factor = [[1.0, 1.2, 1.5, 1.2, 1.0, 1.2, 1.5, 1.2], [1.5, 1.2, 1.0, 1.2, 1.5, 1.2, 1.0, 1.2]]
        bend = (0.0, 0.7, 3.0)
        start = {(layer, k, 8): 0.0 for layer, k in sources}
        best = dict(start)
        parent = {s: None for s in start}
        queue = [(estimate(s[1]), 0.0, s) for s in start]
        heapq.heapify(queue)
        while queue:
            _, cost, node = heapq.heappop(queue)
            if cost > best[node]:
                continue
            layer, k, heading = node
            if (layer, k) in targets:
                path = []
                while node is not None:
                    path.append(node[:2])
                    node = parent[node]
                return path[::-1]
            x, y = k % nx, k // nx
            moves = []
            for d, (sx, sy) in enumerate(dirs):
                turn = 0 if heading == 8 else min((d - heading) % 8, (heading - d) % 8)
                if turn > 2 or not (0 <= x + sx < nx and 0 <= y + sy < ny):
                    continue
                m = k + sx + sy * nx
                if fixed[layer][m] == 0 or fixed[layer][m] == net:
                    length = (1.414 if sx and sy else 1.0) * factor[layer][d]
                    price = (1.0 + history[layer][m]) * (1.0 + present * usage[layer][m])
                    moves.append(((layer, m, d), length * price + bend[turn]))
            if via_fixed[0][k] in (0, net) and via_fixed[1][k] in (0, net):
                crowd = via_usage[0][k] + via_usage[1][k]
                price = (1.0 + history[0][k] + history[1][k]) * (1.0 + present * crowd)
                moves.append(((1 - layer, k, 8), 10.0 * price))
            for nxt, length in moves:
                total = cost + length
                if total < best.get(nxt, 1e18):
                    best[nxt] = total
                    parent[nxt] = node
                    heapq.heappush(queue, (total + estimate(nxt[1]), total, nxt))
        return None


def route_net(router, name, net, keys, pads):
    """Connect all the pads of one net; returns (tracks, vias, cells of its centre lines) or None."""
    kind, width = ('power', POWER_W) if name in POWER else ('signal', SIGNAL_W)
    nx = router.nx
    cell = {key: int(round(pads[key][1] / G)) * nx + int(round(pads[key][0] / G)) for key in keys}
    point = lambda k: (round(k % nx * G, 4), round(k // nx * G, 4))
    remaining = list(keys)
    first = remaining.pop(0)
    tree = {(0, cell[first]), (1, cell[first])}
    tracks, vias, centre = [], [], []
    while remaining:
        anchor = [(k % nx, k // nx) for _, k in tree]
        remaining.sort(key=lambda key: min(abs(cell[key] % nx - a) + abs(cell[key] // nx - b) for a, b in anchor))
        key = remaining.pop(0)
        targets = {(0, cell[key]), (1, cell[key])}
        path = router.search(tree, targets, net, kind)
        if path is None:
            return None
        for a, b in zip(path, path[1:]):
            (ax, ay), (bx, by) = point(a[1]), point(b[1])
            if a[0] != b[0]:
                vias.append((name, ax, ay))
                centre += [('via', 0, a[1]), ('via', 1, a[1])]
                continue
            tracks.append((name, a[0], ax, ay, bx, by, width))
            centre += [(kind, a[0], a[1]), (kind, a[0], b[1])]
        x, y, _ = pads[key]
        end = point(path[-1][1])
        if math.hypot(end[0] - x, end[1] - y) > 1e-3:        # the exact pad centre may be off grid
            tracks.append((name, path[-1][0], end[0], end[1], x, y, width))
        tree.update(path)
        tree.update(targets)
    x, y, _ = pads[first]
    start = point(cell[first])
    if math.hypot(start[0] - x, start[1] - y) > 1e-3:
        for layer in (0, 1):
            if any(t[1] == layer and (t[2], t[3]) == start for t in tracks):
                tracks.append((name, layer, x, y, start[0], start[1], width))
    return tracks, vias, centre


def route(nets, pads, order, iterations=45):
    router = Router()
    ids = {name: i + 1 for i, name in enumerate(nets)}
    owner = {key: ids[name] for name, keys in nets.items() for key in keys}
    for key, (x, y, d) in pads.items():
        router.obstacle(x, y, d / 2, owner.get(key, -1))
    done = {}

    def conflicts(name):
        tracks, vias, centre, covered = done[name]
        return [(kind, layer, k) for kind, layer, k in centre
                if router.usage[kind][layer][k] - (k in covered[kind, layer]) > 0]

    for iteration in range(iterations):
        rerouted = 0
        for name in order:
            if name in done:
                if not conflicts(name):
                    continue
                router.add(done.pop(name)[3], -1)
            result = route_net(router, name, ids[name], nets[name], pads)
            if result is None:
                raise SystemExit(f'{name}: no path at all')
            covered = router.cover(result[0], result[1])
            router.add(covered, 1)
            done[name] = (*result, covered)
            rerouted += 1
        bad = {name: conflicts(name) for name in order}
        left = sum(1 for v in bad.values() if v)
        print(f'iteration {iteration + 1}: rerouted {rerouted}, nets still in conflict {left}', flush=True)
        if not left:
            return ([t for d in done.values() for t in d[0]], [v for d in done.values() for v in d[1]])
        for cells in bad.values():
            for kind, layer, k in set(cells):
                router.history[layer][k] += 0.4
        router.present = min(router.present * 1.5, 60.0)
    for name, cells in bad.items():
        if cells:
            print('conflict', name, [(kind, layer, round(k % router.nx * G, 2), round(k // router.nx * G, 2)) for kind, layer, k in sorted(set(cells))[:6]], nets[name])
    raise SystemExit('routing failed')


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
                if gap < 0.19:      # about 7.5 mil, well within what board houses make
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
    pads = {(ref, pad): (round(where[ref][0] + turned(ref, x, y)[0], 4),
                         round(where[ref][1] + turned(ref, x, y)[1], 4), d)
            for ref, (package, _, _) in parts.items() for pad, (x, y, d, _) in footprints[package].items()}

    def span(name):
        xs = [pads[k][0] for k in nets[name]]
        ys = [pads[k][1] for k in nets[name]]
        return max(xs) - min(xs) + max(ys) - min(ys)

    order = sorted((n for n in nets if n not in POWER), key=span) + ['+5V', 'GND']
    tracks, vias = route(nets, pads, order)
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
    r, w, h = CORNER_R, BOARD_W, BOARD_H

    def edge(x1, y1, x2, y2, curve=0):
        extra = f' curve="{curve}"' if curve else ''
        return f'<wire x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" width="0.2" layer="20"{extra}/>'

    plain = (edge(r, 0, w - r, 0) + edge(w - r, 0, w, r, 90) + edge(w, r, w, h - r) + edge(w, h - r, w - r, h, 90)
             + edge(w - r, h, r, h) + edge(r, h, 0, h - r, 90) + edge(0, h - r, 0, r) + edge(0, r, r, 0, 90))
    plain += ''.join(f'<hole x="{x}" y="{y}" drill="{HOLE_DRILL}"/>' for x, y in HOLES)
    plain += f'<circle x="9" y="81" radius="3.4" width="0.25" layer="21"/>'
    plain += sch.text(9, 81, 'Boogs', 1.5, 21, 'center')
    plain += sch.text(13.5, 81.3, 'HOME SENTINEL', 1.4, 21) + sch.text(13.5, 79.3, 'ver 1.0', 0.9, 21)
    for ref, (package, value, _) in parts.items():
        x, y = where[ref]
        if package == 'HEADER_1X3':
            if rotation(ref):
                plain += sch.text(x - 1.8, y, value.split(' ')[0], 0.9, 21, 'center-right')
            else:
                plain += sch.text(x, y + 2.0, value.split(' ')[0], 0.9, 21, 'bottom-center')
    plain += sch.text(15, 12.2, '+  5V IN  -', 1.2, 21, 'bottom-center')
    plain += sch.text(36, 6.4, 'ODD R = 680 (RED)    EVEN R = 470 (GREEN)', 1.1, 21)
    plain += sch.text(36, 3.6, 'R43 = 10K    C1-C6 = 100nF    C7 = 470uF', 1.1, 21)
    elements = ''.join(f'<element name="{ref}" library="synoptic" package={q(package)} value={q(value)} '
                       f'x="{where[ref][0]}" y="{where[ref][1]}"' + (f' rot="{rotation(ref)}"' if rotation(ref) else '') + '/>'
                       for ref, (package, value, _) in parts.items())
    signals = ''
    done = merge(tracks)
    for name, keys in nets.items():
        body = ''.join(f'<contactref element="{ref}" pad="{pad}"/>' for ref, pad in keys)
        body += ''.join(sch.wire(ax, ay, bx, by, w, 1 if layer == 0 else 16)
                        for n, layer, ax, ay, bx, by, w in done if n == name)
        body += ''.join(f'<via x="{x}" y="{y}" extent="1-16" drill="{VIA_DRILL}" diameter="{VIA_D}"/>'
                        for n, x, y in vias if n == name)
        if name == 'GND':
            m, c = 0.8, CORNER_R
            ring = [(c, m, 0), (BOARD_W - c, m, 90), (BOARD_W - m, c, 0), (BOARD_W - m, BOARD_H - c, 90),
                    (BOARD_W - c, BOARD_H - m, 0), (c, BOARD_H - m, 90), (m, BOARD_H - c, 0), (m, c, 90)]
            vertices = ''.join(f'<vertex x="{x}" y="{y}"' + (f' curve="{a}"' if a else '') + '/>' for x, y, a in ring)
            body += ''.join(f'<polygon width="0.25" layer="{layer}" isolate="0.3" thermals="yes" spacing="1.27">'
                            f'{vertices}</polygon>' for layer in (1, 16))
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
