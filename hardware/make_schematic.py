"""Generate synoptic.sch (EAGLE 9 XML, opens in Fusion Electronics) from the table in WIRING.md.

Symbols and footprints are embedded, so no external library is needed. Parts that are close are
joined by wires; the other connections are labelled stubs: stubs with the same name are connected,
also across sheets.

Run with: python make_schematic.py
"""
import os
import re
import time
from xml.etree import ElementTree as ET
from xml.sax.saxutils import escape
from xml.sax.saxutils import quoteattr as q

HERE = os.path.dirname(os.path.abspath(__file__))
P = 2.54    # pin grid, mm


def read_channels():
    rows = []
    with open(os.path.join(HERE, 'WIRING.md'), encoding='utf-8') as f:
        for line in f:
            if re.match(r'\| L\d+ \|', line):
                c = [v.strip() for v in line.split('|')[1:-1]]
                rows.append(dict(n=int(c[0][1:]), name=c[1], floor=c[2], chip=int(c[3][1:]),
                                 red=c[4].split()[0], green=c[6].split()[0]))    # "QA", "QB"
    return rows


# ---- drawing primitives -----------------------------------------------------
def wire(x1, y1, x2, y2, width=0.254, layer=94):
    return f'<wire x1="{x1:.3f}" y1="{y1:.3f}" x2="{x2:.3f}" y2="{y2:.3f}" width="{width}" layer="{layer}"/>'


def rectangle(x0, y0, x1, y1, width=0.254, layer=94):
    return (wire(x0, y0, x1, y0, width, layer) + wire(x1, y0, x1, y1, width, layer)
            + wire(x1, y1, x0, y1, width, layer) + wire(x0, y1, x0, y0, width, layer))


def text(x, y, value, size=1.778, layer=94, align=None):
    extra = f' align="{align}"' if align else ''
    return f'<text x="{x:.3f}" y="{y:.3f}" size="{size}" layer="{layer}"{extra}>{escape(value)}</text>'


def pin(name, x, y, rot='R0', visible='off'):
    return (f'<pin name={q(name)} x="{x:.3f}" y="{y:.3f}" length="short" direction="pas" '
            f'rot="{rot}" visible="{visible}"/>')


# ---- library ----------------------------------------------------------------
ESP_LEFT = ['3V3', 'EN', 'VP', 'VN', 'IO34', 'IO35', 'IO32', 'IO33', 'IO25', 'IO26', 'IO27', 'IO14', 'IO12',
            'GND@1', 'IO13', 'D2', 'D3', 'CMD', '5V']
ESP_RIGHT = ['GND@2', 'IO23', 'IO22', 'TXD0', 'RXD0', 'IO21', 'GND@3', 'IO19', 'IO18', 'IO5', 'IO17', 'IO16',
             'IO4', 'IO0', 'IO2', 'IO15', 'D1', 'D0', 'CLK']
HC595 = ['QB', 'QC', 'QD', 'QE', 'QF', 'QG', 'QH', 'GND', "QH'", 'SRCLR', 'SRCLK', 'RCLK', 'OE', 'SER', 'QA', 'VCC']
LED_PITCH = 15          # grid steps between two LEDs on a sheet
RED_TO_GREEN = 6        # grid steps


