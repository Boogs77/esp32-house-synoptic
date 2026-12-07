"""Fusion 360 script: front panel, box, snap-on bezel and prop leg of the house synoptic panel.

Box (back and sides in one piece) -> the panel rests on a ledge inside it -> a thin bezel is pushed
over the box and holds the panel, without glue or screws.
It builds into the open design called DOCUMENT if there is one, otherwise into a new design.
All dimensions below are in millimetres; the Fusion API works in centimetres.
"""
import math
import os
import sys

import adsk.core
import adsk.fusion

HERE = os.path.dirname(os.path.abspath(__file__))

PLATE_T = 3.0
MARGIN = 2.0        # plate border around the traced plan
WALL_H = 4.0
SILL_H = 1.0        # doors and windows
STAIR_H = 0.8
OUTDOOR_H = 0.6
LINE_W = 0.8
INK_T = 0.2         # top layer of the letters, printed in black as a separate part
TEXT_H = 0.6
TEXT_SIZE = 3.8     # bold, so that the strokes are wider than a 0.4 mm nozzle
TITLE_SIZE = 5.0
TEXT_FONT = 'Arial'
LED_HOLE = 5.2
PANEL_H = 227.6
GAP = 9.0           # between the two floors
MULLION = 8.0       # central bar of the bezel, in front of the gap
PLAY = 0.2          # clearance on each side of the panel
LIP = 1.5           # how much the bezel covers the panel edge

# box: z = 0 is the front face of the panel
RIM = 2.0           # box wall around the panel
LEDGE = 2.0         # the panel rests on it
RECESS = 6.0        # panel face below the front edge of the box
CAVITY = 24.0       # free depth behind the panel
BACK_T = 2.4

# bezel: skirt around the outside of the box, nominal clearance zero (push fit)
SKIRT_T = 1.6
SKIRT_D = 5.0
FACE_T = 1.2

# main board (the PCB will be designed to these dimensions)
PCB_W, PCB_H = 94.0, 94.0
PCB_Y = 10.0
HOLE_INSET = 3.5
STANDOFF_D, STANDOFF_H, PILOT_D = 7.0, 4.0, 2.5

# DC barrel jack (female 5.5 x 2.1, with screw terminal) in a seat on the left side wall (seen from the
# front), half way up. A round hole lets only the metal collar through: the black collar (d 10) rests
# against the inside of the wall. The jack is slid forwards into the hole, then a fork dropped into two
# grooves behind the black body keeps it there. Check with the test print (tools/make_test_piece.py).
# Jack (mm): overall 35.4, metal collar d 7.1 x 3.7, black body 14 wide x 12 high, ending about 3.5
# before the green terminal (10 wide), top of the metal collar 8.4 above the table.
JACK_AXIS = 5.0        # axis of the jack above the floor of the seat
JACK_HOLE_D = 7.6
# half inner width of the seat: (distance from the outer face of the side wall, half width)
JACK_PROFILE = [(4.0, 5.25), (9.8, 5.25), (22.8, 7.25), (35.9, 7.25)]
JACK_WALL = 1.2
JACK_SEAT_H = 9.0      # height of the seat walls
JACK_STOP_X = 32.4     # front face of the fork, just behind the black body
JACK_FORK_T = 2.0
JACK_FORK_PLAY = 0.2   # extra width of the grooves for the fork
JACK_GROOVE = 1.2      # depth of the grooves in the side walls
JACK_BLOCK_X = 30.9    # thicker walls around the grooves, from here to the end of the seat
JACK_BLOCK_HALF = 9.6  # half outer width there
JACK_FORK_H = 14.0
JACK_NOTCH_W = 10.4    # slot of the fork around the green terminal
JACK_NOTCH_H = 12.3    # the terminal is flush with the top of the black body (12)

# prop leg, like a photo frame
LEG_T = 6.0
LEG_TILT = 12.0     # degrees

DOCUMENT = 'House synoptic'


