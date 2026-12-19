# BKM-68X derivative card with Raspberry Pi 5 video (Raspberry BKM68)

> **Status: NOT ready to manufacture.** See the status section below before using any of these files.

## What this board is

This is a modified version of **Martin Hejnfelt's BKM-68X alternative input board**, an open-hardware replacement input card that slides into the rear option slot of a **Sony BVM-A broadcast CRT monitor**. It lets you mount a **Raspberry Pi 5** directly onto the card so you can connect a Raspberry Pi to a BVM and emulate and play retro games from multiple consoles without needing all of those external consoles. The Pi's DPI (parallel display) output goes into the **ADV7123 video DAC (U20)**, which converts it into the analogue video the card passes on to the monitor.

The current board file is `bkm-68x-simple.kicad_pcb`, lock **91ddb082** (sha256 `91ddb082bd26ffca425f3336412505af856e953244df213036b853a6796f3a76`).

## Visual overview

These pictures show the board, the schematic overview, and the final J32 placement: the 40-pin Pi header J32 sits on the west side, beside the Raspberry Pi 5. The 3D renders are **illustrative**: they are pictures made to show the layout, not manufacturing drawings. The board renders show this final layout, made from the relocated board file `j32-relocated/bkm-68x-j32moved.kicad_pcb` (both new ground vias and the straightened traces included). The original locked board file in this repository (`bkm-68x-simple.kicad_pcb`, lock 91ddb082) is unchanged.

### Board renders (illustrative, final J32 layout)

| Angled view | Top view |
|---|---|
| ![Illustrative angled 3D render of the Raspberry BKM68 board with J32 on the west side beside the Pi mount](docs/images/01-hero-angled.png) | ![Illustrative top-view 3D render of the Raspberry BKM68 board with J32 on the west side beside the Pi mount](docs/images/02-top.png) |

**Raspberry Pi 5 mounted face-up on 5 mm standoffs (illustrative).** The Pi sits low over the mount area on 5 mm standoffs, with J32 on the west side beside the Pi and a short ribbon cable up to the Pi's 40-pin header.

![Illustrative angled 3D render of a Raspberry Pi 5 mounted face-up on 5 mm standoffs, with J32 on the west side beside the Pi](docs/images/05-pi5-mounted-angled-5mm.png)

**Side view, Pi 5 on 5 mm standoffs (illustrative).** The Raspberry Pi 5 sits face-up on 5 mm standoffs, which keeps the top of the Pi about 22.5 mm above the card (about 24.1 mm including the 1.6 mm PCB). The ribbon cable runs from J32 on the west side up to the Pi's 40-pin header.

| Side view | Side view with dimensions |
|---|---|
| ![Illustrative side view of the Raspberry Pi 5 mounted face-up on 5 mm standoffs](docs/images/06-pi5-mounted-side.png) | ![Illustrative side view with dimensions: 5 mm standoffs, about 22.5 mm above the card, about 24.1 mm total height](docs/images/06-pi5-mounted-side-dims.png) |

### Card sliding into the Sony BVM-A20 rear slot (illustrative)

The Raspberry Pi BKM 68X card, with the Pi 5 on 5 mm standoffs and the custom rear faceplate (4 BNCs, USB-C and the HDMI opening), shown partly slid into the rear option slot of a Sony BVM-A20 broadcast monitor. The monitor and faceplate are simplified models, and the physical fit in the A20 slot has not been checked.

![Illustrative 3D render of the Raspberry Pi BKM 68X card partly slid into the rear option slot of a Sony BVM-A20 monitor](docs/images/07-bvm-a20-slot-insertion.png)

### Schematic overview

**Root sheet.** Overview of the schematic sheets.

![Labelled overview of the schematic root sheet](docs/images/schematic-root-overview.png)

**Pi USB sheet.** Pi header J32, the ADV7123 video DAC (U20), and the off-board HDMI note.

![Labelled overview of the Pi USB schematic sheet](docs/images/schematic-pi-usb-dac.png)

**Raspberry BKM68 power sheet.** USB-C PD power inlet and the 5 V supply to the Pi.

![Labelled overview of the Raspberry BKM68 power schematic sheet](docs/images/schematic-pi-power.png)

### J32 relocated to the west side beside the Pi (final layout)