def build_symbols():
    """name -> (xml, {pin: (x, y, side)}, name text position, value text position)"""
    out = {}

    def add(name, graphics, pins, name_at, value_at):
        xml = ''.join(pin(pn, x, y, **kw) for pn, x, y, _, kw in pins) + graphics
        xml += text(*name_at, '>NAME', 1.778, 95) + text(*value_at, '>VALUE', 1.778, 96)
        out[name] = (f'<symbol name={q(name)}>{xml}</symbol>', {pn: (x, y, side) for pn, x, y, side, _ in pins},
                     name_at, value_at)

    def ic(name, left, right, half):
        pins = [(pn, -half - P, y, -1, dict(visible='both')) for pn, y in left]
        pins += [(pn, half + P, y, 1, dict(rot='R180', visible='both')) for pn, y in right]
        ys = [y for _, y in left + right]
        lo, hi = min(ys) - 2 * P, max(ys) + 2 * P
        add(name, rectangle(-half, lo, half, hi, 0.4), pins, (-half, hi + 1.0), (-half, lo - 3.0))

    ic('ESP32', [(pn, (9 - i) * P) for i, pn in enumerate(ESP_LEFT)],
       [(pn, (9 - i) * P) for i, pn in enumerate(ESP_RIGHT)], 5 * P)

    # 74HC595: outputs spaced so that each wire runs straight to its resistor and LED
    right = []
    for k, (red, green) in enumerate((('QA', 'QB'), ('QC', 'QD'), ('QE', 'QF'), ('QG', 'QH'))):
        right += [(red, -k * LED_PITCH * P), (green, -(k * LED_PITCH + RED_TO_GREEN) * P)]
    right.append(("QH'", -(3 * LED_PITCH + RED_TO_GREEN + 4) * P))
    left = [(pn, -3 * i * P) for i, pn in enumerate(['SER', 'SRCLK', 'RCLK', 'OE', 'SRCLR', 'VCC', 'GND'])]
    ic('HC595', left, right, 5 * P)

    add('RESISTOR', rectangle(-2.54, -1.016, 2.54, 1.016),
        [('1', -5.08, 0, -1, {}), ('2', 5.08, 0, 1, dict(rot='R180'))], (-2.54, 1.6), (-2.54, -3.4))

    cap = (wire(-2.032, 0.762, 2.032, 0.762, 0.6) + wire(-2.032, -0.762, 2.032, -0.762, 0.6)
           + wire(0, 2.54, 0, 0.762, 0.15) + wire(0, -2.54, 0, -0.762, 0.15))
    cap_pins = [('1', 0, 5.08, 0, dict(rot='R270')), ('2', 0, -5.08, 0, dict(rot='R90'))]
    add('CAP', cap, cap_pins, (2.8, 0.6), (2.8, -2.4))
    add('CAP_POL', cap + text(-3.6, 1.2, '+', 2.0), cap_pins, (2.8, 0.6), (2.8, -2.4))

    # bicolour LED, common anode (pin 2); the part is the 3 pole connector of the remote LED
    g = ''
    for y, colour in ((3 * P, 'RED'), (-3 * P, 'GREEN')):
        g += wire(-4 * P, y, -2.54, y)                          # to the cathode
        g += wire(-2.54, y - 2.032, -2.54, y + 2.032, 0.4)      # cathode bar
        g += (wire(-2.54, y, 1.778, y + 2.032) + wire(1.778, y + 2.032, 1.778, y - 2.032)
              + wire(1.778, y - 2.032, -2.54, y))               # triangle
        g += wire(1.778, y, 4 * P, y) + wire(4 * P, y, 4 * P, 0)
        for dx in (-1.6, 0.4):                                  # light arrows
            g += wire(dx, y + 2.2, dx + 1.6, y + 3.8, 0.15)
            g += wire(dx + 1.6, y + 3.8, dx + 0.7, y + 3.6, 0.15) + wire(dx + 1.6, y + 3.8, dx + 1.4, y + 2.9, 0.15)
        g += text(-8.9, y - 2.8, colour, 1.27)
    g += wire(4 * P, 0, 5 * P, 0) + text(11.4, -3.0, 'common +', 1.27)
    add('LED_CA', g, [('1', -5 * P, 3 * P, -1, dict(visible='pad')), ('3', -5 * P, -3 * P, -1, dict(visible='pad')),
                      ('2', 6 * P, 0, 1, dict(rot='R180', visible='pad'))], (-10.16, 13.8), (-2.0, 13.8))

    add('INPUT_5V',
        rectangle(-5.08, -5.08, 2.54, 5.08, 0.4) + text(-3.8, 1.6, '+', 2.5) + text(-3.8, -3.6, '-', 2.5),
        [('1', 5.08, 2.54, 1, dict(rot='R180', visible='pad')), ('2', 5.08, -2.54, 1, dict(rot='R180', visible='pad'))],
        (-5.08, 5.9), (-5.08, -7.9))
    return out


