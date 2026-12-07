"""Generate synoptic_www.js: the status page served by the ESP32, drawn from case/plan.py.

Run again after changing the floor plan or the sensors: python make_page.py
"""
import html
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(HERE, '..', 'case'))
import plan

CSS = '''
body{margin:0;background:#1b1d21;color:#eee;font:15px system-ui,sans-serif;display:flex;flex-direction:column;align-items:center;gap:10px;padding:14px}
h1{font-size:17px;margin:0;letter-spacing:.18em;font-weight:600}
.frame{background:linear-gradient(145deg,#4a4d53,#2a2c30);padding:14px;border-radius:12px;box-shadow:0 18px 40px #000a,inset 0 1px 0 #ffffff30}
#panel{display:block;width:min(88vw,62vh);height:auto;border-radius:4px}
.wall{fill:#d8d6cc;stroke:#6d6b64;stroke-width:.25}
.opening{fill:none;stroke:#8d8a80;stroke-width:.35}
.thin{stroke:#8d8a80;stroke-width:.35}
text{fill:#111;font-weight:700;text-anchor:middle;dominant-baseline:middle;font-family:Arial,sans-serif}
.led{stroke:#222;stroke-width:.5}
.led.on{fill:#ff2d1f;filter:drop-shadow(0 0 3px #ff2d1f) drop-shadow(0 0 1px #ff2d1f)}
.led.off{fill:#1fd44b;filter:drop-shadow(0 0 2px #1fd44b)}
.led.unknown{fill:#ffbf1f;filter:drop-shadow(0 0 2px #ffbf1f)}
.legend{display:flex;flex-wrap:wrap;justify-content:center;gap:16px;font-size:13px}
.legend i{display:inline-block;width:10px;height:10px;border-radius:50%;margin-right:5px}
#active{display:flex;flex-wrap:wrap;justify-content:center;gap:6px;min-height:24px}
.chip{background:#5a1d19;border:1px solid #ff2d1f;border-radius:12px;padding:2px 10px;font-size:13px}
#status{font-size:13px;color:#aaa}
'''

SCRIPT = '''
const style = document.createElement('style');
style.textContent = CSS;
document.head.appendChild(style);
document.title = 'House synoptic';
const viewport = document.createElement('meta');
viewport.name = 'viewport';
viewport.content = 'width=device-width, initial-scale=1';
document.head.appendChild(viewport);
document.body.innerHTML = '<h1>HOUSE SYNOPTIC</h1><div class="frame">' + SVG + '</div>'
  + '<div id="active"></div>'
  + '<div class="legend"><span><i style="background:#1fd44b"></i>closed / no motion</span>'
  + '<span><i style="background:#ff2d1f"></i>open / motion</span>'
  + '<span><i style="background:#ffbf1f"></i>unknown</span></div>'
  + '<div id="status"></div>';

const states = {};            // channel number -> 'on' / 'off' / other
let device = false;           // event stream from the ESP32 is open
let house = true;             // the ESP32 is connected to Home Assistant

function draw() {
  const open = [];
  for (const [number, channel] of Object.entries(CHANNELS)) {
    const state = device && house ? states[number] : undefined;
    const cls = state === 'on' ? 'on' : state === 'off' ? 'off' : 'unknown';
    document.getElementById(channel.led).setAttribute('class', 'led ' + cls);
    if (cls === 'on') open.push(channel.name);
  }
  const box = document.getElementById('active');
  box.replaceChildren(...open.map(name => {
    const chip = document.createElement('span');
    chip.className = 'chip';
    chip.textContent = name;
    return chip;
  }));
  document.getElementById('status').textContent =
    !device ? 'Board not reachable' : !house ? 'Home Assistant not connected' : 'Live';
}

const source = new EventSource('/events');
source.onopen = () => { device = true; draw(); };
source.onerror = () => { device = false; draw(); };
source.addEventListener('state', event => {
  const data = JSON.parse(event.data);
  const id = data.name_id || data.id || '';
  const value = String(data.value ?? data.state ?? '').toLowerCase();
  const sensor = id.match(/^text_sensor[\\/-](\\d\\d)[ _]/);
  if (sensor) states[sensor[1]] = value;
  else if (/^binary_sensor[\\/-]ha[ _]connected$/i.test(id)) house = data.value === true || value === 'on';
  else return;
  device = true;
  draw();
});
draw();
'''


def svg():
    margin, gap = 7.8, 9.0
    width, height = 2 * plan.W + 2 * margin + gap, plan.H + 16.4
    out = [f'<svg viewBox="0 0 {width:.1f} {height:.1f}" id="panel">',
           f'<rect width="{width:.1f}" height="{height:.1f}" rx="2" fill="#141414"/>']
    for index, floor in enumerate((plan.PT, plan.PP)):
        ox, oy = margin + index * (plan.W + gap), (height - plan.H) / 2
        out.append(f'<rect x="{ox - 2:.2f}" y="{oy - 2:.2f}" width="{plan.W + 4:.2f}" height="{plan.H + 4:.2f}" '
                   'fill="#f1f0ea"/>')
        X = lambda x: f'{ox + x:.2f}'
        Y = lambda y: f'{oy + plan.H - y:.2f}'
        for layer, css, min_size in (('walls', 'wall', plan.MIN_WALL), ('openings', 'opening', 0.0)):
            for rect in floor[layer]:
                x0, y0, x1, y1 = plan.mm_rect(floor, rect, min_size)
                out.append(f'<rect class="{css}" x="{X(x0)}" y="{Y(y1)}" width="{x1 - x0:.2f}" height="{y1 - y0:.2f}"/>')
        for x0, y0, x1, y1 in floor['stairs'] + floor['outdoor_lines']:
            out.append(f'<line class="thin" x1="{X(x0)}" y1="{Y(y0)}" x2="{X(x1)}" y2="{Y(y1)}"/>')
        for text, x, y in floor['labels']:
            size = 5.0 if text.endswith('FLOOR') else 3.8
            out.append(f'<text x="{X(x)}" y="{Y(y)}" font-size="{size}">{html.escape(text)}</text>')
        for key, x, y in floor['leds']:
            out.append(f'<circle class="led unknown" id="{key}" cx="{X(x)}" cy="{Y(y)}" r="2.7"/>')
    out.append('</svg>')
    return ''.join(out)


def channels():
    """Channel number -> LED key and name, as declared in synoptic.yaml."""
    with open(os.path.join(HERE, 'synoptic.yaml'), encoding='utf-8') as f:
        text = f.read()
    found = re.findall(r'id: s(\d\d)\n    name: "\d\d ([^"]+)"\n    internal: true\n    entity_id: \$\{(\w+)\}', text)
    result = {number: {'led': key, 'name': name} for number, name, key in found}
    leds = [key for floor in (plan.PT, plan.PP) for key, _, _ in floor['leds']]
    assert sorted(c['led'] for c in result.values()) == sorted(leds), 'plan.py and synoptic.yaml disagree'
    return result


def build():
    dump = lambda value: json.dumps(value, ensure_ascii=False)
    return ('// Generated by make_page.py: do not edit by hand.\n'
            f'const CSS = {dump(CSS)};\n'
            f'const SVG = {dump(svg())};\n'
            f'const CHANNELS = {dump(channels())};\n' + SCRIPT)


if __name__ == '__main__':
    js = build()
    with open(os.path.join(HERE, 'synoptic_www.js'), 'w', encoding='utf-8', newline='\n') as f:
        f.write(js)
    print(len(js.encode('utf-8')), 'bytes written')
