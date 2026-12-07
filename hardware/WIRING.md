# Wiring

ESP32 DevKit (38 pins), 6 x 74HCT595, 21 common anode red/green LEDs.

## Power (5 V)
From a female DC jack (5.5 x 2.1 mm, centre positive) with screw terminal, wired to J22:

| Terminal | Goes to |
| :--- | :--- |
| + | `5V` pin of the DevKit, pin 16 of U1-U6, anode (middle leg) of every LED, + of C7 |
| - | `GND` of the DevKit, pin 8 of U1-U6, - of C7 |

- C7: 470 uF electrolytic, 10 V or more, close to the input. Supply: 5 V, 1 A or more.
- Do not power the terminals and the DevKit USB port at the same time.
- **5 V only**: the same plug is common on 12 V supplies, which would destroy the board. Check
  voltage and polarity with a multimeter before connecting.

### Power budget
Estimated, not measured. LED forward voltage assumed about 2.0 V (red) and 2.1 V (green).

| Load | Typical | Worst case |
| :--- | ---: | ---: |
| 21 LEDs, red about 4 mA and green about 6 mA each, at full brightness | 105 mA | 210 mA (all yellow) |
| ESP32 DevKit with Wi-Fi | 120 mA | 500 mA (transmit peaks) |
| 74HCT595 and pull-up | 5 mA | 10 mA |
| **Total** | **about 0.25 A** | **about 0.72 A** |

A **5 V 1 A** supply is enough; 2 A leaves more margin.

## ESP32 to the first register
Check the labels printed on your board: some clones use a different order.

| ESP32 | 74HCT595 | Note |
| :--- | :--- | :--- |
| GPIO23 | U1 pin 14 (SER) | data |
| GPIO18 | pin 11 (SRCLK) of U1-U6 | clock |
| GPIO19 | pin 12 (RCLK) of U1-U6 | latch |
| GPIO21 | pin 13 (OE) of U1-U6 | brightness; R43 10 kohm from this wire to `3V3` |

## Each 74HCT595
| Pin | Goes to |
| :--- | :--- |
| 16 (VCC) | +5 V, with 100 nF (C1-C6) to GND close to the pin |
| 8 (GND) | GND |
| 10 (SRCLR) | +5 V |
| 9 (QH') | pin 14 of the next register; not connected on U6 |
| 15, 1-7 (QA-QH) | resistor, then LED cathode |

## LEDs
No connectors: the three wires of each LED are soldered straight into holes L1-L21 (J1-J21): **1 = red** (medium leg), **2 = +5 V** (long middle leg),
**3 = green** (short leg). Check your LEDs with a multimeter: leg order may differ.
Odd resistors (red) 680 ohm, even resistors (green) 470 ohm. Output low = LED on.

| LED | Sensor | Floor | 595 | Red: output (pin) | R | Green: output (pin) | R | ESPHome red/green | Entity |
| :-- | :--- | :--- | :-- | :-- | :-- | :-- | :-- | :-- | :--- |
| L1 | Gate | ground | U1 | QA (15) | R1 | QB (1) | R2 | 0 / 1 | `gate` |
| L2 | Front camera motion | ground | U1 | QC (2) | R3 | QD (3) | R4 | 2 / 3 | `motion_front_camera` |
| L3 | Door 1 | ground | U1 | QE (4) | R5 | QF (5) | R6 | 4 / 5 | `door_1` |
| L4 | Door 2 | ground | U1 | QG (6) | R7 | QH (7) | R8 | 6 / 7 | `door_2` |
| L5 | Motion 1 | ground | U2 | QA (15) | R9 | QB (1) | R10 | 8 / 9 | `motion_1` |
| L6 | Motion 2 | ground | U2 | QC (2) | R11 | QD (3) | R12 | 10 / 11 | `motion_2` |
| L7 | Door 3 | ground | U2 | QE (4) | R13 | QF (5) | R14 | 12 / 13 | `door_3` |
| L8 | Motion 3 | ground | U2 | QG (6) | R15 | QH (7) | R16 | 14 / 15 | `motion_3` |
| L9 | Door 4 | ground | U3 | QA (15) | R17 | QB (1) | R18 | 16 / 17 | `door_4` |
| L10 | Window 1 | ground | U3 | QC (2) | R19 | QD (3) | R20 | 18 / 19 | `window_1` |
| L11 | Garage door | ground | U3 | QE (4) | R21 | QF (5) | R22 | 20 / 21 | `garage_door` |
| L12 | Back camera motion | ground | U3 | QG (6) | R23 | QH (7) | R24 | 22 / 23 | `motion_back_camera` |
| L13 | Motion 4 | ground | U4 | QA (15) | R25 | QB (1) | R26 | 24 / 25 | `motion_4` |
| L14 | Door 5 | first | U4 | QC (2) | R27 | QD (3) | R28 | 26 / 27 | `door_5` |
| L15 | Door 6 | first | U4 | QE (4) | R29 | QF (5) | R30 | 28 / 29 | `door_6` |
| L16 | Motion 5 | first | U4 | QG (6) | R31 | QH (7) | R32 | 30 / 31 | `motion_5` |
| L17 | Door 7 | first | U5 | QA (15) | R33 | QB (1) | R34 | 32 / 33 | `door_7` |
| L18 | Window 2 | first | U5 | QC (2) | R35 | QD (3) | R36 | 34 / 35 | `window_2` |
| L19 | Window 3 | first | U5 | QE (4) | R37 | QF (5) | R38 | 36 / 37 | `window_3` |
| L20 | Door 8 | first | U5 | QG (6) | R39 | QH (7) | R40 | 38 / 39 | `door_8` |
| L21 | Motion 6 | first | U6 | QA (15) | R41 | QB (1) | R42 | 40 / 41 | `motion_6` |

## Parts
| Qty | Part |
| --: | :--- |
| 1 | ESP32 DevKit, 38 pins |
| 6 | 74HCT595, DIP16, with sockets |
| 21 | 5 mm red/green LED, common anode |
| 21 | 680 ohm resistor |
| 21 | 470 ohm resistor |
| 1 | 10 kohm resistor |
| 6 | 100 nF ceramic capacitor |
| 1 | 470 uF 10 V electrolytic capacitor |
| 2 | 19 pole female header for the DevKit |
| 1 | female DC jack 5.5 x 2.1 mm with screw terminal |
| 1 | 5 V 1 A (or more) power supply, 5.5 x 2.1 mm plug, centre positive |