def package(name, pads, outline, drill=0.9, diameter=1.8):
    xml = [f'<pad name={q(str(n))} x="{x:.3f}" y="{y:.3f}" drill="{drill}" diameter="{diameter}"'
           + (' shape="square"' if str(n) == '1' else '') + '/>' for n, x, y in pads]
    xml.append(rectangle(*outline, 0.15, 21))
    xml.append(text(outline[0], outline[3] + 0.5, '>NAME', 1.27, 25))
    if name.startswith('R_'):      # value printed between the pads, to help soldering
        xml.append(text(0, 0, '>VALUE', 1.0, 21, 'center'))
    return f'<package name={q(name)}>{"".join(xml)}</package>'


def build_library():
    packages = [
        # DevKit: two rows of 19, 25.4 mm apart (measure the real board before making the PCB)
        package('DEVKIT38', [(i + 1, -12.7, 22.86 - i * P) for i in range(19)]
                + [(i + 20, 12.7, 22.86 - i * P) for i in range(19)], (-14, -29, 14, 26), 1.0),
        package('DIP16', [(i + 1, -3.81, 8.89 - i * P) for i in range(8)]
                + [(i + 9, 3.81, -8.89 + i * P) for i in range(8)], (-2.6, -10.2, 2.6, 10.2), 0.8, 1.6),
        package('R_AXIAL_10', [(1, -5.08, 0), (2, 5.08, 0)], (-3.2, -1.2, 3.2, 1.2), 0.8, 1.6),
        package('C_DISC_5', [(1, -2.54, 0), (2, 2.54, 0)], (-3.8, -1.4, 3.8, 1.4), 0.8, 1.6),
        package('C_ELEC_8', [(1, -1.75, 0), (2, 1.75, 0)], (-4, -4, 4, 4), 0.8, 1.6),
        package('HEADER_1X3', [(i + 1, (i - 1) * P, 0) for i in range(3)], (-3.9, -1.4, 3.9, 1.4), 1.0, 1.7),
        package('TERMINAL_2', [(1, -2.54, 0), (2, 2.54, 0)], (-5.2, -4, 5.2, 4), 1.3, 2.5),
    ]
    symbols = build_symbols()
    # deviceset -> (symbol, package, prefix, {symbol pin: pad})
    devices = {
        'ESP32_DEVKIT38': ('ESP32', 'DEVKIT38', 'M', {p: str(i + 1) for i, p in enumerate(ESP_LEFT + ESP_RIGHT)}),
        '74HCT595': ('HC595', 'DIP16', 'U', {p: str(i + 1) for i, p in enumerate(HC595)}),
        'RESISTOR': ('RESISTOR', 'R_AXIAL_10', 'R', {'1': '1', '2': '2'}),
        'CAPACITOR': ('CAP', 'C_DISC_5', 'C', {'1': '1', '2': '2'}),
        'CAP_ELECTROLYTIC': ('CAP_POL', 'C_ELEC_8', 'C', {'1': '1', '2': '2'}),    # pad 1 is +
        'LED_RG_CONNECTOR': ('LED_CA', 'HEADER_1X3', 'J', {'1': '1', '2': '2', '3': '3'}),
        'INPUT_5V': ('INPUT_5V', 'TERMINAL_2', 'J', {'1': '1', '2': '2'}),
    }
    sets = []
    for name, (sym, pack, prefix, mapping) in devices.items():
        connects = ''.join(f'<connect gate="G$1" pin={q(p)} pad={q(pad)}/>' for p, pad in mapping.items())
        sets.append(f'<deviceset name={q(name)} prefix="{prefix}" uservalue="yes"><gates>'
                    f'<gate name="G$1" symbol={q(sym)} x="0" y="0"/></gates><devices><device name="" package={q(pack)}>'
                    f'<connects>{connects}</connects><technologies><technology name=""/></technologies>'
                    '</device></devices></deviceset>')
    library = (f'<library name="synoptic"><packages>{"".join(packages)}</packages>'
               f'<symbols>{"".join(v[0] for v in symbols.values())}</symbols>'
               f'<devicesets>{"".join(sets)}</devicesets></library>')
    return library, devices, symbols


