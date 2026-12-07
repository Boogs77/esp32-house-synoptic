"""Fusion 360 script: model of the DC jack (female 5.5 x 2.1 with screw terminal) placed in its seat.

Run with the design built by build_synoptic.py open. Writes models/dc_jack_5.5x2.1.step and .stl. It makes a new design with the jack, a copy of the
seat cut out of the box and the fork, then reports the interferences and saves two pictures.
Millimetres; x from the tip of the metal collar, y across, z above the floor of the seat.
"""
import adsk.core
import adsk.fusion

import os

HERE = os.path.dirname(os.path.abspath(__file__))
SHOTS = os.path.join(HERE, '..', 'images', 'dc_jack_')
MODEL = os.path.join(HERE, 'models', 'dc_jack_5.5x2.1')
DOCUMENT = 'DC jack 5.5x2.1'
AXIS = 5.0                      # measured top of the metal collar 8.4; the d 10 black collar needs 5.0
TIP_X = 0.3                     # tip of the metal collar, from the outer face of the side wall
BODY_END, TOTAL = 31.9, 35.4
TOP = 12.0                      # height of the black body; the green terminal is flush with it
GREEN_LOW = 1.0                 # the terminal starts 1 mm above the bottom of the black body
SCREW_X, SCREW_Y = 32.4, 2.6    # screws, from the top view photo
MARK_X, MARK_Y = 25.9, 3.1      # "-" (upper in the top view with the socket on the left) and "+"
RIBS = [(11.35, 12.6), (13.6, 14.4), (15.4, 16.2), (17.2, 18.0), (18.95, 19.75), (20.75, 21.45)]


