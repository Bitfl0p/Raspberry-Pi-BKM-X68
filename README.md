# Raspberry BKM68: BKM-68X derivative card with Raspberry Pi 5 video

> **Status: prototype, not yet built or tested.** The design is ready for review and a first prototype order, but the physical BVM-A20 slot fit and first power-up are still open. Nothing here is a production release.

**Raspberry BKM68** is a modified version of **Martin Hejnfelt's BKM-68X alternative input board** (2021), the open-hardware input card that slides into the rear option slot of a **Sony BVM-A broadcast CRT monitor**. This derivative adds a **Raspberry Pi 5** mounted face-up on the card, so the Pi can send retro-game video straight to the monitor. The Pi's DPI (parallel RGB) output goes through the relocated 40-pin header **`J32`** into the **`ADV7123` video DAC (`U20`)**, which turns it into the analog video the card passes on to the monitor. Hejnfelt's original video path and the four input BNCs `J1`–`J4` are kept.

Designed by **Bitfl0p**, derived from Martin Hejnfelt's BKM-68X.

## The board

The pictures below are **illustrative renders** of the current board file, `j32-relocated/bkm-68x-j32moved.kicad_pcb`. They are not manufacturing drawings.

| Top | Bottom |
|---|---|
| ![Top render of the 4-layer Raspberry BKM68 board with J32 on the west side beside the Pi 5 mount](docs/images/02-top.png) | ![Bottom render of the 4-layer Raspberry BKM68 board](docs/images/03-bottom.png) |

![Angled render of the 4-layer Raspberry BKM68 board](docs/images/01-hero-angled.png)

![Top render of the Raspberry BKM68 board with numbered callouts for J1-J4, J25, U24, J33, the buck converter, J34, J32, the Pi 5 mount, U20, U23, J14 and CN985/CN986](docs/images/23-top-annotated-callouts.png)

**Raspberry Pi 5 mounted face-up on 5 mm standoffs**, with `J32` on the west side beside the Pi and a short 40-pin ribbon up to the Pi's GPIO header.

![Angled render of a Raspberry Pi 5 mounted face-up on 5 mm standoffs beside J32](docs/images/05-pi5-mounted-angled.png)

More pictures: [`visuals/`](visuals/README.md) (renders, schematic sheets, slot-fit visuals) and [`docs/images/review-layers/`](docs/images/review-layers/) (copper, silkscreen and schematic review plots).

## Key specs

| Item | Detail |
|---|---|
| Board | 4 layers, 1.6 mm, JLCPCB stackup `JLC04161H-7628`; `In1.Cu` is a solid GND plane under the DPI bus |
| Outline | 230.4 × 233.5 mm, the same as Hejnfelt's BKM-68X |
| Monitor | Sony BVM-A series (BVM-A20F1U), rear option slot, via backplane connectors `CN985`/`CN986` |
| Pi 5 video | DPI Mode 5 (RGB666, GPIO 0–21) from the face-up Pi 5 through a 40-pin ribbon (`W6`) to the shrouded, keyed `J32` beside the Pi, then to `U20` (`ADV7123`) |
| Pi 5 power | Rear USB-C `J25` (GCT `USB4105`) → `U24` `STUSB4500` PD controller → `Q2` load switch with 22.3 V over-voltage protection → onboard `U26` `SCT2450STER` buck, 5.1 V / 5 A → `J34` → 18 AWG lead to the Pi 5 |
| External inputs | Input BNCs `J1`–`J4` kept; output (loop-through) BNCs `J13`, `J15`–`J17` removed ([`OUTPUT-BNCS.md`](OUTPUT-BNCS.md)) |
| HDMI | Off-board: panel-mount cable from the Pi 5 micro-HDMI port to the rear faceplate ([`faceplate/`](faceplate/)) |
| Audio | Not on the PCB: a USB audio adapter on the Pi 5, or HDMI audio |
| DRC | 0 errors, 0 unconnected pads (KiCad 5.1.12, [`j32-relocated/bkm-68x-j32moved-drc.rpt`](j32-relocated/bkm-68x-j32moved-drc.rpt)) |
| FPGA | `U15` MAX 10 `10M08SCE144C8G`, programmed through `J14` with Hejnfelt's firmware ([`docs/fpga-flashing.md`](docs/fpga-flashing.md)) |

## Pi 5 software (planned)

Raspberry Pi OS 64-bit Lite with **ES-DE** and **RetroArch CRT SwitchRes**, using `dtoverlay=vc4-kms-dpi-generic` (needed because `J32` uses DPI Mode 5, including `GPIO0` PCLK and `GPIO1` DE) with `dtparam=vsync-invert` paired with the `U23` XOR sync combiner (`74LVC1G86GW`, `C19829656`). Menus at 480p, games at 240p.

