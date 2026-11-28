"""Pack the panel and its black letters into one two colour 3MF (Bambu / Orca / Anycubic Slicer Next).

The object has two parts: the panel (filament 1, white) and the top layer of the letters
(filament 2, black). Run with: python make_3mf.py [panel.stl letters.stl output.3mf]
"""
import os
import struct
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
CORE = 'http://schemas.microsoft.com/3dmanufacturing/core/2015/02'
BED = 250.0


def read_stl(path):
    data = open(path, 'rb').read()
    count = struct.unpack('<I', data[80:84])[0]
    vertices, index, triangles = [], {}, []
    for i in range(count):
        corner = []
        for k in range(3):
            v = tuple(round(c, 4) for c in struct.unpack('<3f', data[96 + i * 50 + k * 12:108 + i * 50 + k * 12]))
            if v not in index:
                index[v] = len(vertices)
                vertices.append(v)
            corner.append(index[v])
        if len(set(corner)) == 3:
            triangles.append(corner)
    return vertices, triangles


def mesh_object(number, name, vertices, triangles):
    v = ''.join(f'<vertex x="{x}" y="{y}" z="{z}"/>' for x, y, z in vertices)
    t = ''.join(f'<triangle v1="{a}" v2="{b}" v3="{c}"/>' for a, b, c in triangles)
    return (f'<object id="{number}" name="{name}" type="model" pid="10" pindex="{number - 1}">'
            f'<mesh><vertices>{v}</vertices><triangles>{t}</triangles></mesh></object>')


def build(panel_stl, letters_stl, output):
    panel, letters = read_stl(panel_stl), read_stl(letters_stl)
    xs, ys, zs = zip(*panel[0])
    # one transform for the whole object: centred on the bed, resting on it
    move = (BED / 2 - (min(xs) + max(xs)) / 2, BED / 2 - (min(ys) + max(ys)) / 2, -min(zs))
    model = (f'<?xml version="1.0" encoding="UTF-8"?><model unit="millimeter" xmlns="{CORE}">'
             '<metadata name="Application">BambuStudio-2.0.0.3</metadata><resources>'
             '<basematerials id="10"><base name="White" displaycolor="#F5F5F2"/>'
             '<base name="Black" displaycolor="#161616"/></basematerials>'
             + mesh_object(1, 'panel', *panel) + mesh_object(2, 'black letters', *letters)
             + '<object id="3" name="panel two colours" type="model"><components><component objectid="1"/>'
             '<component objectid="2"/></components></object></resources><build>'
             f'<item objectid="3" transform="1 0 0 0 1 0 0 0 1 {move[0]:.4f} {move[1]:.4f} {move[2]:.4f}"/>'
             '</build></model>')
    parts = ''.join(f'<part id="{n}" subtype="normal_part"><metadata key="name" value="{name}"/>'
                    f'<metadata key="extruder" value="{n}"/></part>'
                    for n, name in ((1, 'panel white'), (2, 'letters black')))
    settings = ('<?xml version="1.0" encoding="UTF-8"?><config><object id="3">'
                '<metadata key="name" value="panel two colours"/><metadata key="extruder" value="1"/>'
                f'{parts}</object></config>')
    types = ('<?xml version="1.0" encoding="UTF-8"?><Types '
             'xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
             '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
             '<Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>'
             '<Default Extension="config" ContentType="text/xml"/></Types>')
    rels = ('<?xml version="1.0" encoding="UTF-8"?><Relationships '
            'xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship '
            'Target="/3D/3dmodel.model" Id="rel-1" '
            'Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/></Relationships>')
    os.makedirs(os.path.dirname(output) or '.', exist_ok=True)
    with zipfile.ZipFile(output, 'w', zipfile.ZIP_DEFLATED) as z:
        z.writestr('[Content_Types].xml', types)
        z.writestr('_rels/.rels', rels)
        z.writestr('3D/3dmodel.model', model)
        z.writestr('Metadata/model_settings.config', settings)
    with zipfile.ZipFile(output) as z:
        from xml.etree import ElementTree
        for name in z.namelist():
            ElementTree.fromstring(z.read(name))
    print(f'{os.path.basename(output)}: panel {len(panel[1])} triangles, letters {len(letters[1])}')


if __name__ == '__main__':
    if len(sys.argv) == 4:
        build(*sys.argv[1:])
    else:
        build(os.path.join(HERE, 'stl', 'panel.stl'), os.path.join(HERE, 'stl', 'panel_black_letters.stl'),
              os.path.join(HERE, 'panel_two_colours.3mf'))