def run(_context: str):
    app = adsk.core.Application.get()
    source = next(d for d in app.documents if d.name.startswith('House synoptic'))
    source.activate()
    enclosure = adsk.fusion.Design.cast(app.activeProduct)
    parts = {o.component.name: o.component.bRepBodies.item(0) for o in enclosure.rootComponent.occurrences}
    tbm = adsk.fusion.TemporaryBRepManager.get()
    P, V = adsk.core.Point3D.create, adsk.core.Vector3D.create
    cut = adsk.fusion.BooleanTypes.DifferenceBooleanType
    union = adsk.fusion.BooleanTypes.UnionBooleanType
    keep = adsk.fusion.BooleanTypes.IntersectionBooleanType
    bb = parts['Box'].boundingBox
    yc, z0 = (bb.minPoint.y + bb.maxPoint.y) * 5, bb.minPoint.z * 10 + 2.4   # mm: axis line and seat floor

    def box(x0, y0, x1, y1, za, zb):
        return tbm.createBox(adsk.core.OrientedBoundingBox3D.create(
            P((x0 + x1) / 20, (y0 + y1) / 20, (za + zb) / 20), V(1, 0, 0), V(0, 1, 0),
            (x1 - x0) / 10, (y1 - y0) / 10, (zb - za) / 10))

    def cyl(a, b, d):
        return tbm.createCylinderOrCone(P(*(v / 10 for v in a)), d / 20, P(*(v / 10 for v in b)), d / 20)

    def local(body):            # from box coordinates to seat coordinates
        copy = tbm.copy(body)
        move = adsk.core.Matrix3D.create()
        move.translation = V(0, -yc / 10, -z0 / 10)
        tbm.transform(copy, move)
        return copy

    seat = local(parts['Box'])
    tbm.booleanOperation(seat, box(0, -12, 40, 12, -2.4, 16), keep)
    fork = local(parts['Fork'])

    def x(d):
        return TIP_X + d

    def at(d, y=0.0, z=AXIS):
        return (x(d), y, z)

    # metal collar: open socket with the centre pin well inside; the front edge is rounded afterwards
    metal = cyl(at(0), at(3.7), 7.1)
    tbm.booleanOperation(metal, cyl(at(-1), at(3.7), 5.6), cut)
    tbm.booleanOperation(metal, cyl(at(1.2), at(3.8), 2.1), union)
    black = cyl(at(3.7), at(11.35), 10.0)
    tbm.booleanOperation(black, cyl(at(3.0), at(7.0), 5.6), cut)

    def slab(a, b, shrink):
        """Slice of the ribbed part: width 10.8 to 13.4, height 10 to 12."""
        f = ((a + b) / 2 - 11.35) / (22.5 - 11.35)
        half = (10.8 + 2.6 * f) / 2 - shrink
        return box(x(a), -half, x(b) + 0.01, half, 0, 10.0 + 2.0 * f - shrink)

    edge = 11.35
    for a, b in RIBS:
        if a > edge:
            tbm.booleanOperation(black, slab(edge, a, 0.4), union)
        tbm.booleanOperation(black, slab(a, b, 0.0), union)
        edge = b
    tbm.booleanOperation(black, slab(edge, 22.5, 0.4), union)
    tbm.booleanOperation(black, box(x(22.5), -7, x(BODY_END), 7, 0, TOP), union)

    green = box(x(29.3), -5, x(TOTAL), 5, GREEN_LOW, TOP)
    tbm.booleanOperation(black, tbm.copy(green), cut)
    screws = []
    for side in (-1, 1):
        y = side * SCREW_Y
        tbm.booleanOperation(green, cyl(at(SCREW_X, y, TOP - 3.5), at(SCREW_X, y, TOP + 1), 3.9), cut)
        tbm.booleanOperation(green, box(x(31.5), y - 1.5, x(TOTAL) + 1, y + 1.5, 3.5, 7.5), cut)     # wire entry
        screw = cyl(at(SCREW_X, y, TOP - 3.5), at(SCREW_X, y, TOP - 0.5), 3.6)
        for dx, dy in ((1.3, 0.3), (0.3, 1.3)):     # cross head
            tbm.booleanOperation(screw, box(x(SCREW_X) - dx, y - dy, x(SCREW_X) + dx, y + dy,
                                            TOP - 1.4, TOP), cut)
        screws.append(screw)

    marks = []
    for side, plus in ((1, False), (-1, True)):
        y = side * MARK_Y
        ring = cyl(at(MARK_X, y, TOP), at(MARK_X, y, TOP + 0.1), 3.2)
        tbm.booleanOperation(ring, cyl(at(MARK_X, y, TOP - 1), at(MARK_X, y, TOP + 1), 2.6), cut)
        marks.append(ring)
        marks.append(box(x(MARK_X) - 0.18, y - 0.8, x(MARK_X) + 0.18, y + 0.8, TOP, TOP + 0.1))
        if not plus:        # "-" runs across the jack, as printed on the part
            continue
        marks.append(box(x(MARK_X) - 0.8, y - 0.18, x(MARK_X) - 0.18, y + 0.18, TOP, TOP + 0.1))
        marks.append(box(x(MARK_X) + 0.18, y - 0.18, x(MARK_X) + 0.8, y + 0.18, TOP, TOP + 0.1))
    jack = ([('metal', metal), ('black', black), ('green', green)] + [('metal', s) for s in screws]
            + [('mark', m) for m in marks])

    for label, other in (('seat', seat), ('fork', fork)):
        for name, body in jack:
            common = tbm.copy(body)
            tbm.booleanOperation(common, tbm.copy(other), keep)
            if common.volume > 0.0005:      # cm3
                b = common.boundingBox
                print('overlap %s / %s: %.1f mm3, x %.1f..%.1f z %.1f..%.1f' % (
                    name, label, common.volume * 1000, b.minPoint.x * 10, b.maxPoint.x * 10,
                    b.minPoint.z * 10, b.maxPoint.z * 10))
    print('checked')

    target = next((d for d in app.documents if d.name.startswith(DOCUMENT)), None)
    if target:
        target.activate()
        old = adsk.fusion.Design.cast(app.activeProduct).rootComponent.occurrences
        for index in reversed(range(old.count)):
            old.item(index).deleteMe()
    else:
        app.documents.add(adsk.core.DocumentTypes.FusionDesignDocumentType)
    design = adsk.fusion.Design.cast(app.activeProduct)
    design.designType = adsk.fusion.DesignTypes.DirectDesignType
    root = design.rootComponent
    library = None
    for lib in app.materialLibraries:
        library = library or next((a for a in lib.appearances
                                   if a.name.startswith(('Plastic - Matte', 'Plastica - Opaca', 'Plastic', 'Plastica'))),
                                  None)
    looks = {}
    for key, rgb in {'metal': (200, 200, 205), 'black': (72, 72, 78), 'green': (30, 150, 100),
                     'seat': (215, 215, 210), 'fork': (235, 140, 30), 'mark': (150, 150, 150)}.items():
        made = design.appearances.itemByName('jack ' + key) or design.appearances.addByCopy(library, 'jack ' + key)
        for prop in made.appearanceProperties:
            if prop.objectType.endswith('ColorProperty') and prop.id in ('opaque_albedo', 'generic_diffuse',
                                                                         'surface_albedo'):
                prop.value = adsk.core.Color.create(*rgb, 255)
        looks[key] = made

    def component(name, bodies):
        occurrence = root.occurrences.addNewComponent(adsk.core.Matrix3D.create())
        occurrence.component.name = name
        for colour, body in bodies:
            occurrence.component.bRepBodies.add(body).appearance = looks[colour]

    component('DC jack', jack)
    component('Seat', [('seat', seat)])
    component('Fork', [('fork', fork)])

    socket = next(o for o in root.occurrences if o.component.name == 'DC jack').component
    front = adsk.core.ObjectCollection.create()
    for edge in socket.bRepBodies.item(0).edges:
        circle = adsk.core.Circle3D.cast(edge.geometry)
        if circle and abs(circle.center.x - TIP_X / 10) < 1e-4 and abs(circle.radius - 0.355) < 1e-4:
            front.add(edge)
    assert front.count == 1, 'front edge of the collar not found'
    fillet = socket.features.filletFeatures.createInput()
    fillet.addConstantRadiusEdgeSet(front, adsk.core.ValueInput.createByReal(0.06), False)
    socket.features.filletFeatures.add(fillet)

    view = app.activeViewport
    others = [o for o in root.occurrences if o.component.name != 'DC jack']
    for name, eye, up, alone in (('seat', (-3.0, -6.0, 6.0), (0, 0, 1), False), ('top', (1.8, 0, 12.0), (0, 1, 0), True),
                                 ('front', (-7.0, -3.5, 3.5), (0, 0, 1), True)):
        for occurrence in others:
            occurrence.isLightBulbOn = not alone
        camera = view.camera
        camera.isSmoothTransition = False
        camera.cameraType = adsk.core.CameraTypes.OrthographicCameraType
        camera.target = P(1.8, 0, 0.5)
        camera.eye = P(*eye)
        camera.upVector = V(*up)
        view.camera = camera
        adsk.doEvents()
        view.fit()
        adsk.doEvents()
        view.saveAsImageFile(SHOTS + name + '.png', 1200, 800)
    for occurrence in others:
        occurrence.isLightBulbOn = True
    view.fit()
    os.makedirs(os.path.dirname(MODEL), exist_ok=True)
    manager = design.exportManager
    print('step', manager.execute(manager.createSTEPExportOptions(MODEL + '.step', socket)))
    merged = tbm.copy(jack[0][1])
    for _, body in jack[1:]:
        tbm.booleanOperation(merged, tbm.copy(body), union)
    stl = root.occurrences.addNewComponent(adsk.core.Matrix3D.create())
    options = manager.createSTLExportOptions(stl.component.bRepBodies.add(merged), MODEL + '.stl')
    options.meshRefinement = adsk.fusion.MeshRefinementSettings.MeshRefinementHigh
    print('stl', manager.execute(options))
    stl.deleteMe()
    print('design', app.activeDocument.name)