def paint(app, design):
    """White panel; black letters (top layer), box, bezel and leg."""
    def appearance(name, rgb):
        found = design.appearances.itemByName(name)
        if found:
            return found
        source = None
        for prefixes in (('Plastic - Matte', 'Plastica - Opaca'), ('Plastic', 'Plastica')):
            for lib in app.materialLibraries:
                source = source or next((a for a in lib.appearances if a.name.startswith(prefixes)), None)
        made = design.appearances.addByCopy(source, name)
        for prop in made.appearanceProperties:
            if prop.objectType.endswith('ColorProperty') and prop.id in ('opaque_albedo', 'generic_diffuse',
                                                                        'surface_albedo'):
                prop.value = adsk.core.Color.create(*rgb, 255)
        return made

    white = appearance('Synoptic white', (245, 245, 242))
    black = appearance('Synoptic black', (22, 22, 22))
    for occurrence in design.rootComponent.occurrences:
        for body in occurrence.component.bRepBodies:
            body.appearance = white if body.name == 'Panel' else black


def run(_context):
    sys.dont_write_bytecode = True
    if HERE not in sys.path:
        sys.path.insert(0, HERE)
    sys.modules.pop('plan', None)
    import plan as m

    app = adsk.core.Application.get()
    doc = next((d for d in app.documents if d.name.startswith(DOCUMENT)), None)
    if doc:
        doc.activate()
    else:
        app.documents.add(adsk.core.DocumentTypes.FusionDesignDocumentType)
    design = adsk.fusion.Design.cast(app.activeProduct)
    design.designType = adsk.fusion.DesignTypes.DirectDesignType
    root = design.rootComponent
    for index in reversed(range(root.occurrences.count)):   # rebuild from scratch
        root.occurrences.item(index).deleteMe()
    tbm = adsk.fusion.TemporaryBRepManager.get()
    P3 = adsk.core.Point3D.create
    V3 = adsk.core.Vector3D.create
    union = adsk.fusion.BooleanTypes.UnionBooleanType
    cut = adsk.fusion.BooleanTypes.DifferenceBooleanType
    keep = adsk.fusion.BooleanTypes.IntersectionBooleanType

    def box(x0, y0, x1, y1, z0, z1):
        centre = P3((x0 + x1) / 20, (y0 + y1) / 20, (z0 + z1) / 20)
        return tbm.createBox(adsk.core.OrientedBoundingBox3D.create(
            centre, V3(1, 0, 0), V3(0, 1, 0), (x1 - x0) / 10, (y1 - y0) / 10, (z1 - z0) / 10))

    def cylinder(a, b, d):
        return tbm.createCylinderOrCone(P3(*(v / 10 for v in a)), d / 20, P3(*(v / 10 for v in b)), d / 20)

    def add(target, tool, op=union):
        if not tbm.booleanOperation(target, tool, op):
            raise RuntimeError('boolean operation failed')

    def component(name):
        occ = root.occurrences.addNewComponent(adsk.core.Matrix3D.create())
        occ.component.name = name
        return occ.component

    def put(comp, body, name):
        comp.bRepBodies.add(body).name = name

    extents = []   # (text, width, height, centre x, centre y) of every label, in mm

    def text_bodies(comp, labels):
        """Raised text on the plate surface; labels are (text, x, y, size)."""
        sketch = comp.sketches.add(comp.xYConstructionPlane)
        out = []
        for text, x, y, size in labels:
            lines = text.split('\n')
            half_w, half_h = 30.0, size * len(lines)
            item = sketch.sketchTexts.createInput2(text, size / 10)
            item.fontName = TEXT_FONT
            item.textStyle = adsk.fusion.TextStyles.TextStyleBold
            item.setAsMultiLine(P3((x - half_w) / 10, (y - half_h) / 10, 0),
                                P3((x + half_w) / 10, (y + half_h) / 10, 0),
                                adsk.core.HorizontalAlignments.CenterHorizontalAlignment,
                                adsk.core.VerticalAlignments.MiddleVerticalAlignment, 0)
            made = comp.features.extrudeFeatures.addSimple(
                sketch.sketchTexts.add(item), adsk.core.ValueInput.createByReal(TEXT_H / 10),
                adsk.fusion.FeatureOperations.NewBodyFeatureOperation)
            bodies = [made.bodies.item(i) for i in range(made.bodies.count)]
            # centre the letters themselves on (x, y): the text box is not exactly symmetric
            copies = [tbm.copy(b) for b in bodies]
            lo_x = min(b.boundingBox.minPoint.x for b in copies)
            hi_x = max(b.boundingBox.maxPoint.x for b in copies)
            lo_y = min(b.boundingBox.minPoint.y for b in copies)
            hi_y = max(b.boundingBox.maxPoint.y for b in copies)
            move = adsk.core.Matrix3D.create()
            move.translation = V3(x / 10 - (lo_x + hi_x) / 2, y / 10 - (lo_y + hi_y) / 2, 0)
            for b in copies:
                tbm.transform(b, move)
            extents.append((text.replace('\n', ' '), (hi_x - lo_x) * 10, (hi_y - lo_y) * 10, x, y))
            out += copies
            for b in bodies:
                b.deleteMe()
        sketch.deleteMe()
        return out

    # ---- layout: both floors on one front panel -------------------------------
    sizes = {}
    for plan in (m.PT, m.PP):
        x0, y0, x1, y1 = m.mm_rect(plan, plan['outline'])
        sizes[plan['name']] = (x0, y0, x1 - x0, y1 - y0)
    floor_w, floor_h = sizes['ground_floor'][2:]
    panel_w = 2 * MARGIN + 2 * floor_w + GAP
    panel_h = PANEL_H
    px0, py0 = RIM + PLAY, RIM + PLAY
    width = panel_w + 2 * (RIM + PLAY)      # outside of the box
    height = panel_h + 2 * (RIM + PLAY)
    base_y = py0 + (panel_h - floor_h) / 2
    origin = {'ground_floor': (px0 + MARGIN, base_y),
              'first_floor': (px0 + MARGIN + floor_w + GAP, base_y)}

    panel = box(px0, py0, px0 + panel_w, py0 + panel_h, -PLATE_T, 0)
    mid_x = px0 + panel_w / 2
    comp = component('Panel')
    warnings, holes, labels, all_walls = [], [], [], []
    for plan in (m.PT, m.PP):
        name = plan['name']
        dx = origin[name][0] - sizes[name][0]
        dy = origin[name][1] - sizes[name][1]

        def raised(r, top, min_size=0.0):
            x0, y0, x1, y1 = m.mm_rect(plan, r, min_size)
            add(panel, box(x0 + dx, y0 + dy, x1 + dx, y1 + dy, -0.05, top))

        walls = [m.mm_rect(plan, r, m.MIN_WALL) for r in plan['walls']]
        all_walls += [(a + dx, b + dy, c + dx, d + dy) for a, b, c, d in walls]
        for r in plan['walls']:
            raised(r, WALL_H, m.MIN_WALL)
        for r in plan['openings']:
            raised(r, SILL_H, LINE_W)
        for rx0, ry0, rx1, ry1 in plan['outdoor_rects']:
            for r in ((rx0, ry0, rx1, ry0), (rx0, ry1, rx1, ry1), (rx0, ry0, rx0, ry1), (rx1, ry0, rx1, ry1)):
                raised(r, OUTDOOR_H, LINE_W)
        for r in plan['outdoor_lines']:
            raised(r, OUTDOOR_H, LINE_W)
        for ax, ay, bx, by in plan['stairs']:
            if ax == bx or ay == by:    # diagonal marks are left out
                raised((min(ax, bx), min(ay, by), max(ax, bx), max(ay, by)), STAIR_H, LINE_W)

        for text, x, y in plan['labels']:
            tx, ty = plan['conv'](x, y)
            title = text.endswith('FLOOR')
            labels.append((text if title else text.replace(' ', '\n'), tx + dx, ty + dy,
                           TITLE_SIZE if title else TEXT_SIZE))
        for led, x, y in plan['leds']:
            lx, ly = plan['conv'](x, y)
            for wx0, wy0, wx1, wy1 in walls:
                gap = ((lx - min(max(lx, wx0), wx1)) ** 2 + (ly - min(max(ly, wy0), wy1)) ** 2) ** 0.5
                if gap < 3.0:
                    warnings.append(f'{led}: {gap:.1f} mm from a wall')
            holes.append((lx + dx, ly + dy))

    ink = None
    for body in text_bodies(comp, labels):
        top = tbm.copy(body)
        add(top, box(-50, -50, 400, 400, TEXT_H - INK_T, TEXT_H + 1), keep)
        if ink is None:
            ink = top
        else:
            add(ink, top)
        add(panel, body)
    for text, w, h, cx, cy in extents:
        x0, y0, x1, y1 = cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2
        for hx, hy in holes:
            if ((hx - min(max(hx, x0), x1)) ** 2 + (hy - min(max(hy, y0), y1)) ** 2) ** 0.5 < LED_HOLE / 2:
                warnings.append(f'label {text} over a LED hole at {hx:.0f},{hy:.0f}')
        for wx0, wy0, wx1, wy1 in all_walls:
            if min(x1, wx1) - max(x0, wx0) > 0.3 and min(y1, wy1) - max(y0, wy0) > 0.3:
                warnings.append(f'label {text} may touch a wall')
                break
    for hx, hy in holes:
        add(panel, cylinder((hx, hy, -PLATE_T - 1), (hx, hy, WALL_H + 2), LED_HOLE), cut)
    add(panel, tbm.copy(ink), cut)
    put(comp, panel, 'Panel')
    put(comp, ink, 'Letters')

    # ---- box: back and sides in one piece --------------------------------------
    z_front, z_inner = RECESS, -PLATE_T - CAVITY
    z_back = z_inner - BACK_T
    cx = width / 2
    wall = RIM + LEDGE
    case = box(0, 0, width, height, z_back, z_front)
    add(case, box(RIM, RIM, width - RIM, height - RIM, -PLATE_T, z_front + 1), cut)       # panel seat
    add(case, box(wall, wall, width - wall, height - wall, z_inner, -PLATE_T + 0.01), cut)

    # board standoffs
    standoffs = [(cx + i * (PCB_W / 2 - HOLE_INSET), PCB_Y + PCB_H / 2 + j * (PCB_H / 2 - HOLE_INSET))
                 for i in (-1, 1) for j in (-1, 1)]
    for sx, sy in standoffs:
        add(case, cylinder((sx, sy, z_inner - 0.01), (sx, sy, z_inner + STANDOFF_H), STANDOFF_D))
        add(case, cylinder((sx, sy, z_inner - 1.2), (sx, sy, z_inner + STANDOFF_H + 1), PILOT_D), cut)

    # seat of the DC jack
    def prism(points, z0, z1):
        sketch = comp_tool.sketches.add(comp_tool.xYConstructionPlane)
        lines = sketch.sketchCurves.sketchLines
        pts = [P3(x / 10, y / 10, 0) for x, y in points]
        first = last = lines.addByTwoPoints(pts[0], pts[1])
        for point in pts[2:]:
            last = lines.addByTwoPoints(last.endSketchPoint, point)
        lines.addByTwoPoints(last.endSketchPoint, first.startSketchPoint)
        made = comp_tool.features.extrudeFeatures.addSimple(
            sketch.profiles.item(0), adsk.core.ValueInput.createByReal((z1 - z0) / 10),
            adsk.fusion.FeatureOperations.NewBodyFeatureOperation)
        body = tbm.copy(made.bodies.item(0))
        made.bodies.item(0).deleteMe()
        sketch.deleteMe()
        lift = adsk.core.Matrix3D.create()
        lift.translation = V3(0, 0, z0 / 10)
        tbm.transform(body, lift)
        return body

    comp_tool = component('Tool')
    yc = height / 2
    half_body = max(h for _, h in JACK_PROFILE)
    seat_end, half_end = JACK_PROFILE[-1]
    top = z_inner + JACK_SEAT_H

    def outline(grow, start, end):
        side = [(start, JACK_PROFILE[0][1])] + JACK_PROFILE[1:-1] + [(end, half_end)]
        return [(x, yc + h + grow) for x, h in side] + [(x, yc - h - grow) for x, h in reversed(side)]

    seat = prism(outline(JACK_WALL, wall - 0.01, seat_end), z_inner - 0.01, top)
    add(seat, box(JACK_BLOCK_X, yc - JACK_BLOCK_HALF, seat_end, yc + JACK_BLOCK_HALF, z_inner - 0.01, top))
    add(seat, prism(outline(0, wall - 1, seat_end + 1), z_inner, top + 1), cut)
    groove_end = JACK_STOP_X + JACK_FORK_T + JACK_FORK_PLAY
    add(seat, box(JACK_STOP_X, yc - half_end - JACK_GROOVE, groove_end, yc + half_end + JACK_GROOVE,
                  z_inner, top + 1), cut)
    add(case, seat)
    add(case, cylinder((-1, yc, z_inner + JACK_AXIS), (wall + 0.01, yc, z_inner + JACK_AXIS), JACK_HOLE_D), cut)
    for index in reversed(range(root.occurrences.count)):
        if root.occurrences.item(index).component == comp_tool:
            root.occurrences.item(index).deleteMe()

    # fork behind the black body of the jack, shown in place
    half_fork = half_end + JACK_GROOVE - 0.15
    x0 = JACK_STOP_X + JACK_FORK_PLAY / 2
    fork = box(x0, yc - half_fork, x0 + JACK_FORK_T, yc + half_fork, z_inner, z_inner + JACK_FORK_H)
    add(fork, box(x0 - 1, yc - JACK_NOTCH_W / 2, x0 + JACK_FORK_T + 1, yc + JACK_NOTCH_W / 2,
                  z_inner - 1, z_inner + JACK_NOTCH_H), cut)
    put(component('Fork'), fork, 'Fork')

    # slot for the hook of the prop leg
    add(case, box(cx - LEG_T / 2 - 0.2, 150, cx + LEG_T / 2 + 0.2, 164.5, z_back - 1, z_inner + 1), cut)

    # ventilation slots in the back
    slots = 0
    keep_out = [(0, yc - half_body - 5, seat_end + 4, yc + half_body + 5)]
    keep_out += [(sx - 6, sy - 6, sx + 6, sy + 6) for sx, sy in standoffs]
    for row in range(int((height - 24) // 7)):
        y = 12 + row * 7
        for sx0 in (14, 50, cx + 12, cx + 48):
            sx1 = min(sx0 + 30, width - 14)
            if any(sx0 < kx1 and sx1 > kx0 and y < ky1 and y + 3 > ky0 for kx0, ky0, kx1, ky1 in keep_out):
                continue
            add(case, box(sx0, y, sx1, y + 3, z_back - 1, z_inner + 0.01), cut)
            slots += 1
    put(component('Box'), case, 'Box')

    # ---- bezel: pushed over the box, holds the panel ---------------------------
    z_face = z_front + FACE_T

    def window(z0, z1):
        return box(px0 + LIP, py0 + LIP, width - px0 - LIP, height - py0 - LIP, z0, z1)

    bezel = box(-SKIRT_T, -SKIRT_T, width + SKIRT_T, height + SKIRT_T, z_front - SKIRT_D, z_face)
    add(bezel, box(0, 0, width, height, z_front - SKIRT_D - 1, z_front), cut)           # over the box
    add(bezel, window(z_front - 1, z_face + 1), cut)
    lip = box(RIM + 0.1, RIM + 0.1, width - RIM - 0.1, height - RIM - 0.1, 0.0, z_front + 0.01)
    add(lip, window(-1, z_front + 1), cut)          # inner lip going down to the panel
    add(bezel, lip)
    add(bezel, box(mid_x - MULLION / 2, py0 + LIP - 0.01, mid_x + MULLION / 2, height - py0 - LIP + 0.01,
                   0.0, z_face))
    for wx0, wy0, wx1, wy1 in all_walls:
        if wx0 < mid_x + MULLION / 2 and wx1 > mid_x - MULLION / 2:
            warnings.append(f'a wall is under the central bar near y {wy0:.0f}')
    put(component('Bezel'), bezel, 'Bezel')

    # ---- prop leg: drawn flat in (u = height on the back, v = distance behind it) ----
    comp = component('Leg')
    sketch = comp.sketches.add(comp.xYConstructionPlane)
    slope = math.tan(math.radians(LEG_TILT))
    # hook: the neck (u 152..158) crosses the slot, the tongue (u 144..158) sits behind the wall
    outline = [(80, 0), (152, 0), (152, -BACK_T - 0.2), (144, -BACK_T - 0.2), (144, -BACK_T - 2.7),
               (158, -BACK_T - 2.7), (158, 0), (170, 0), (170, 10), (70 * slope, 70), (58 * slope, 58)]
    points = [P3(u / 10, v / 10, 0) for u, v in outline]
    lines = sketch.sketchCurves.sketchLines
    first = last = lines.addByTwoPoints(points[0], points[1])
    for point in points[2:]:
        last = lines.addByTwoPoints(last.endSketchPoint, point)
    lines.addByTwoPoints(last.endSketchPoint, first.startSketchPoint)
    made = comp.features.extrudeFeatures.addSimple(sketch.profiles.item(0),
                                                   adsk.core.ValueInput.createByReal(LEG_T / 10),
                                                   adsk.fusion.FeatureOperations.NewBodyFeatureOperation)
    leg = tbm.copy(made.bodies.item(0))
    made.bodies.item(0).deleteMe()
    sketch.deleteMe()
    upright = adsk.core.Matrix3D.create()          # u -> +y, v -> -z, thickness -> -x
    upright.setWithCoordinateSystem(P3((cx + LEG_T / 2) / 10, 0, z_back / 10), V3(0, 1, 0), V3(0, 0, -1),
                                    V3(-1, 0, 0))
    tbm.transform(leg, upright)
    put(comp, leg, 'Leg')

    paint(app, design)

    # standing on the table, leaning back: lowest point of every part (table = box rear edge)
    c, sn = math.cos(math.radians(LEG_TILT)), math.sin(math.radians(LEG_TILT))
    for occurrence in root.occurrences:
        body = occurrence.component.bRepBodies.item(0)
        low = min(v.geometry.y * 10 * c + v.geometry.z * 10 * sn for v in body.vertices) - z_back * sn
        print(f'  {occurrence.component.name}: lowest point {low:+.2f} mm from the table')

    # interference between the parts
    bodies = {o.component.name: o.component.bRepBodies.item(0) for o in root.occurrences}
    names = list(bodies)
    for i, a in enumerate(names):
        for b in names[i + 1:]:
            common = tbm.copy(bodies[a])
            tbm.booleanOperation(common, tbm.copy(bodies[b]), keep)
            if common.volume > 0.002:       # cm3
                warnings.append(f'{a} and {b} overlap by {common.volume * 1000:.0f} mm3')

    # ---- report --------------------------------------------------------------
    print(f'box {width:.1f} x {height:.1f} x {z_front - z_back:.1f} mm; with bezel '
          f'{width + 2 * SKIRT_T:.1f} x {height + 2 * SKIRT_T:.1f} x {z_face - z_back:.1f}; '
          f'LED holes {len(holes)}, vent slots {slots}')
    for occ in root.occurrences:
        for body in occ.component.bRepBodies:
            bb = body.boundingBox
            size = [(bb.maxPoint.x - bb.minPoint.x) * 10, (bb.maxPoint.y - bb.minPoint.y) * 10,
                    (bb.maxPoint.z - bb.minPoint.z) * 10]
            print(f'  {body.name}: {size[0]:.1f} x {size[1]:.1f} x {size[2]:.1f} mm, lumps {body.lumps.count}')
    print('warnings:', warnings or 'none')
    app.activeViewport.fit()