## Manufacturing and BOM

| File | Use |
|---|---|
| [`j32-relocated/bkm-68x-j32moved-gerbers.zip`](j32-relocated/bkm-68x-j32moved-gerbers.zip) | Gerbers + drill for the current 4-layer board |
| [`bom/jlc-BOM.csv`](bom/jlc-BOM.csv) | JLCPCB assembly BOM (72 LCSC rows, `J25` = `C5184243`) |
| [`bom/jlc-CPL.csv`](bom/jlc-CPL.csv) | JLCPCB placement file |
| [`bom/BOM.csv`](bom/BOM.csv), [`bom/BOM-NOTES.md`](bom/BOM-NOTES.md) | Full BOM including through-hole, off-board and hand-solder parts, with notes |

- Live JLCPCB quote (Dec 19, 2026): 5 bare 4-layer PCBs + 2 Economic PCBA = **$518.87** before shipping and coupons. JLCPCB minimums: 5 bare PCBs, 2 assembled boards. ![JLCPCB quote](docs/images/21-jlcpcb-updated-quote-2026-12-19.png)
- `U1` (`ADG1611BCPZ`) and `U17` (`ISL4089IBZ`) come through JLCPCB Global Sourcing; `U3` (`ISL59885ISZ`) is obsolete and is hand-soldered from a broker.
- Do **not** order `bkm-68x-simple-gerbers-91ddb082.zip`; it belongs to the archived 2-layer reference board.
- Before paying, check JLCPCB's placement preview for part rotations (especially `U24` and `U25`, pin 1 north-west).

## Bring-up essentials

1. **Flash the FPGA** (`U15`) through `J14` before the monitor will recognise the card: [`docs/fpga-flashing.md`](docs/fpga-flashing.md).
2. **Program `U24` (`STUSB4500`) NVM** through `J33` for a ≥30 W PD contract before running the Pi 5 at 5 A. The factory default caps at 20 W, and the buck stays off on a 5 V-only charger.
3. **Ribbon `W6`** (Assmann `H3CCH-4006M`, 40-pin keyed IDC): signals only. Line up Wire 1 with Pin 1 at the Pi 5 end. Pi power stays on the 18 AWG `J34` lead.
4. **Slot height:** the Pi 5 stack is 24.10 mm; the BVM-A20 slot measured 25.74 mm. Fold the ribbon flat.
5. **Pi vs BNC inputs:** `U20` shares `PR_R_IN`, `Y_G_IN` and `PB_B_IN` with `J1`–`J3`, so only one source may drive them at a time. For the Pi, disconnect `J1`–`J3`, set `SW3`–`SW5` to 75 Ω (ON), and select RGB with internal sync on the monitor (sync-on-green).

Details and history: [`WHAT-CHANGED.md`](WHAT-CHANGED.md).

## Open items

- Physical slide-in test fit in a Sony BVM-A20.
- First prototype build, FPGA flashing and power-up test.
- Independent design review.

## Files

| Path | What it is |
|---|---|
| [`j32-relocated/`](j32-relocated/) | **Current board**: `bkm-68x-j32moved.kicad_pcb`, its DRC report and Gerbers |
| `bkm-68x-simple.kicad_pcb` | Archived 2-layer reference board (lock 91ddb082), unchanged |
| `*.sch`, `bkm-68x-simple.pro`, `bkm-68x-simple.net` | KiCad 5.1 schematics and netlist; `usbmove-power.sch` is the USB-C PD and buck power path |
| [`firmware/`](firmware/) | FPGA firmware from Martin Hejnfelt's design |
| [`docs/fpga-flashing.md`](docs/fpga-flashing.md) | `J14` pinout and FPGA flashing steps |
| [`docs/PROJECT-CONTEXT.md`](docs/PROJECT-CONTEXT.md) | Standing owner rules, locked decisions, budgets, and open items |
| [`docs/images/`](docs/images/) | Renders and review images used above |
| [`visuals/`](visuals/README.md) | Render and schematic picture index |
| [`WHAT-CHANGED.md`](WHAT-CHANGED.md) | Change history |
| [`LICENCE.txt`](LICENCE.txt) | CERN-OHL-W v2 |

Use **KiCad 5.1.12**.

## Credit and license

The original BKM-68X alternative input board is by **Martin Hejnfelt (2021)**, https://www.immerhax.com, source https://github.com/skumlos/bkm-68x-simple, released under the **CERN Open Hardware Licence version 2, Weakly Reciprocal**. This derivative by **Bitfl0p** keeps that license.
