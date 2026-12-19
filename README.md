# ESP32 house synoptic

A desk "photo frame" showing a 3D printed floor plan of a house: one red/green LED for each
door, window and motion sensor, driven by an ESP32 that reads the states from Home Assistant.

![Front view](images/synoptic_front.png)

The house in this repository is **invented**: replace it with your own plan and sensor names.

| LED | Meaning |
| :--- | :--- |
| green | closed / no motion |
| red | open / motion |
| yellow (red + green) | state unknown (sensor unavailable or no connection) |

## Status

Design stage. **The hardware has not been built or tested yet:**

- the firmware runs on an ESP32 DevKit, with the author's own sensor names and floor plan; the
  demo files published here were not compiled separately, and **no LED has been driven yet**;
- the board is routed (Fusion autorouter) and passes ERC and DRC, but **no board has been
  manufactured yet**: order it at your own risk;
- the parts have not been printed;
- measure your own ESP32 DevKit (the footprint assumes 25.4 mm between the pin rows) and DC jack,
  and print the seat test piece before the box.

## Hardware

- ESP32 DevKit (38 pins), 6 x 74HCT595, 21 common anode red/green 5 mm LEDs, through hole parts.
- 5 V, 1 A or more, centre positive 5.5 x 2.1 mm plug, into a DC jack with screw terminal
  (power budget in [WIRING.md](hardware/WIRING.md)).
- 94 x 94 mm two layer board: LED wires soldered directly to it, screw terminal for 5 V.
- To order the board, upload [synoptic_gerber.zip](hardware/synoptic_gerber.zip) as it is to a
  PCB manufacturer: 2 layers, 94 x 94 mm, 1.6 mm thick. Minimum track 0.3 mm, minimum
  clearance 0.2 mm.
- Height in the enclosure (checked on the 3D model only): with the DevKit on 8.5 mm female pin
  strips there are 2.7 mm left behind the panel. Flash it before closing the box: there is
  little room for a USB plug afterwards.
- C7 (470 uF) uses a compact footprint with 2.54 mm lead pitch: check that your capacitor fits.

| Board (3D view) | Top |
| :---: | :---: |
| ![Board](images/pcb_3d.png) | ![Board top](images/pcb_top.png) |

The real board as delivered by the manufacturer (bare PCB, before soldering):

<img src="images/pcb_real.jpg" alt="The bare PCB, top side" width="480">

Files in [hardware/](hardware):

| File | Content |
| :--- | :--- |
| [WIRING.md](hardware/WIRING.md) | connections, LED to output map, parts list |
| `synoptic.sch`, `synoptic.brd` | EAGLE format (open both from the same folder) |
| `synoptic_gerber.zip` | Gerber and drill files for manufacturing |

## Firmware

[ESPHome](https://esphome.io) configuration: [firmware/synoptic.yaml](firmware/synoptic.yaml).
Set your entities in the `substitutions` block and the keys of
[secrets.example.yaml](firmware/secrets.example.yaml) in your secrets file.
It also exposes a brightness light, a "Test LED" switch to check the wiring, and Wi-Fi signal and uptime sensors.

### Status page

The ESP32 serves its own page, drawn like the panel: both floors with a green, red or yellow dot for
each sensor, updated live, and the names of what is open below. No internet access is needed.

<img src="images/web_page.png" alt="Status page of the demo house" width="420">

- Copy [synoptic_www.js](firmware/synoptic_www.js) next to `synoptic.yaml`, then install.
- Open `http://<device address>/` and log in as `admin` with `synoptic_ap_password`. The page is
  plain HTTP: use it on your home network only.
- After changing `case/plan.py` or the sensors, run `python make_page.py` in `firmware/` and install again.

## Enclosure

Printed parts, no glue: a box (back and sides in one piece), the floor plan panel resting
inside it, a thin bezel pushed over the box, a prop leg that hooks into the back and a small fork for the power jack. A seat on the left side holds a
female DC jack with screw terminal: print `case/stl/jack_seat_test.stl` first to check the fit (it
includes the fork).

The metal collar of the jack goes into a round hole in the side wall, so the black collar stops it
from coming out; a fork dropped into two grooves keeps it in when the plug is pushed. To fit it:
wire the terminal and tighten the screws, lay the jack slightly back in the seat, push it into the
hole, then insert the fork. Only this kind of jack fits.

| Jack in its seat | Jack model |
| :---: | :---: |
| ![DC jack seat](images/dc_jack_seat.png) | ![DC jack](images/dc_jack_front.png) |

### DC jack 3D model
A model of the common "5.5 x 2.1 female DC power connector with screw terminal", measured on a real
part (small details taken from photos): [STEP](case/models/dc_jack_5.5x2.1.step),
[STL](case/models/dc_jack_5.5x2.1.stl), made by [case/jack_model.py](case/jack_model.py). Parts from
other sellers may differ.
Overall size 184 x 235 x 37 mm; it fits a 250 x 250 mm print bed.

| Part (case/stl) | Colour used | Notes |
| :--- | :--- | :--- |
| `../panel_two_colours.3mf` | white + black | ready for two colour printing: panel on filament 1, letters on filament 2. The same meshes are in `panel.stl` and `panel_black_letters.stl` |
| `box.stl` | black | back on the bed |
| `fork.stl` | black | already flat; holds the DC jack |
| `jack_seat_test.stl` | any | seat test piece with a fork: print it first |
| `bezel.stl` | black | already face down |
| `leg.stl` | black | already flat |

![Perspective view](images/synoptic_perspective.png)

| Side | Back |
| :---: | :---: |
| ![Side view](images/synoptic_side.png) | ![Back view](images/synoptic_back.png) |

## Use your own house

1. Edit the rectangles, labels and LED positions in [case/plan.py](case/plan.py) (millimetres).
2. In Fusion, run [case/build_synoptic.py](case/build_synoptic.py) as a Python script: it builds
   the four parts and reports labels or LEDs that collide.
3. Put your sensor names in the firmware and in `hardware/WIRING.md`.
4. Run `python make_page.py` in `firmware/` to redraw the status page from your plan.

## Credits and licences

The idea of a box closed by a push-on bezel, and of a tapered seat for the connector, comes from the "16x16 LED Matrix Frame" by
fractalnoise (CC BY-NC-SA); the parts here are designed from scratch and contain none of its
geometry.

Hardware: CERN-OHL-P v2 ([LICENSE](LICENSE)). Documentation and images: CC BY 4.0
([LICENSE-docs](LICENSE-docs)). Developed with the help of Claude Code.