# ---- circuit ----------------------------------------------------------------
def build_sheets(channels):
    """Sheets are dicts: title, subtitle, parts (ref, deviceset, value, x, y), links, stubs, notes."""
    def at(x, y):    # position in grid steps
        return round(x * P, 3), round(y * P, 3)

    main = dict(title='ESP32 and power', subtitle='ESP32 and power', links=[],
                parts=[('J22', 'INPUT_5V', 'USB-C 5 V', *at(14, 50)),
                       ('C7', 'CAP_ELECTROLYTIC', '470uF 10V', *at(30, 48)),
                       ('M1', 'ESP32_DEVKIT38', 'ESP32 DevKit 38 pin', *at(60, 38)),
                       ('R43', 'RESISTOR', '10k', *at(91, 50))],
                stubs=[('J22', '1', '+5V'), ('J22', '2', 'GND'), ('C7', '1', '+5V'), ('C7', '2', 'GND'),
                       ('M1', '5V', '+5V'), ('M1', '3V3', '+3V3'), ('M1', 'GND@1', 'GND'), ('M1', 'GND@2', 'GND'),
                       ('M1', 'GND@3', 'GND'), ('M1', 'IO23', 'DATA'), ('M1', 'IO18', 'CLOCK'),
                       ('M1', 'IO19', 'LATCH'), ('M1', 'IO21', 'OE'), ('R43', '1', '+3V3'), ('R43', '2', 'OE')],
                notes=[(18, 152, 'Power', 4), (136, 152, 'ESP32', 4), (214, 144, 'OE pull-up', 4),
                       (12, 48, 'Wires with the same name are connected, also across sheets.', 2.5),
                       (12, 42, 'DATA = IO23   CLOCK = IO18   LATCH = IO19   OE = IO21 (brightness)', 2.5),
                       (12, 36, 'J22: terminals of the USB-C adapter. Do not power the DevKit USB port at the same time.', 2.5)])
    sheets = [main]
    for chip in range(1, 7):
        mine = [c for c in channels if c['chip'] == chip]
        floors = ' and '.join(f for key, f in (('ground', 'ground floor'), ('first', 'first floor'))
                            if any(c['floor'] == key for c in mine))
        title = f'U{chip}: LED {mine[0]["n"]}-{mine[-1]["n"]}'
        u, cap = f'U{chip}', f'C{chip}'
        sheet = dict(title=title, subtitle=f'{title}, {floors}', links=[], notes=[],
                     parts=[(u, '74HCT595', '74HCT595', *at(24, 62)), (cap, 'CAPACITOR', '100nF', *at(12, 22))],
                     stubs=[(u, 'SER', 'DATA' if chip == 1 else f'CHAIN{chip - 1}'), (u, 'SRCLK', 'CLOCK'),
                            (u, 'RCLK', 'LATCH'), (u, 'OE', 'OE'), (u, 'SRCLR', '+5V'), (u, 'VCC', '+5V'),
                            (u, 'GND', 'GND'), (cap, '1', '+5V'), (cap, '2', 'GND')])
        if chip < 6:
            sheet['stubs'].append((u, "QH'", f'CHAIN{chip}'))
        for k, c in enumerate(mine):
            n = c['n']
            row = 62 - k * LED_PITCH
            red_r, green_r, led = f'R{2 * n - 1}', f'R{2 * n}', f'J{n}'
            sheet['parts'] += [(red_r, 'RESISTOR', '680', *at(44, row)),
                               (green_r, 'RESISTOR', '470', *at(44, row - RED_TO_GREEN)),
                               (led, 'LED_RG_CONNECTOR', f'L{n} {c["name"]}', *at(66, row - 3))]
            sheet['links'] += [(f'{u}_{c["red"]}', (u, c['red']), (red_r, '1')),
                               (f'L{n}_R', (red_r, '2'), (led, '1')),
                               (f'{u}_{c["green"]}', (u, c['green']), (green_r, '1')),
                               (f'L{n}_G', (green_r, '2'), (led, '3'))]
            sheet['stubs'].append((led, '2', '+5V'))
        sheets.append(sheet)
    return sheets


