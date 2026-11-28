"""Floor plans of an invented two storey house, in millimetres.

Replace the rectangles below with the plan of your own house. Each floor is 81.7 x 223.6 mm;
rectangles are (x0, y0, x1, y1) with the origin at the bottom left corner of the floor.

Run with: python plan.py   (writes dxf/ground_floor.dxf and dxf/first_floor.dxf)
"""
import os

MIN_WALL = 1.6      # mm, thinner walls are widened so that they can be printed
LED_D = 5.0
W, H = 81.7, 223.6


def identity(x, y):
    return (x, y)


def stairs(x0, y0, x1, y1, step=4):
    lines = [(x0, y, x1, y) for y in range(y0, y1 + 1, step)]
    return lines + [(x0, y0, x0, y1)]


GARDEN_LINES = [(1, 199, 80.7, 199), (1, 24, 80.7, 24)]

PT = dict(
    name='ground_floor', conv=identity, outline=(0, 0, W, H),
    walls=[
        # outer walls
        (2, 30, 4, 192), (78, 30, 80, 192),
        (2, 192, 10, 194), (40, 192, 60, 194), (70, 192, 80, 194),
        (2, 28, 14, 30), (24, 28, 56, 30), (66, 28, 80, 30),
        # living room / kitchen / hall
        (4, 88, 50, 90), (62, 88, 78, 90),
        (44, 90, 46, 105), (44, 117, 46, 135), (4, 135, 46, 137),
        # garage and bathroom
        (4, 148, 28, 150), (38, 148, 78, 150), (50, 150, 52, 192), (52, 158, 60, 160), (68, 158, 78, 160),
    ],
    openings=[
        (14, 28, 24, 30), (56, 28, 66, 30), (10, 192, 40, 194), (60, 192, 70, 194),
        (50, 88, 62, 90), (44, 105, 46, 117), (28, 148, 38, 150), (60, 158, 68, 160),
    ],
    stairs=stairs(60, 96, 78, 132),
    outdoor_rects=[],
    outdoor_lines=GARDEN_LINES,
    labels=[('GROUND FLOOR', W / 2, 219.5), ('FRONT', 20, 209), ('GATE', 50, 204.5), ('CAM', 68, 204.5),
            ('BACK', 20, 11), ('CAM', 50, 19), ('PIR', 68, 19),
            ('LIVING ROOM', 41, 59), ('KITCHEN', 21.5, 112.5), ('GARAGE', 27, 171), ('BATH', 65, 175)],
    leds=[
        ('gate', 50, 211), ('motion_front_camera', 68, 211), ('door_1', 19, 36), ('door_2', 61, 36),
        ('motion_1', 72, 80), ('motion_2', 10, 128), ('door_3', 38, 111), ('motion_3', 10, 156),
        ('door_4', 56, 96), ('window_1', 65, 185), ('garage_door', 25, 185),
        ('motion_back_camera', 50, 10), ('motion_4', 68, 10),
    ],
)

PP = dict(
    name='first_floor', conv=identity, outline=(0, 0, W, H),
    walls=[
        (2, 30, 4, 135), (2, 145, 4, 158), (78, 30, 80, 145), (2, 28, 80, 30),
        # bedrooms 1 and 2
        (40, 30, 42, 85), (4, 85, 22, 87), (32, 85, 52, 87), (62, 85, 78, 87),
        # bathroom
        (4, 103, 32, 105), (30, 105, 32, 118), (30, 128, 32, 158),
        # bedroom 3
        (32, 135, 44, 137), (54, 135, 78, 137), (78, 154, 80, 158),
        # terrace door, window and railing
        (2, 158, 12, 160), (22, 158, 66, 160), (76, 158, 80, 160),
        (2, 160, 3, 194), (79, 160, 80, 194), (2, 193, 80, 194),
    ],
    openings=[
        (22, 85, 32, 87), (52, 85, 62, 87), (30, 118, 32, 128), (2, 135, 4, 145), (44, 135, 54, 137),
        (12, 158, 22, 160), (66, 158, 76, 160), (78, 145, 80, 154),
    ],
    stairs=stairs(60, 92, 78, 128),
    outdoor_rects=[],
    outdoor_lines=[],
    labels=[('FIRST FLOOR', W / 2, 219.5), ('BEDROOM 1', 22, 57), ('BEDROOM 2', 60, 57), ('BATH', 17, 120),
            ('BEDROOM 3', 50, 147.5), ('TERRACE', W / 2, 178)],
    leds=[
        ('door_5', 27, 79), ('door_6', 57, 79), ('motion_5', 10, 95), ('door_7', 38, 123),
        ('window_2', 10, 140), ('window_3', 71, 151), ('door_8', 17, 167), ('motion_6', 72, 186),
    ],
)


def mm_rect(plan, r, min_size=0.0):
    box = [min(r[0], r[2]), min(r[1], r[3]), max(r[0], r[2]), max(r[1], r[3])]
    for lo, hi in ((0, 2), (1, 3)):
        missing = min_size - (box[hi] - box[lo])
        if missing > 0:
            box[lo] -= missing / 2
            box[hi] += missing / 2
    return [round(v, 2) for v in box]


def write_dxf(path, plan):
    """Minimal DXF R12 of one floor (walls, openings, stairs, labels, LED holes)."""
    o = []

    def g(*pairs):
        for code, value in pairs:
            o.extend((str(code), f'{value:.3f}' if isinstance(value, float) else str(value)))

    def line(layer, x0, y0, x1, y1):
        g((0, 'LINE'), (8, layer), (10, float(x0)), (20, float(y0)), (11, float(x1)), (21, float(y1)))

    def rect(layer, r):
        x0, y0, x1, y1 = r
        for a, b in (((x0, y0), (x1, y0)), ((x1, y0), (x1, y1)), ((x1, y1), (x0, y1)), ((x0, y1), (x0, y0))):
            line(layer, *a, *b)

    g((0, 'SECTION'), (2, 'HEADER'), (9, '$ACADVER'), (1, 'AC1009'), (9, '$INSUNITS'), (70, 4), (0, 'ENDSEC'))
    g((0, 'SECTION'), (2, 'ENTITIES'))
    for r in plan['walls']:
        rect('WALLS', mm_rect(plan, r, MIN_WALL))
    for r in plan['openings']:
        rect('OPENINGS', mm_rect(plan, r))
    rect('OUTLINE', plan['outline'])
    for s in plan['stairs'] + plan['outdoor_lines']:
        line('STAIRS', *s)
    for text, x, y in plan['labels']:
        g((0, 'TEXT'), (8, 'LABELS'), (10, float(x)), (20, float(y)), (40, 3.8), (1, text), (72, 1),
          (11, float(x)), (21, float(y)))
    for _, x, y in plan['leds']:
        g((0, 'CIRCLE'), (8, 'LEDS'), (10, float(x)), (20, float(y)), (40, LED_D / 2))
    g((0, 'ENDSEC'), (0, 'EOF'))
    with open(path, 'w', newline='\r\n') as f:
        f.write('\n'.join(o) + '\n')


if __name__ == '__main__':
    here = os.path.dirname(os.path.abspath(__file__))
    os.makedirs(os.path.join(here, 'dxf'), exist_ok=True)
    for floor in (PT, PP):
        write_dxf(os.path.join(here, 'dxf', floor['name'] + '.dxf'), floor)
        print(floor['name'], len(floor['leds']), 'LEDs')