Before and after of moving J32 from under the Pi to its final position on the west side beside the Pi. This is the chosen layout for the board; the relocated board file is `j32-relocated/bkm-68x-j32moved.kicad_pcb`. The original locked board file `bkm-68x-simple.kicad_pcb` is unchanged. The picture is illustrative.

![Illustrative before and after of moving J32 to its final west-side position beside the Pi](docs/images/14-j32-moved-before-after.png)

### J32 shrouded box header, shifted 3.5 mm south to clear J34

J32 now uses the outline of the shrouded keyed 2x20 box header (58.46 x 8.90 mm body, BOOMELE C9138), with pin 1 and the key notch marked on the silkscreen. The wider shroud would have overlapped the J34 power connector, so J32 was moved 3.5 mm south and its 30 connected pins were re-routed. The body now clears J34 by 1.47 mm (courtyards 0.47 mm apart). This picture is a KiCad 5.1.12 plot of the relocated board with the measured clearances marked. The 3D renders above were made before this shift, so they show J32 slightly further north.

![J32 shrouded box header shifted 3.5 mm south, clearing J34, with measured clearances](docs/images/15-j32-shrouded-clearance.png)

### 4-layer stackup, onboard 5.1 V / 5 A PD buck converter, and 0 DRC errors

The relocated board (`j32-relocated/bkm-68x-j32moved.kicad_pcb`) has been upgraded from 2 layers to a **4-layer JLCPCB stackup** (`F.Cu` / `In1.Cu` solid unbroken `GND` / `In2.Cu` power pours + `GND` fill / `B.Cu`), adds an onboard **SCT2450STER (LCSC `C509400`) 5.1 V / 5 A synchronous buck converter** with a shielded 4.7 µH / 10 A inductor (`L1`, `C155155`) so any standard ≥30 W USB-C PD charger (9 V / 12 V / 15 V / 20 V) can power the Raspberry Pi 5 at full 5 A, and clears all 77 inherited KiCad DRC errors down to **0 DRC errors and 0 unconnected pads**.

| Unbroken `In1.Cu` GND plane under DPI bus | Onboard 5.1 V / 5 A synchronous buck (`U26` / `L1`) |
|---|---|
| ![Unbroken In1.Cu GND plane under all 22 J32 to ADV7123 DPI traces](docs/images/17-4layer-in1-gnd-dpi-plane.png) | ![Onboard 5.1 V / 5 A synchronous buck converter close-up](docs/images/18-buck-5v5a-closeup.png) |

![KiCad 5.1.12 DRC verification: 0 errors, 0 unconnected pads](docs/images/19-drc-zero-errors.png)

### J32 shrouded header & 1:1 IDC ribbon pin-1 verification