def frame(number, total, title, subtitle):
    """A4 landscape drawing frame with column and row marks, big title and title block."""
    out = rectangle(0, 0, 277, 190, 0.4, 97) + rectangle(5, 5, 272, 185, 0.2, 97)
    for i in range(1, 6):
        x = 5 + i * 267 / 6
        out += wire(x, 0, x, 5, 0.2, 97) + wire(x, 185, x, 190, 0.2, 97)
    for i in range(6):
        for y in (2.5, 187.5):
            out += text(5 + (i + 0.5) * 267 / 6, y, str(i + 1), 2.5, 97, 'center')
    for i, letter in enumerate('DCBA'):
        for x in (2.5, 274.5):
            out += text(x, 5 + (i + 0.5) * 45, letter, 2.5, 97, 'center')
        if i:
            out += wire(0, 5 + i * 45, 5, 5 + i * 45, 0.2, 97) + wire(272, 5 + i * 45, 277, 5 + i * 45, 0.2, 97)
    out += text(267, 174, title, 6.5, 94, 'bottom-right')
    out += rectangle(197, 5, 272, 29, 0.3, 97) + wire(197, 21, 272, 21, 0.2, 97) + wire(197, 13, 272, 13, 0.2, 97)
    out += text(200, 23, 'Home Sentinel', 4, 97) + text(200, 15, time.strftime('%d/%m/%Y'), 2.5, 97)
    out += text(200, 7, f'Sheet {number}/{total}: {subtitle}', 1.9, 97)
    return out


def write(sheets, library, devices, symbols):
    parts, sheet_xml = [], []
    for number, sheet in enumerate(sheets, 1):
        instances, positions, nets = [], {}, {}
        for ref, dev, value, x, y in sheet['parts']:
            sym = devices[dev][0]
            _, _, name_at, value_at = symbols[sym]
            positions[ref] = (sym, x, y)
            parts.append(f'<part name="{ref}" library="synoptic" deviceset={q(dev)} device="" value={q(value)}/>')
            # explicit name and value attributes, so that they are always shown
            attrs = ''.join(f'<attribute name="{key}" x="{x + pos[0]:.3f}" y="{y + pos[1]:.3f}" size="1.778" '
                            f'layer="{layer}"/>'
                            for key, pos, layer in (('NAME', name_at, 95), ('VALUE', value_at, 96)))
            instances.append(f'<instance part="{ref}" gate="G$1" x="{x:.3f}" y="{y:.3f}" smashed="yes">'
                             f'{attrs}</instance>')

        def point(ref, pin_name):
            sym, x, y = positions[ref]
            px, py, side = symbols[sym][1][pin_name]
            return round(x + px, 3), round(y + py, 3), side

        def pinref(ref, pin_name):
            return f'<pinref part="{ref}" gate="G$1" pin={q(pin_name)}/>'

        for net, a, b in sheet['links']:
            ax, ay, _ = point(*a)
            bx, by, _ = point(*b)
            assert abs(ay - by) < 0.01, ('wire not straight', net, ay, by)
            nets.setdefault(net, []).append(f'<segment>{pinref(*a)}{pinref(*b)}'
                                            f'{wire(ax, ay, bx, by, 0.1524, 91)}</segment>')
        for ref, pin_name, net in sheet['stubs']:
            ax, ay, side = point(ref, pin_name)
            rot = ''
            if side:    # horizontal stub, label beyond its end
                bx, by = ax + side * 3 * P, ay
                rot = ' rot="R180"' if side < 0 else ''
            else:       # capacitor pins: vertical stub
                bx, by = ax, ay + (2 * P if pin_name == '1' else -2 * P)
            nets.setdefault(net, []).append(
                f'<segment>{pinref(ref, pin_name)}{wire(ax, ay, bx, by, 0.1524, 91)}'
                f'<label x="{bx:.3f}" y="{by:.3f}" size="1.778" layer="95"{rot}/></segment>')

        plain = frame(number, len(sheets), sheet['title'], sheet['subtitle'])
        plain += ''.join(text(x, y, value, size, 94) for x, y, value, size in sheet['notes'])
        net_xml = ''.join(f'<net name={q(n)} class="0">{"".join(segs)}</net>' for n, segs in nets.items())
        sheet_xml.append(f'<sheet><description>{escape(sheet["subtitle"])}</description><plain>{plain}</plain>'
                         f'<instances>{"".join(instances)}</instances><busses/><nets>{net_xml}</nets></sheet>')
    layers = [(1, 'Top', 4, 'yes'), (16, 'Bottom', 1, 'yes'), (17, 'Pads', 2, 'yes'), (18, 'Vias', 2, 'yes'),
              (19, 'Unrouted', 6, 'yes'), (20, 'Dimension', 15, 'yes'), (21, 'tPlace', 7, 'yes'),
              (25, 'tNames', 7, 'yes'), (27, 'tValues', 7, 'yes'), (91, 'Nets', 2, 'yes'), (92, 'Busses', 1, 'yes'),
              (93, 'Pins', 2, 'no'), (94, 'Symbols', 4, 'yes'), (95, 'Names', 7, 'yes'), (96, 'Values', 7, 'yes'),
              (97, 'Info', 4, 'yes')]
    layer_xml = ''.join(f'<layer number="{n}" name="{name}" color="{color}" fill="1" visible="{vis}" active="yes"/>'
                        for n, name, color, vis in layers)
    doc = ('<?xml version="1.0" encoding="utf-8"?>\n<!DOCTYPE eagle SYSTEM "eagle.dtd">\n'
           '<eagle version="9.6.2"><drawing><settings><setting alwaysvectorfont="no"/>'
           '<setting verticaltext="up"/></settings>'
           '<grid distance="0.1" unitdist="inch" unit="inch" style="lines" multiple="1" display="no" '
           'altdistance="0.01" altunitdist="inch" altunit="inch"/>'
           f'<layers>{layer_xml}</layers><schematic xreflabel="%F%N/%S.%C%R" xrefpart="/%S.%C%R">'
           f'<libraries>{library}</libraries><attributes/><variantdefs/>'
           '<classes><class number="0" name="default" width="0" drill="0"/></classes>'
           f'<parts>{"".join(parts)}</parts><sheets>{"".join(sheet_xml)}</sheets>'
           '</schematic></drawing></eagle>\n')
    path = os.path.join(HERE, 'synoptic.sch')
    with open(path, 'w', encoding='utf-8', newline='\n') as f:
        f.write(doc)
    return path


def check(path, channels):
    """Read the file back and verify references, pins and the connections of every LED."""
    root = ET.parse(path).getroot()
    parts = {p.get('name'): p.get('deviceset') for p in root.iter('part')}
    sets = {d.get('name'): d for d in root.iter('deviceset')}
    pads = {p.get('name'): {x.get('name') for x in p.iter('pad')} for p in root.iter('package')}
    for d in sets.values():
        used = [c.get('pad') for c in d.iter('connect')]
        assert sorted(used) == sorted(pads[d.find('devices/device').get('package')]), d.get('name')
    nets = {}
    for net in root.iter('net'):
        for ref in net.iter('pinref'):
            key = (ref.get('part'), ref.get('pin'))
            assert parts[key[0]] and key[1] in {c.get('pin') for c in sets[parts[key[0]]].iter('connect')}, key
            nets.setdefault(net.get('name'), []).append(key)
    flat = [k for v in nets.values() for k in v]
    assert len(flat) == len(set(flat)), 'a pin is on two nets'
    lonely = [n for n, v in nets.items() if len(v) < 2]
    assert not lonely, f'nets with a single pin: {lonely}'
    for ch in channels:
        n, u = ch['n'], f'U{ch["chip"]}'
        assert sorted(nets[f'L{n}_R']) == sorted([(f'R{2 * n - 1}', '2'), (f'J{n}', '1')])
        assert sorted(nets[f'L{n}_G']) == sorted([(f'R{2 * n}', '2'), (f'J{n}', '3')])
        assert sorted(nets[f'{u}_{ch["red"]}']) == sorted([(u, ch['red']), (f'R{2 * n - 1}', '1')])
        assert sorted(nets[f'{u}_{ch["green"]}']) == sorted([(u, ch['green']), (f'R{2 * n}', '1')])
        assert (f'J{n}', '2') in nets['+5V']
    return len(parts), len(nets), len(flat)


if __name__ == '__main__':
    chans = read_channels()
    assert len(chans) == 21
    out = write(build_sheets(chans), *build_library())
    print('parts %d, nets %d, connected pins %d' % check(out, chans))