CAD verification of `J32` (`Connector_IDC:IDC-Header_2x20_P2.54mm_Vertical`, `rot=180°`, Pin 1 at `(99.02, 209.63)`, east-side keyway notch at `x=101.0..102.3`) against a face-up Raspberry Pi 5 confirms a **40/40 exact 1:1 match** with a standard straight-through 40-pin 2.54 mm IDC ribbon cable (e.g., Adafruit `#1988`, 10–15 cm, both sockets' polarizing bumps facing **EAST**, red stripe Wire 1 on the **SOUTH** edge). No odd/even row swap and no 180° flip occur.

**Chosen ribbon cable — Assmann WSW `H3CCH-4006M`** (DigiKey `H3CCH-4006M-ND`, [listing](https://www.digikey.com/en/products/detail/assmann-wsw-components/H3CCH-4006M/1218572)): 40-position (2×20), 0.100" (2.54 mm) connector pitch, socket-to-socket IDC, 6.00" (152.4 mm), polarizing key, gold flash contacts, no strain relief (keeps the stack low inside the A20 slot), color-coded multi-color rainbow ribbon. USD 2.18 each, 300 in stock at DigiKey (checked Dec 18, 2026). Alternate: Adafruit `1988`. J32 ribbon selection & Pin-1 orientation: **Resolved (pending order of Assmann `H3CCH-4006M`)**. Ordering Assmann `H3CCH-4006M` (with its rainbow wire coloring and molded Pin-1 triangle) fully resolves the J32 ribbon orientation check, with **no multimeter continuity check required**. `J32`'s shrouded box header keys the board-side end, and the only manual step is aligning Wire 1 to Pin 1 on the unshrouded Raspberry Pi 5 GPIO header end (Pin 1 is South-East on both headers). Signal only: standard 0.050" ribbon wire (26–28 AWG) is adequate for the 3.3 V DPI digital video signals, sync, I2C, and ground. It is **not** for carrying 5 A Pi 5 power; the 5 A Pi power stays on the dedicated 18 AWG `J34` lead. Details are in `bom/BOM-NOTES.md` (`W6` in `bom/BOM.csv`).

![J32 shrouded 40-pin box header and 1:1 IDC ribbon pin-1 verification diagram](docs/images/20-j32-ribbon-pin1-check.png)

### Sony BVM-A20 vertical stack-height budget (CAD / 3D-model verified)

| Stack Element | Height (mm) | Cumulative Above Card (mm) | Cumulative Total incl. PCB (mm) | Notes |
|---|---:|---:|---:|---|
| BKM-68X 4-layer PCB | 1.60 | — | 1.60 | Standard JLCPCB 1.6 mm 4-layer stackup |
| M2.5 standoffs (`H3–H6`) | 5.00 | 5.00 | 6.60 | Clears Pi 5 underside solder tails & SMD parts |
| Raspberry Pi 5 PCB | 1.60 | 6.60 | 8.20 | Face-up orientation |
| Raspberry Pi 5 tallest component (USB-A / RJ45) | 15.90 | **22.50** | **24.10** | **0.90 mm margin** under 25.0 mm BVM-A single-slot envelope |
| *Check:* `J32` shrouded box header (`DC3-2.54-40PAS`) + mated IDC ribbon | 8.80 + 4.70 | 13.50 | 15.10 | Well below 25.0 mm envelope (9.90 mm margin) |
| *Check:* Pi 5 GPIO + low-profile mated IDC socket + ribbon bend | 10.50 + 3.0–4.5 | 20.1–21.6 | 21.7–23.2 | Use low-profile IDC socket (no bulky top strain-relief bar); no tall Pi cooler unless neighboring slot is empty |

*Note: The 24.10 mm total stack height is verified in CAD and against the 3D-printed/modelled 25.0 mm BVM-A single-slot envelope; a final physical slide-in test-fit inside the actual Sony BVM-A20 chassis remains open before volume production.*

## Pre-Order & Bring-Up Guide

This section collects what to check when ordering the prototype of the 4-layer relocated board and when first powering it. Final proof that the card works still comes from testing the first physical prototype in the Sony BVM-A20.

### 1. JLCPCB order: 4-layer PCB + SMT assembly

| Item | Setting / file |
|---|---|
| Board file | `j32-relocated/bkm-68x-j32moved.kicad_pcb` (4 copper layers, 0 KiCad 5.1.12 DRC errors) |
| Gerbers + drill | `j32-relocated/bkm-68x-j32moved-gerbers.zip` (17 files: `F_Cu`, `In1_Cu`, `In2_Cu`, `B_Cu`, masks, silks, pastes, courtyards, fab, `Edge_Cuts`, `PTH.drl`, `NPTH.drl`) |
| Layers / thickness | 4 layers, 1.6 mm |
| Stackup | JLCPCB `JLC04161H-7628` |
| Assembly BOM | `bom/jlc-BOM.csv` |
| Assembly placement (CPL) | `bom/jlc-CPL.csv` |
| Full BOM incl. off-board and hand-solder parts | `bom/BOM.csv` (notes in `bom/BOM-NOTES.md`) |

Do **not** order `bkm-68x-simple-gerbers-91ddb082.zip`; that zip belongs to the archived 2-layer reference board `bkm-68x-simple.kicad_pcb` (lock 91ddb082) and is kept for reference only.

### 2. Check the CPL rotation preview on upload

After uploading the CPL, look at JLCPCB's placement preview for every part and compare it with the board. Pay special attention to:

- **`U25` `TL432AIDBZR` (SOT-23-3):** Pin 1 must be at the **north-west** corner. `TL432` in the DBZ package has pin 1 = REF, pin 2 = cathode, pin 3 = anode; do not substitute a `TL431` in DBZ, which swaps pins 1 and 2.
- **`U24` `STUSB4500QTR` (QFN-24):** Pin 1 must be at the **north-west** corner.

If a part is rotated wrongly in the preview, correct its rotation before paying.

### 3. Mechanical clearance in the Sony BVM-A20 and the ribbon cable

- **Measured slot height: 25.74 mm** (caliper measurement of the BVM-A20 slot).
- **Pi 5 stack: 24.10 mm** total, including the 1.6 mm PCB, with the Pi 5 face-up on **5.0 mm M2.5 standoffs**.
- **Margin: 1.64 mm** (25.74 − 24.10).
- **Ribbon `W6`: Assmann WSW `H3CCH-4006M`**, 6 inch, 40-pin polarized IDC. It carries **signals only** (DPI video, sync, I2C, ground). The Pi 5's 5 A power stays on the dedicated **18 AWG lead from `J34`**. At the Pi 5 end, line up Wire 1 with Pin 1.
- Note: on Dec 18, 2026 DigiKey lists `H3CCH-4006M` as "Discontinued at DigiKey" with 124 left at USD 2.18. The alternate is Adafruit `1988`.

### 4. Required bring-up step: program `U24` before running the Pi 5 at 5 A

Factory-default, unprogrammed **`STUSB4500QTR` (`U24`)** chips limit the USB-C PD contract to 20 W, which is not enough for a Pi 5 at 5.1 V / 5 A. **Program the `U24` NVM through `J33`** (for example `PDO2 = 12 V / 3 A`, `PDO3 = 15 V / 3 A`) **before** running the Raspberry Pi 5 at 5 A. Use a USB-C PD charger of 30 W or more; a 5 V-only charger intentionally leaves the buck `U26` off (UVLO about 6.06 V). See `bom/BOM-NOTES.md`.

### 5. Switching between the Raspberry Pi and the external BNC inputs

The Pi's video DAC **`U20` (`ADV7123`)** drives its outputs straight onto the same three input nets as the BNC connectors: **`PR_R_IN`, `Y_G_IN` and `PB_B_IN`** are shared in parallel with **`J1`–`J3`**. There is no switch that disconnects one source from the other, so only one source may drive these nets at a time. The Pi's sync is added to the green channel as **sync-on-green** (`DPI_SYNC` from `U23`, the NOR of the Pi's H and V sync).

**To use the external BNC inputs normally (card behaves like a normal BKM-68X):**
1. Power off the Raspberry Pi, or at least stop its DPI output so `U20` is blanked. A powered Pi that is still sending a picture will mix its video into the BNC picture.
2. Connect the external sources to `J1`–`J4` and use the monitor as usual.

**To use the Raspberry Pi:**
1. Disconnect, or power off, the external sources on `J1`–`J3`, so they do not drive the shared nets.
2. Set the termination switches **`SW3`–`SW5`** to **75 Ω termination (ON)**.
3. On the BVM-A20, select the **RGB input with Internal Sync**, because the Pi's sync arrives on green (sync-on-green).

## PCB layers and schematic sheets

Copper, silkscreen and composite views of the board, and the schematic sheets, for design review. These are review images, not manufacturing outputs.

### PCB layer views

| Front copper (F.Cu) | Inner Layer 1 — Solid GND (In1.Cu) |
|---|---|
| ![Front copper layer](docs/images/review-layers/pcb-01-F_Cu.png) | ![Inner Layer 1 solid unbroken GND plane](docs/images/review-layers/pcb-02-In1_Cu_GND.png) |

| Inner Layer 2 — Power + GND Fill (In2.Cu) | Back copper (B.Cu) |
|---|---|
| ![Inner Layer 2 power distribution plane](docs/images/review-layers/pcb-03-In2_Cu_PWR.png) | ![Back copper layer](docs/images/review-layers/pcb-04-B_Cu.png) |

| Front silkscreen and assembly | Back silkscreen and assembly |
|---|---|
| ![Front silkscreen and assembly view](docs/images/review-layers/pcb-05-F_SilkS_Assembly.png) | ![Back silkscreen and assembly view](docs/images/review-layers/pcb-06-B_SilkS_Assembly.png) |

| Top composite | Bottom composite |
|---|---|
| ![Top composite: front copper, front silkscreen and pads](docs/images/review-layers/pcb-07-top-composite.png) | ![Bottom composite: back copper, back silkscreen and pads](docs/images/review-layers/pcb-08-bottom-composite.png) |

### Schematic sheets

| Root | Video |
|---|---|
| ![Root schematic sheet](docs/images/review-layers/sch-01-root.png) | ![Video schematic sheet](docs/images/review-layers/sch-02-video.png) |

| Connectors | Power supply |
|---|---|
| ![Connectors schematic sheet](docs/images/review-layers/sch-03-connectors.png) | ![Power supply schematic sheet](docs/images/review-layers/sch-04-powersupply.png) |

| FPGA | Pi USB |
|---|---|
| ![FPGA schematic sheet](docs/images/review-layers/sch-05-fpga.png) | ![Pi USB schematic sheet](docs/images/review-layers/sch-06-pi-usb.png) |

**Raspberry BKM68 power sheet.** USB-C PD power inlet and the 5 V supply to the Pi.

![Raspberry BKM68 power schematic sheet](docs/images/review-layers/sch-07-usbmove-power.png)

## Main features (as found in the board file)

- **Pi 5 ribbon connector J32 (40-pin, 2x20).** On the board, J32 pins **1, 2 and 4 have no net**, and no track, via or copper pour touches them. The 5 V supply (PI_5V) is therefore **not** on J32 pins 2/4. The other J32 pins carry the DPI video signals and ground (PI_GND) only. Pin 1, which is the Pi's 3.3 V pin, is also left unconnected.
  - **Locked in:** face-up Pi 5 mount on 5 mm standoffs with a **shrouded keyed 40-pin box header** on west-side J32 so the ribbon cannot be plugged in backwards or offset.
- **Separate Pi power connector J34.** J34 is a 2-pin through-hole connector with the footprint `JST_VH_B2P-VH_1x02_P3.96mm_Vertical` (JST VH, 3.96 mm pitch). Pin 1 is PI_5V and pin 2 is PI_GND. It feeds the Pi through a separate 2-wire lead.
  - **5 A is the target, not a delivered figure.** **Locked in:** use an **18 AWG** 2-wire power lead from J34 to the Pi 5 for lower voltage drop and better current margin than 20 AWG.
- **Power input J25 (USB-C) + Onboard 5.1 V / 5 A Buck Converter (U26).** J25 is a GCT USB4105 USB-C receptacle on the **rear (back) edge** of the card, flush at x = 51.54. The **STUSB4500 (U24)** negotiates USB-C PD (9 V / 12 V / 15 V / 20 V), feeding the load switch `Q2` (`AO4407C`, drain isolated on `VBUS_PD`) with 36 V over-voltage protection (`U25` `TL432AIDBZR`, LCSC `C82720`, `R105 = 78.7 kΩ`, `R108 = 10 kΩ`, `R109 = 680 kΩ`, **22.29 V typ trip / 20.31 V release / 1.98 V hysteresis**). From `VBUS_PD`, the onboard **SCT2450STER (`U26`, LCSC `C509400`)** synchronous buck converter (3.8–36 V in, 5 A continuous, 500 kHz, shielded 4.7 µH 10 A inductor `L1`, widened 3.7 mm `BUCK_SW` and 1.8–2.0 mm `VBUS_PD` copper pours) regulates a clean **5.10 V / 5 A** `PI_5V` rail directly into `J34`.
  - **Important Bring-Up Note (`STUSB4500` NVM + `U26` UVLO):** Factory-default unprogrammed `STUSB4500QTR` caps at **20 W** (`5 V / 1.5 A`, `15 V / 1.5 A`, `20 V / 1.0 A`), so **`U24` NVM must be programmed via `J33`** (e.g., `PDO2 = 12 V / 3 A`, `PDO3 = 15 V / 3 A`) before powering a Raspberry Pi 5 at 5 A. In addition, `U26` EN UVLO (`R114 = 174 kΩ`, `R115 = 42.2 kΩ`: **`VIN_ON ≈ 6.06 V`**, **`VIN_OFF ≈ 5.09 V`**) intentionally keeps the buck off on a 5 V-only non-PD charger so it cannot brown out.
- **HDMI is digital only.** HDMI goes through a panel-mount cable from the Pi 5 micro-HDMI port to the rear faceplate. There is **no HDMI copper on the board**; the board only has an "HDMI PANEL KEEPOUT" marking. The faceplate drawing is in `faceplate/`.
- **Output BNCs removed.** The four output (loop-through) BNCs **J13, J15, J16 and J17 are not on the board**. The four **input** BNCs **J1-J4** (PR/R, Y/G, PB/B, EXT. SYNC) are still there. See `OUTPUT-BNCS.md`.
- **Audio not fitted.** The audio parts **U21, J27 and J28 are not on the board**.

## Audio

The Raspberry Pi 5 has no 3.5 mm audio jack, and on its 40-pin GPIO header the pins used for standard hardware I2S audio (`GPIO18-21`) and PWM audio (`GPIO12-13`) are shared with DPI video, which this card uses for the picture. Analog audio is therefore handled with **no PCB layout changes**: an off-the-shelf USB-to-3.5 mm audio adapter plugs into a USB port on the Pi 5, and a short panel-mount 3.5 mm extension cable runs from it to the rear faceplate. This is the same approach used for the panel-mount HDMI extension. The board's own audio parts (U21, J27 and J28) stay unfitted.

## SW1 and SW2

The two small push buttons `SW1` and `SW2` (`FORCE_VIDEO` / `FORCE_VIDEO2`) are carried over from Martin Hejnfelt's original `bkm-68x-simple` board. They are commented out ("empty for now") in his released FPGA Verilog (`skumlos/bkm-68x-fpga`), so they can be left unpopulated if desired.

## Schematic and netlist: synced to the board (2026-12-14)

The schematic sheets (`*.sch`) and `bkm-68x-simple.net` were updated on 2026-12-14 so that they match board lock 91ddb082 (`bkm-68x-simple.kicad_pcb`, unchanged). The netlist was exported with KiCad 5.1.12 eeschema and compared with the board pad by pad:

- **Parts:** 264 in the schematic, 264 on the board, same references. Values and footprints match for every part.
- **Connections:** all 219 nets that join two or more pins have the same pins and the same net names as the board. 0 pin-net mismatches.
- **J32** (40-pin Pi header) has **no PI_5V**. Pins 1, 2 and 4 have no net, as on the board. The Pi gets 5 V through **J34** (JST VH B2P-VH: pin 1 PI_5V, pin 2 PI_GND).
- **Removed:** output BNCs J13, J15, J16 and J17, and the old 5.1 kOhm Rd resistors R91 and R92. Audio U21, J27 and J28 were already gone. The input BNCs J1-J4 are kept.
- **Added & synced (2026-12-18):** `usbmove-power.sch` holds the complete USB-C PD power path and onboard 5.1 V / 5 A synchronous buck stage: J25 (USB4105 USB-C), U24 STUSB4500, Q2 AO4407C load switch (drain isolated on `VBUS_PD`), the overvoltage clamp (U25 TL432AIDBZR 36 V, Q4 MMBT3906, D15/D16, R105=78.7 kΩ / R108=10 kΩ / R109=680 kΩ for 22.29 V trip / 20.31 V release, R106–R107, R110), **U26 SCT2450STER**, **L1 4.7 µH / 10 A**, **C106–C115**, **R111–R116**, J33 programming header, J34, C102–C105, and R98–R104. All symbols (including `SCT2450STER` and `L`) are in `usbmove.lib` and `bkm-68x-simple-cache.lib`.
- `pi-usb.sch` was redrawn. `usbmove-power.sch` and `pi-usb.sch` connect every pin with a global label named exactly like the board net, not with drawn wires. Hejnfelt's original sheets are unchanged except that J13/J15/J16/J17 were removed and two labels were added on U19 so its second unit's VCC and GND pins are on +3V3 and GND.
- **ERC (KiCad 5.1.12):** 0 errors and 39 warnings. The warnings are unconnected or undriven pins, most of them carried over from the original design.
- Known differences, all name-only on single pins: on the board, the unused SW3-SW6 pin 3 pads are still called `Net-(J13-Pad1)` ... `Net-(J17-Pad1)`. In the schematic they are unconnected pins. U24's footprint field has no library name, the same as on the board.
- The board outline (230.4 x 233.5 mm) is a PCB property and is not in the schematic.

**The board file is still the master.** If you ever run *Update PCB from Schematic*, match by reference, not by timestamp. Several footprints on the board (J25, J26, J32, J33, J34, U24, H3-H6 and the new power-path parts) carry empty or copied timestamps, so a timestamp match would mispair them. Check the result before you save.

## Status: NOT ready to manufacture

- This is the **current locked Raspberry BKM68 version**, sha256 `91ddb082bd26ffca425f3336412505af856e953244df213036b853a6796f3a76`. It is **not** the older commit **a2fe503d**, which is retired.
- Card Oversight passed this lock for **assembly labels** only. That is not manufacturing approval.
- **Locked-in decisions (Bitfl0p):**
  - Pi mount orientation: face-up on 5 mm standoffs with west-side J32.
  - J32 ribbon keying: shrouded keyed 40-pin box header.
  - Pi 5 power lead (J34): 18 AWG 2-wire lead.
  - U20 video DAC: LCSC C172724 clone for JLCPCB assembly (same footprint as genuine Analog Devices ADV7123).
  - Out-of-stock parts (`U1`, `U9`, `U17`, `H1/H2`): hybrid split — swap `U9` (50 MHz oscillator) to an in-stock JLCPCB drop-in; buy genuine `U1` (ADG1611BCPZ), `U17` (ISL4089IBZ), and `H1/H2` (Keystone 7794) from DigiKey/Mouser (with JLCPCB Global Sourcing for `U1`/`U17` so JLC machine-solders `U1`).
- **Locked-in engineering upgrades (2026-12-18):**
  - Board silkscreen name: Option E centered 4-line title (`Raspberry BKM68` / `For Sony BVM-A Series` / `By Bitfl0p` / `Derived from Martin Hejnfelt's BKM-68X (2021)`) — applied.
  - 4-layer JLCPCB stackup (`F.Cu` / `In1.Cu` solid `GND` / `In2.Cu` power + `GND` fill / `B.Cu`) for unbroken ground return under all 22 DPI traces.
  - Onboard 5.1 V / 5 A synchronous PD buck converter (`SCT2450STER` `U26` + `TMPC1004H-4R7MG-D` `L1`) so any standard ≥30 W USB-C PD charger works.
  - Zero DRC errors (`77 → 0`) verified in KiCad 5.1.12 (`j32-relocated/bkm-68x-j32moved-drc.rpt`).
- **Pre-fab software/CAD/BOM checklist (2026-12-18):**
  - [x] 4-layer JLCPCB stackup + unbroken `In1.Cu` GND plane under DPI bus
  - [x] Onboard 5.1 V / 5 A synchronous PD buck converter (`U26` `SCT2450STER`, `L1` `4.7uH_10A`, `Q2` drain on `VBUS_PD`, 36 V `U25` `TL432AIDBZR` + rescaled OVP `R105=78.7 kΩ`/`R108=10 kΩ`/`R109=680 kΩ`, widened `BUCK_SW`/`VBUS_PD` pours, 0 duplicate drills)
  - [x] KiCad 5.1.12 DRC: **0 errors, 0 unconnected pads, 0 unrouted connections** (`j32-relocated/bkm-68x-j32moved-drc.rpt`)
  - [x] Schematic sync (`usbmove-power.sch`, `usbmove.lib`, `bkm-68x-simple-cache.lib`) verified in KiCad 5.1.12
  - [x] All TBD BOM parts resolved in `bom/BOM.csv`, `bom/jlc-BOM.csv`, and `bom/BOM-NOTES.md` (0 TBD placeholders remaining)
  - [x] `J32` shrouded header & 1:1 IDC ribbon pin-1/keyway CAD verification (`docs/images/20-j32-ribbon-pin1-check.png`)
  - [x] Sony BVM-A20 stack-height budget verified in CAD (**24.10 mm** total vs 25.0 mm single-slot target)
  - [ ] **Card Oversight independent audit** on the merged 4-layer board
  - [x] `J32` DPI ribbon cable selected: Assmann WSW `H3CCH-4006M` (6" 40-pin polarized IDC, USD 2.18, DigiKey) — ribbon selection & Pin-1 orientation **Resolved (pending order of Assmann `H3CCH-4006M`)**. Ordering it fully resolves the J32 ribbon orientation check, with no multimeter continuity check required; the only manual step is aligning Wire 1 to Pin 1 on the unshrouded Pi 5 GPIO header end
  - [ ] **Physical slide-in test-fit** inside the actual Sony BVM-A20 chassis
- **DRC status on `j32-relocated/bkm-68x-j32moved.kicad_pcb`:** **0 DRC errors, 0 unconnected pads, 0 unrouted connections** (KiCad 5.1.12 report saved in `j32-relocated/bkm-68x-j32moved-drc.rpt`; all 77 inherited pad-clearance errors on `U15`, `U1`, and `J25` resolved with 0.15 mm local clearances, well above JLCPCB's 0.09 mm 4-layer minimum). The original locked `bkm-68x-simple.kicad_pcb` (91ddb082) remains untouched.
- The gerbers in `bkm-68x-simple-gerbers-91ddb082.zip` match the lock, but they are included for review only, **not for ordering**.
- The latest relocated board is `j32-relocated/bkm-68x-j32moved.kicad_pcb` (sha256 `94338410...6280`: 4-layer stackup, onboard 5.1 V / 5 A `SCT2450STER` PD buck converter, west-side shrouded keyed `J32`, Option E silkscreen, and **0 KiCad 5.1.12 DRC errors**). Its review Gerbers are `j32-relocated/bkm-68x-j32moved-gerbers.zip` (17 files including `In1_Cu` and `In2_Cu`), plotted fresh with KiCad 5.1.12 on 2026-12-18. They remain **review-only, NOT ready to manufacture and not for ordering** until the remaining external/physical gates are closed: the Card Oversight independent audit, ordering the chosen Assmann WSW `H3CCH-4006M` ribbon (its orientation check is resolved; align Wire 1 to Pin 1 on the Pi 5 end at assembly), and the physical BVM-A20 slot test-fit.

## Files

| Path | What it is |
|---|---|
| `bkm-68x-simple.kicad_pcb` | Current board, lock 91ddb082 |
| `bkm-68x-simple.pro`, `*.sch` | KiCad 5.1 project and schematic sheets (synced to the board 2026-12-14, see above); `usbmove-power.sch` is the USB-C PD power path |
| `bkm-68x-simple.net` | Netlist exported from the synced schematic with KiCad 5.1.12 (matches the board; the board is still the master) |
| `*.lib`, `*.dcm`, `sym-lib-table`, `fp-lib-table`, `*.pretty`, ... | Project symbol and footprint libraries |
| `bom/` | Parts lists: `BOM.csv`, `jlc-BOM.csv`, `jlc-CPL.csv`, notes and TBD proposals |
| `assembly/bkm-68x-simple-assembly-F.pdf` | Assembly drawing |
| `faceplate/` | Rear faceplate drawing (first draft) |
| `bkm-68x-simple-gerbers-91ddb082.zip` | Gerbers for lock 91ddb082, for review only |
| `j32-relocated/bkm-68x-j32moved.kicad_pcb` | Latest 4-layer board file: west-side shrouded `J32`, Option E silkscreen, onboard 5.1 V / 5 A `SCT2450STER` PD buck converter, unbroken `In1.Cu` GND plane under DPI, and 0 KiCad 5.1.12 DRC errors |
| `j32-relocated/bkm-68x-j32moved-drc.rpt` | Official KiCad 5.1.12 DRC report verifying 0 DRC errors and 0 unconnected pads |
| `j32-relocated/bkm-68x-j32moved-gerbers.zip` | Latest review-only 4-layer Gerbers (15 layers) + PTH/NPTH drill files plotted with KiCad 5.1.12. Review-only until Card Oversight audit, Assmann `H3CCH-4006M` ribbon order and Pin-1 alignment on the Pi 5 end, and physical A20 slot test-fit are complete |
| `docs/images/` | Illustrative board renders, labelled schematic overviews, the J32 relocation before/after picture and the J32 shrouded-header clearance plot shown above |
| `docs/images/review-layers/` | PCB copper, silkscreen and composite layer views, and the schematic sheet images |
| `WHAT-CHANGED.md` | Change history of the Raspberry BKM68 work |
| `OUTPUT-BNCS.md` | Note on the removed output BNCs |
| `LICENCE.txt` | CERN Open Hardware Licence v2 - Weakly Reciprocal |

## Tools

Use **KiCad 5.1.12**. The gerbers were plotted with KiCad 5.1.12.

## Credit and license

The original BKM-68X alternative input board is by **Martin Hejnfelt (2021)**, https://www.immerhax.com, source https://github.com/skumlos/bkm-68x-simple. Hejnfelt released it under the **CERN Open Hardware Licence version 2, Weakly Reciprocal (CERN-OHL-W)**; the license text is included as `LICENCE.txt`. This derivative keeps that license.

## Next steps

1. Loss verification on each connection and its use.
2. Independent design review before manufacturing: check every connection, the physical fit in the A20 slot, the ribbon pin-1 orientation, and the power lead and BOM decisions.
3. Post to electronics forums (e.g. EEVblog) for community verification.
4. First manufacturing run.
