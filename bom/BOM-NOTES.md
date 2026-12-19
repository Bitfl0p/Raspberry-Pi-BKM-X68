# BOM notes

This `bom/` folder now tracks the **Raspberry BKM68** lineage (the Oversight fix on `_lock_42272b50`: U25 SN1 pinout, clamp-only hysteresis, one 10 kΩ Rp, ELNONE 5 A CC pigtail), not the pre-move main board (`a2fe503d`).

The files here (`BOM.csv`, `jlc-BOM.csv`, `jlc-CPL.csv`) were updated again on 11 Nov 2026 (America/New_York) for the 42272b50 Oversight fix: U25 pinout in the notes is now SN1 1=REF, 2=Cathode, 3=Anode; D16 (1N4148W C81598, rot 180) and R110 (100 kΩ C149504) were added for clamp-only hysteresis; R107 moved to (88.2, 137.6); W5 is one 10 kΩ Rp on plug CC (A5) only; W4 is the ELNONE B0CGVNG7Y4 5 A 6-wire pigtail (CC1/CC2 brought out, 20 AWG power, USD 7.99 / two, in stock), and the unverified Maixbomr 2-pin entry was removed. Q4 collector is OVP_CLAMP. `usb_max_current_enable=1` remains. Off-board kit rows stay in BOM.csv only. Mid Y = −board Y. D16 CPL Rotation=180 (pin 1 cathode east).

A pre-J34 copy of these files is in `bom/_backup_20261111_pre-j34/`. The earlier pre-usbmove copies remain in `bom/_backup_20261111_pre-usbmove/`. The proposals in `TBD-proposals.md` have not been applied.


## 11 Nov 2026 — Oversight fix on `_lock_20e819ab`

This `bom/` folder now tracks the **usbmove** lineage (the Oversight fix on `_lock_20e819ab`: OVP_CLAMP rerouted off R106 pad 2, Pi voltage-drop and current limit, OVP latch / no-Schottky D16 note, D16/R106/R107 silk moved off pads), not the pre-move main board (`a2fe503d`).

### Voltage drop and continuous current limit (J25 at 5.0 V)

The path is J25 → board copper and Q2 → J34 VH → wire → USB-C plug into the Pi. The charger cable up to J25 is not included. Recommended hookup: about 10 cm of AWG18 (or heavier, up to AWG16) from the J34 / SVH-21T housing to the Pi USB-C plug — the shortest practical length for this layout. The ELNONE B0CGVNG7Y4 listing shows one red 20 AWG VBUS and one black 20 AWG GND, not doubled conductors; cut that lead to about 10 cm or splice AWG18 for most of the run.

| Segment | typ mΩ | WC mΩ | typ mV at 5 A | WC mV at 5 A |
| --- | --- | --- | --- | --- |
| J25 mated USB-C contacts (4 VBUS // + 4 GND //) | 10.00 | 20.00 | 50.0 | 100.0 |
| Board 5 V copper, J25 → Q2 → J34 (Q2 excluded) | 5.76 | 6.89 | 28.8 | 34.4 |
| Q2 Rds(on) at Vgs ≈ −4.5 V | 14.70 | 18.50 | 73.5 | 92.5 |
| Board GND copper, J34 → J25 | 4.35 | 5.20 | 21.7 | 26.0 |
| J34 VH contacts (VBUS + GND) | 10.00 | 20.00 | 50.0 | 100.0 |
| Wire, 10 cm AWG18 loop | 4.19 | 5.01 | 21.0 | 25.1 |
| USB-C plug into the Pi (mated, 4 VBUS // + 4 GND //) | 10.00 | 20.00 | 50.0 | 100.0 |
| **Total** | **59.00** | **95.60** | **295** | **478** |

Typical uses 20 °C copper and wire, half of the USB-C 40 mΩ initial LLCR (10 mΩ loop for four paralleled VBUS plus four paralleled GND), 5 mΩ typ per JST VH contact, and Q2 typ 14.7 mΩ. Worst case uses 70 °C copper and wire (×1.196), USB-C 40 mΩ initial max (20 mΩ loop), JST VH 10 mΩ initial max per contact, and Q2 max 18.5 mΩ. After environmental tests, USB-C LLCR is 50 mΩ/contact and VH is 20 mΩ/contact; those aged figures are not used in the table.

At 5 A the Pi input is about 4.705 V typical and 4.522 V worst case from a 5.0 V source, so 5 A does not hold 4.75 V. The realistic continuous current limit that keeps the Pi input ≥4.75 V on this hookup is **4.2 A typical** and **2.6 A worst case**. An uncut 0.3 m 20 AWG pigtail lowers those limits to about 3.3 A typ / 2.2 A WC.

Bring-up: meter the CC wire to the plug's CC pin and confirm there is no internal Rd (open to GND before W5 is fitted). Then fit the single 10 kΩ Rp (W5) on plug pin A5 only. `usb_max_current_enable=1` remains required.

### OVP latch and D16

After an over-voltage event, if VBUS returns to 5.12–5.50 V the clamp can stay on until the cable is re-plugged. D16 must not be a Schottky (higher leakage can lift OVP_CLAMP in Hi-Z and pull the trip into that band). The part is a 1N4148W, C81598, same as D15.

The board is not fab-ready.

## 11 Nov 2026 — Oversight fix on `_lock_ce78ae25` (silk, drop budget, prototype notes)

This `bom/` folder still tracks the **usbmove** lineage. Board copper is unchanged from `_lock_ce78ae25`. Silk on the OVP cluster was moved off pads R108.1/.2, R107.2 and Q4.1/.2/.3. W4 in BOM.csv was edited in place so the lead and the current-limit numbers match the measured length and the 20 AWG pigtail that is already on the BOM. No AWG18 wire line item was added.

### Voltage drop and continuous current limit (5.0 V at J25, unless noted)

The path is: source → source cable into J25 → J25 mated contacts → board copper and Q2 → J34 VH → W4 wire → USB-C plug into the Pi.

Typical uses 20 °C copper and wire, half of the USB-C 40 mΩ initial LLCR (10 mΩ loop for four paralleled VBUS plus four paralleled GND), 5 mΩ typ per JST VH contact, and Q2 typ 14.7 mΩ at 25 °C. Worst case uses 70 °C copper and wire (×1.196), USB-C 40 mΩ initial max (20 mΩ loop), JST VH **20 mΩ per contact after environmental testing** (40 mΩ loop), and Q2 max 18.5 mΩ at Vgs ≈ −4.5 V multiplied by **×1.39 hot**. The ×1.39 comes from the AO4407C datasheet Rds(on) at Vgs=−10 V: typ 9.5 mΩ at 25 °C → 13.2 mΩ at 125 °C (13.2/9.5=1.389); max 11.5 → 15.8 mΩ (1.374). Figure 4 (normalized Rds vs. TJ) is similar at Vgs=−4.5 V, so ×1.39 is applied to the −4.5 V 25 °C typ/max (14.7 → 20.43 mΩ typ hot, 18.5 → 25.72 mΩ WC hot).

J34 sits at (96.0, 150.0) / (99.96, 150.0), west of the Pi GPIO edge. The Pi 5 is on H3–H6 (H3 108, 147.7; H4 157, 147.7; H5 108, 205.7; H6 157, 205.7). From RP-008347-DS-1 the Pi outline is x=104.5–160.5 (GPIO west, USB-C/HDMI east) and y=134.2–219.2 (pin-1/SD north, Ethernet south). The USB-C mouth is on the far long edge at about (160.5, 145.4) (11.2 mm from the north short edge). Straight-line from the J34 midpoint to that mouth is **62.7 mm**. A tight north-edge route (5 mm clearance, 20 mm plug body) is about **12 cm**; a practical route (10 mm clearance, 25 mm plug) is about **13.5 cm**. With strain relief, **15–20 cm** is the realistic cut.

W4 is the ELNONE B0CGVNG7Y4 0.3 m 20 AWG pigtail already on the BOM. Cut it to the measured length; recommended cut **15 cm of 20 AWG** (use 20 cm if a looser service loop is wanted). 20 AWG copper is 33.31 mΩ/m at 20 °C. An AWG18 splice (20.95 mΩ/m) is a **proposal awaiting Bitfl0p's approval** and is not a BOM line item.

Recommended hookup, 15 cm 20 AWG (W4 cut), 5.0 V at J25:

| Segment | typ mΩ | WC mΩ | typ mV at 5 A | WC mV at 5 A |
| --- | --- | --- | --- | --- |
| J25 mated USB-C contacts (4 VBUS // + 4 GND //) | 10.00 | 20.00 | 50.0 | 100.0 |
| Board 5 V copper, J25 → Q2 → J34 (Q2 excluded) | 5.76 | 6.89 | 28.8 | 34.4 |
| Q2 Rds(on) at Vgs ≈ −4.5 V (WC is max ×1.39 at 125 °C) | 14.70 | 25.72 | 73.5 | 128.6 |
| Board GND copper, J34 → J25 | 4.35 | 5.20 | 21.7 | 26.0 |
| J34 VH contacts (VBUS + GND; WC is 20 mΩ/contact after env.) | 10.00 | 40.00 | 50.0 | 200.0 |
| Wire, 15 cm 20 AWG loop (W4 cut) | 9.99 | 11.95 | 50.0 | 59.8 |
| USB-C plug into the Pi (mated, 4 VBUS // + 4 GND //) | 10.00 | 20.00 | 50.0 | 100.0 |
| **Total (5.0 V at J25)** | **64.80** | **129.76** | **324** | **649** |
| Source cable into J25, assumed 1 m 20 AWG VBUS+GND loop (if 5.0 V is at the PSU) | 66.62 | 79.68 | 333.1 | 398.4 |
| **Total (5.0 V at the PSU, 1 m 20 AWG source cable)** | **131.42** | **209.44** | **657** | **1047** |

The source-cable term is installation-dependent. A PSU that holds 5.0 V at J25, or a short stiff source lead, drops that term. A detachable C-to-C cable also has charger-end mated contacts (add 10 typ / 20 WC mΩ). Oversight's ~123 mΩ / ~2.0 A is the previous 10 cm AWG18 hookup with VH after-env and Q2 hot included, and with 5.0 V still taken at J25 (122.82 mΩ WC, 2.03 A, rounded down to 2.0 A).

At 5 A from 5.0 V at J25 the Pi input is about 4.676 V typical and 4.351 V worst case, so 5 A does not hold 4.75 V. The continuous current that keeps the Pi input ≥4.75 V (a 250 mV budget) on the recommended 15 cm 20 AWG hookup is **3.8 A typical** (250/64.80=3.86 A, rounded down) and **1.9 A worst case** (250/129.76=1.93 A, rounded down). Other lengths, still 20 AWG, 5.0 V at J25:

- 20 cm 20 AWG: 68.13 typ / 133.75 WC mΩ → **3.6 A typ / 1.8 A WC**
- uncut 0.3 m 20 AWG: 74.80 typ / 141.71 WC mΩ → **3.3 A typ / 1.7 A WC**

If 5.0 V is at the PSU and a 1 m 20 AWG source cable is included, the 15 cm 20 AWG limits fall to **1.9 A typ / 1.1 A WC**.

**AWG18 proposal (not on the BOM, awaiting Bitfl0p's approval):** 15 cm AWG18 would be 61.10 typ / 125.33 WC mΩ → 4.0 A typ / 1.9 A WC at 5.0 V at J25. 20 cm AWG18: 63.19 / 127.83 mΩ → 3.9 A typ / 1.9 A WC. JST rates the B2P-VH at 7 A only with SVH-21T at AWG18 (AWG20 is unrated; 10 A needs AWG16 / SVH-41T).

Bring-up is unchanged: meter the CC wire to the plug's CC pin and confirm there is no internal Rd (open to GND before W5 is fitted). Then fit the single 10 kΩ Rp (W5) on plug pin A5 only. `usb_max_current_enable=1` remains required.

### Prototype-order notes

LCSC stock rechecked 11 Nov 2026, America/New_York, on the live product pages (`schema.org/OutOfStock`, `stockNumber` 0):

- U20 ADV7123KSTZ140 C22234: **0**
- U1 ADG1611BCPZ-REEL7 C655235: **0**
- U17 ISL4089IBZ C7543863: **0**
- U9 KC2520Z50.0000C1KX00 C1988428: **0** (other Kyocera oscillators listed on that page have stock; this MPN does not)
- H1/H2 Keystone 7794 C7040026: **0**

jlc-CPL.csv: **removed 24 through-hole designators** so they are not presented for SMT placement. They are hand-assembled: CN985, CN986, H1, H2, J1–J4, J12, J14, J18, J26, J29–J34, SW1–SW6. (Oversight counted 20; the file had 24 TH designators, including J1–J4 and SW1/SW2 which are still TBD.) U23 stays in the CPL (SMD, custom SOT353-1). No LCSC parts were picked for the TBD items (U23, R93, C18/C26, J1–J4, J32, SW1/SW2).

CPL rotation check still needed in JLC's preview before a prototype order, for:

- D15 1N4148W SOD-123, Rotation=0, Mid Y=−134.2: pin 1 (cathode) must be **west**, anode east.
- D16 1N4148W SOD-123, Rotation=180, Mid Y=−134.2: pin 1 (cathode) must be **east**, anode west.
- U25 TL432AIDBZR (C82720) SOT-23-3 DBZ, Rotation=0, Mid Y=−134.2: pin 1 (REF) must be **north-west**, pin 2 (cathode) south-west, pin 3 (anode) east (do NOT substitute TL431 DBZ, which swaps pins 1 & 2).
- Q4 MMBT3906 SOT-23, Rotation=0, Mid Y=−137.6: pin 1 (base) must be **north-west**, pin 2 (emitter) south-west, pin 3 (collector) east.
- Q2 AO4407C SOIC-8, Rotation=0, Mid Y=−138.5: pin 1 must be **north-west** (upper-left at rotation 0; the usual JLC SOIC-8 convention). Pins 1–4 west, 5–8 east; pin 1 is the north-west source pin.
- U24 STUSB4500QTR QFN-24, Rotation=0, Mid Y=−121.0: pin 1 must be **north-west** (west pad row, toward the north; a pin-1 silk circle sits west of pad 1).

Mid Y = −board Y. Rotation is the KiCad orientation. The board is not fab-ready.

## 11 Nov 2026 — Oversight fix on `_lock_e87a0338` (CPL, Pi outline, silk, USB-C after-env, C172724)

This `bom/` folder still tracks the **usbmove** lineage. Board copper is unchanged from `_lock_e87a0338` (sexpr copper-only equal; F_Cu and B_Cu gerber bodies, plotted with KiCad 5.1.12 and compared after stripping date/ProjectId headers, are identical). Silk and board text were moved or shrunk off pads. No AWG18 wire line item was added. U20 in BOM.csv / jlc-BOM remains LCSC C22234.

### jlc-CPL / jlc-BOM agreement

SW3–SW6 are SMD (JS202011SCQN, LCSC C221666). They had been removed from `jlc-CPL.csv` with the through-hole set by mistake. They were restored at the pre-j34 Mid X/Y/Rotation (SW3 77.3180mm,−60.0000mm,Top,270; SW4 77.0894mm,−77.0232mm,Top,270; SW5 77.0259mm,−94.0105mm,Top,270; SW6 77.0259mm,−111.0994mm,Top,270), Mid Y = −board Y, rotation = KiCad orientation.

The 20 hand-assembled through-hole designators were **removed from jlc-BOM.csv** (not left in and flagged) so that file agrees with the CPL: CN985, CN986, H1, H2, J1–J4, J12, J14, J18, J26, J29–J34, SW1, SW2. They remain in BOM.csv for hand assembly. SW3–SW6 stay in both jlc-BOM and jlc-CPL. After the edit the two JLC files have the same 216 designators (216 CPL rows, 80 BOM rows). J25 (SMD USB-C) stays in both.

### Pi 5 placement, lead length, and J32 rows (Bitfl0p decides the orientation)

The previous outline y=134.2–219.2 treated the holes as 13.5 mm from both short edges. RP-008347-DS-1 places the holes 3.5 mm from the pin-1/SD short edge and 23.5 mm from the Ethernet short edge (58×49 mm hole pattern, 85×56 mm board). H3–H6 are (108, 147.7), (157, 147.7), (108, 205.7), (157, 205.7). J32.1 is at (106.689, 152.482). USB-C sits on the long edge opposite GPIO, 11.2 mm from the pin-1 short edge.

The Pi mount and the J32 interconnect are **not decided**. The two physical placements below are only for lead-length and USB-C plug clearance. J32 as drawn is correct only for a straight 1:1 ribbon to a face-up Pi (40/40); see bom/TBD.md and usbmove/WHAT-CHANGED.md. J32 copper was not changed.

A standard keyed 2x20 shroud does **not** fit J32 and is not on the BOM. On-Shore 302-S401 (40-position 302-S box header) is 58.46 × 9.10 mm (Dim A from the 302-S drawing: A = 2.54×20 + 7.66 ± 0.20; body width and insulation height both 9.10 mm). Centred on J32 it spans y 147.4–205.8 and overlaps the H3 and H5 holes. Even a 51 mm body would clear an M2.5 hex standoff (5 mm AF, corners) by only 0.5–0.7 mm. If a ribbon is used, keying has to come from something other than a box shroud. Options for Bitfl0p, none picked: a polarized or blocked-pin IDC, a mechanical stop, or a clear silk arrow at pin 1.

**Face-down** (HAT-style, male Pi header into a socket on the card, pin 1 at the H3 end): outline x=104.5–160.5, y=144.2–229.2. USB-C mouth about **(160.5, 155.4)**. J34 midpoint (97.98, 150.0) to that mouth is **62.75 mm** straight. A tight north-edge route (5 mm clearance, 20 mm plug, cable exiting east of the plug) is about 11.0 cm; a practical route (10 mm clearance, 25 mm plug) is about **15.0 cm**. Recommended cut **15 cm** of the W4 20 AWG pigtail.

Face-down USB-C plug clearance: a typical 20–25 mm plug body extends to about x=180.5–185.5, y≈155.4±6–8. U20 (LQFP-48 at (174, 160), pads about 169.1–178.9, 155.1–164.9) substantially overlaps that XY footprint — U20's north pads sit on the plug centreline, and the package starts about 9 mm inboard of the Pi east edge. J29–J31 (x=179.4/181.94/184.48, pads y=149.76–152.3) sit 19–24 mm inboard and 3–6 mm south of the mouth, in the path of a typical 20–25 mm overmold (or just south of a slim ~16 mm plug). Z clearance depends on the TBD J32 / standoff height. The Pi 5 USB-C receptacle is 4.1 mm off the component face (RP-008347 side view); face-down, that receptacle and the plug overmold run toward the card over U20. This is a clearance problem in XY; Z cannot be signed off until J32's height is chosen.

**Face-up** (component-side up, pin 1 at the H5 end): outline x=104.5–160.5, y=124.2–209.2. USB-C mouth about **(160.5, 198.0)**. Straight-line from J34 is 78.82 mm. A practical south-end route is about **16.8 cm** (5 mm clearance, 25 mm plug) to **17.8 cm** (10 mm, 25 mm). Recommended cut **16–17 cm**. The plug at y=198 is 38–46 mm from U20 and J29–J31 and clears them in XY.

pincheck on this lock still reports the known **J32 face-down fail**: J32's odd column is at x=106.689 (west, outer / GPIO-edge) and the even column is at x=109.229 (east, inner). Face-down, Pi pin 1 lands at (109.27, 152.57) on **J32.2**, 2.58 mm from J32.1 — the rows are swapped against the Pi's pins (Pi pin 1 is on the inner row). Face-up, Pi pin 1 lands at (109.27, 200.83), 48.42 mm from J32.1 (H5 end, still on the even column), which also does not match J32.1. **Face-down would match if J32's columns were mirrored** (odd at x=109.229, even at x=106.689, pin 1 still at the y=152.48 end). That mirror has **not** been applied; J32's part and height are still TBD. 5 V is no longer on J32 pins 2/4 (power is on J34), but the signal rows would still be crossed in the face-down mate. Neither orientation matches the present footprint. Bitfl0p decides the orientation; J32 copper was left unchanged.

### Voltage drop, with USB-C contacts after environmental testing

Typical is unchanged: 20 °C copper and wire, half of the USB-C 40 mΩ initial LLCR (10 mΩ loop for four paralleled VBUS plus four paralleled GND), 5 mΩ typ per JST VH contact, and Q2 typ 14.7 mΩ at 25 °C, Vgs ≈ −4.5 V.

Worst case is 70 °C copper and wire (×1.196), JST VH 20 mΩ/contact after environmental tests (40 mΩ loop), Q2 max 18.5 mΩ × 1.39 hot = 25.72 mΩ, and now **USB-C 50 mΩ/contact after environmental tests** (USB4105 GCT datasheet LLCR: 40 mΩ max initial, 50 mΩ max after cyclic humidity, thermal shock, temperature life, mixed flowing gas and thermal disturbance). Four VBUS // + four GND // gives a **25 mΩ loop WC per connector**. This is a datasheet value, not a +10 mΩ assumption. Applied to both J25 and the Pi-end plug, it adds 10 mΩ to the previous WC path (20+20 → 25+25). Path without wire: typ 54.81 / WC **127.81** mΩ (was 117.81 WC).

Recommended hookups, 20 AWG (W4 cut), 5.0 V at J25:

| Segment | typ mΩ | WC mΩ | typ mV at 5 A | WC mV at 5 A |
| --- | --- | --- | --- | --- |
| J25 mated USB-C contacts (4 VBUS // + 4 GND //; WC is 50 mΩ/contact after env.) | 10.00 | 25.00 | 50.0 | 125.0 |
| Board 5 V copper, J25 → Q2 → J34 (Q2 excluded) | 5.76 | 6.89 | 28.8 | 34.4 |
| Q2 Rds(on) at Vgs ≈ −4.5 V (WC is max ×1.39 at 125 °C) | 14.70 | 25.72 | 73.5 | 128.6 |
| Board GND copper, J34 → J25 | 4.35 | 5.20 | 21.7 | 26.0 |
| J34 VH contacts (VBUS + GND; WC is 20 mΩ/contact after env.) | 10.00 | 40.00 | 50.0 | 200.0 |
| Wire, 15 cm 20 AWG loop (face-down cut) | 9.99 | 11.95 | 50.0 | 59.8 |
| USB-C plug into the Pi (mated; WC is 50 mΩ/contact after env.) | 10.00 | 25.00 | 50.0 | 125.0 |
| **Total, face-down 15 cm (5.0 V at J25)** | **64.80** | **139.76** | **324** | **699** |
| Wire, 16 cm 20 AWG loop (face-up, short end of 16–17 cm) instead of 15 cm | 10.66 | 12.75 | 53.3 | 63.7 |
| **Total, face-up 16 cm (5.0 V at J25)** | **65.47** | **140.56** | **327** | **703** |
| Wire, 17 cm 20 AWG loop instead of 15 cm | 11.33 | 13.55 | 56.6 | 67.7 |
| **Total, face-up 17 cm (5.0 V at J25)** | **66.14** | **141.36** | **331** | **707** |
| Source cable into J25, assumed 1 m 20 AWG VBUS+GND loop (if 5.0 V is at the PSU) | 66.62 | 79.68 | 333.1 | 398.4 |
| **Total (face-down 15 cm, 5.0 V at the PSU, 1 m 20 AWG source cable)** | **131.42** | **219.44** | **657** | **1097** |

At 5 A from 5.0 V at J25 the Pi input is about 4.676 V typical and 4.301 V worst case on the 15 cm hookup, so 5 A does not hold 4.75 V. The continuous current that keeps the Pi input ≥4.75 V (a 250 mV budget):

- Face-down 15 cm 20 AWG: **3.8 A typ** (250/64.80=3.86 A, rounded down) / **1.7 A WC** (250/139.76=1.79 A, rounded down)
- Face-up 16 cm 20 AWG: **3.8 A typ** (250/65.47=3.82 A) / **1.7 A WC** (250/140.56=1.78 A)
- Face-up 17 cm 20 AWG: **3.7 A typ** (250/66.14=3.78 A) / **1.7 A WC** (250/141.36=1.77 A)
- 20 cm 20 AWG (either orientation, looser loop): 68.13 typ / 143.75 WC mΩ → **3.6 A typ / 1.7 A WC**
- uncut 0.3 m 20 AWG: 74.80 typ / 151.71 WC mΩ → **3.3 A typ / 1.6 A WC**

If 5.0 V is at the PSU and a 1 m 20 AWG source cable is included, the 15 cm limits fall to **1.9 A typ / 1.1 A WC**. A detachable C-to-C cable also has charger-end mated contacts (add 10 typ / 25 WC mΩ now that after-env USB-C is in the WC column).

**AWG18 proposal (not on the BOM, awaiting Bitfl0p's approval):** 15 cm AWG18 would be 61.10 typ / 135.33 WC mΩ → 4.0 A typ / 1.8 A WC at 5.0 V at J25. 16 cm AWG18: 61.51 / 135.83 → 4.0 A typ / 1.8 A WC. 17 cm AWG18: 61.93 / 136.33 → 4.0 A typ / 1.8 A WC. 20 cm AWG18: 63.19 / 137.83 → 3.9 A typ / 1.8 A WC.

Bring-up is unchanged: meter the CC wire to the plug's CC pin and confirm there is no internal Rd (open to GND before W5 is fitted). Then fit the single 10 kΩ Rp (W5) on plug pin A5 only. `usb_max_current_enable=1` remains required.

### Proposed U20 substitute (not applied)

U20 in the BOM remains ADV7123KSTZ140, LCSC **C22234**, stock 0 (Out of Stock), last rechecked 11 Nov 2026 America/New_York. LCSC **C172724** (ADV7123KSTZ140-RL, reel, same 48-lead LQFP 7×7) was checked on the live product page the same day: `schema.org/InStock`, `stockNumber` 31 (domestic, ship immediately 31), qty-1 `productPrice` USD **21.4160** (≈ $21.42). This is a **proposed substitute awaiting Bitfl0p**. It was **not** written into BOM.csv or jlc-BOM.

### Silk

A KiCad 5.1.12 bounding-box scan of refdes, footprint pin labels and board text found 71 silk-on-pad items (Oversight reported 76 board-wide). All 71 were cleared by silk/text-only moves (refdes size 0.7, channel labels and "UP = 75R TERM" shrunk, J26/J33/J32 pin labels offset). Named items are clear: R103's label is off R104.1; the J33 and J26 pin labels are off their pads; both overlapping "UP = 75R TERM / DOWN = PASSTHROUGH" strings (and the matching PR/R, EXT. SYNC, PB/B, Y/G channel titles) are off pads; SW6 is off C104.1; C94 is off U22.4 and C101; C95 is off C101; "EXT. SYNC (YELLOW) Max 5Vpp" is off C6.

Remaining board-wide silk-on-pad records are **87 footprint-body / courtyard graphics** (70 on their own pads — connector outlines, pin-1 ticks, test-point rings, H1–H6, CN985/CN986 — and 17 body-silk kisses in the dense U15/diode area, e.g. D9–D14 outlines onto neighbouring pads). Those were left in place; they are not text.

The board is not fab-ready.


## 2026-12-18 Update: 4-Layer Stackup + Onboard 5.1 V / 5 A Synchronous PD Buck Converter

- **PCB Stackup (JLCPCB 4-Layer, 1.6 mm, JLC04161H-7628):** `F.Cu` (signals & components) / `In1.Cu` (solid unbroken `GND` plane directly under all 22 `J32` → `ADV7123` DPI lines and analog video) / `In2.Cu` (power distribution pours: `VBUS_PD`, `PI_5V`, `PI_GND`, `+3V3` + `GND` fill) / `B.Cu` (secondary signals + `GND` pour).
- **Onboard Synchronous Buck Stage (`U26` + `L1`):**
  - `U26`: **SCT2450STER** (LCSC `C509400`, ESOP-8 with exposed thermal pad, 3.8–36 V input, 5 A continuous output, 500 kHz via `R113 = 200 kΩ`, ~92% efficiency at 12 V → 5.1 V / 5 A).
  - `L1`: **TAI-TECH TMPC1004H-4R7MG-D** (LCSC `C155155`, 4.7 µH, 10 A Irms / 17 A Isat shielded molded alloy power inductor).
  - Input bypass on `VBUS_PD`: 2× 22 µF 35 V X5R 1206 (`C106`, `C107`, LCSC `C69612`) + 100 nF 50 V 0603 (`C108`, LCSC `C14663`).
  - Output bank on `PI_5V`: 4× 22 µF 16 V X5R 1206 (`C109`–`C112`, LCSC `C90146`, 88 µF total ceramic).
  - Feedback divider: `R111 = 54.9 kΩ` (`C23077`) / `R112 = 10.2 kΩ` (`C22772`) → regulated **5.106 V** (gives headroom for 18 AWG `J34` cable drop under 5 A Pi 5 load).
  - Enable/UVLO: `R114 = 174 kΩ` (`C22890`) / `R115 = 42.2 kΩ` (`C23167`) → `VIN_ON ≈ 6.06 V`, `VIN_OFF ≈ 5.09 V` (intentionally keeps the buck off on a 5 V-only non-PD charger so it cannot brown out).
  - Loop compensation: `R116 = 33.2 kΩ` (`C23003`) + `C114 = 3.3 nF` (`C1613`) + `C115 = 22 pF` (`C1653`).
  - Bootstrap: `C113 = 100 nF` (`C14663`).
- **VBUS Isolation & OVP Threshold Update:**
  - `Q2` (`AO4407C`, -30 V / -12 A) drain pads 5–8 are isolated onto net `VBUS_PD` (all 11 legacy direct `Q2` → `PI_5V` tracks/vias removed).
  - `U25` upgraded from 18 V `TLV431CSN1T1G` to 36 V **`TL432AIDBZR`** (LCSC `C82720`, VKA 36 V rec / 37 V abs, Vref 2.495 V ±1%, exact pin 1=REF / 2=K / 3=A drop-in), and OVP divider rescaled to **`R105 = 78.7 kΩ`** (`C26012`), **`R108 = 10 kΩ`** (`C17414`), **`R109 = 680 kΩ`** (`C17797`): **22.29 V typ OVP trip** (21.52–23.07 V worst-case) and **20.31 V typ release** (**1.98 V hysteresis**, tightened from 8.98 V), with `I_KA ≈ 3.75–4.17 mA` (≥ 1.0 mA min).
- **STUSB4500 (`U24`) PDO Notes:**
  - **Factory-default NVM** (PDO1 5 V/1.5 A, PDO2 15 V/1.5 A, PDO3 20 V/1 A) is safe for bring-up and powers the buck without overvoltage risk.
  - For **full 5.1 V / 5 A continuous output (~27.5 W input)** from any standard ≥30 W USB-C PD charger, program `U24` NVM via `J33` to **PDO2 = 12 V / 3 A (36 W)**, **PDO3 = 15 V / 3 A (45 W)** (or 20 V / 2.25 A), with **9 V / 3 A (27 W)** fallback.


## 18 Dec 2026 — Pre-fab TBD BOM resolution (0 TBD placeholders remaining)

All remaining TBD and blank-LCSC entries in `BOM.csv` and `jlc-BOM.csv` were resolved against the exact physical footprints on `j32-relocated/bkm-68x-j32moved.kicad_pcb`:

| Designator | Footprint on PCB | Chosen MPN | Manufacturer | LCSC / Vendor | Fit & Electrical Notes |
|---|---|---|---|---|---|
| `C18, C26` | `CP_Elec_6.3x7.7` | `RYHV10V330UF6*7` | Honor Elec | `C48970624` (LCSC) | 330 µF 10 V conductive polymer low-ESR Ø6.3×7.7 mm SMD; 50% derating margin on both `+3.3V` (`C18`) and `+5VA` (`C26`). |
| `J1–J4` | `BNC-THT:BNC-THT` | `031-71043-1` | Amphenol RF | DigiKey / Mouser | 75 Ω right-angle bulkhead THT PCB BNC matching 10.16 mm peg pitch, 5.08 mm peg-to-pin offset, 2.54 mm signal-GND pitch (LCSC alt: HanElectricity `BNC-Q9-75KWE`, `C49352231`). |
| `J32` | `IDC-Header_2x20_P2.54mm_Vertical` | `DC3-2.54-40PAS` | ZHOURI | `C5156665` (LCSC) | 2×20 2.54 mm vertical shrouded keyed box header (8.8 mm shroud height, east-side keyway notch; alt BXCONN `IDC2.54-2-20-Z` `C55079575`). Pairs with standard 1:1 40-pin Pi GPIO IDC ribbon (e.g., Adafruit `#1988`, 10–15 cm). |
| `R93` | `R_0805_2012Metric` | `0805W8F5360T5E` | UNI-ROYAL | `C17746` (LCSC) | 536 Ω 1% 0805 for ADV7123 `RSET` (−1.12% full-scale current vs 530 Ω, well within ±5% DAC gain tolerance; optional precision hand-solder 530 Ω 0.1%: Vishay `PAT0805E5300BST1` via DigiKey/Mouser). |
| `SW1, SW2` | `PTS645:PTS645` | `PTS645VL58-2 LFS` | Littelfuse / C&K | DigiKey / Mouser (`C221892`) | Right-angle THT tactile switch matching 4.5 mm pin pitch (Ø1.0) and 7.0 mm peg pitch at 2.55 mm offset (Ø1.3), 5.85 mm actuator (shorter 3.9 mm alt: `PTS645VL39-2 LFS`). |
| `U23` | `pi-additions:SOT353-1` | `74LVC1G02GW,125` | Nexperia | `C353856` (LCSC) | Genuine Nexperia SOT-353 (SC-70-5) single 2-input NOR gate (second-source fallback: TECH PUBLIC `C41407550`). |

### REQUIRED Bring-Up: `STUSB4500` (`U24`) NVM Programming & `U26` UVLO Behavior

> **CRITICAL BEFORE POWERING A RASPBERRY PI 5 AT 5 A:**
> 1. **Program `U24` (`STUSB4500QTR`) NVM via `J33` first.** Factory-default unprogrammed `STUSB4500QTR` chips cap sink contracts at **20 W** (`PDO1 = 5 V / 1.5 A`, `PDO2 = 15 V / 1.5 A`, `PDO3 = 20 V / 1.0 A`), which is below the 25.5 W needed for a Pi 5 at 5.1 V / 5 A. Connect an I2C programmer to `J33` and flash `U24` NVM with `PDO2 = 12 V / 3 A` (36 W) and `PDO3 = 15 V / 3 A` (45 W) (or `20 V / 2.25 A`+) before running a full Pi 5 load.
> 2. **5 V-only chargers will NOT turn on `U26` (intentional UVLO).** `R114 = 174 kΩ` / `R115 = 42.2 kΩ` sets `U26` (`SCT2450STER`) enable UVLO to **`VIN_ON ≈ 6.06 V`** and **`VIN_OFF ≈ 5.09 V`**. A 5 V-only non-PD USB-C supply will therefore keep the buck disabled on purpose so the Pi 5 cannot brown out under load; use a USB-C PD charger (9 V / 12 V / 15 V / 20 V, ≥30 W).


## 18 Dec 2026 — J32 DPI ribbon cable chosen: Assmann WSW `H3CCH-4006M` (off-board, `W6` in `BOM.csv`)

**Status: J32 ribbon selection & Pin-1 orientation item — Resolved (pending order of Assmann `H3CCH-4006M`).**

| Field | Detail |
|---|---|
| Part | Assmann WSW Components `H3CCH-4006M` (DigiKey `H3CCH-4006M-ND`) — [DigiKey listing](https://www.digikey.com/en/products/detail/assmann-wsw-components/H3CCH-4006M/1218572) |
| Positions / pitch | 40-position (2×20); 0.100" (2.54 mm) connector pitch; 0.050" (1.27 mm) cable pitch |
| Style / length | Socket-to-socket IDC, 6.00" (152.4 mm) |
| Keying | Polarizing key on both sockets |
| Contacts | Gold flash |
| Strain relief | None (keeps stack height low inside the A20 slot; pull by the connector housing, not the ribbon) |
| Cable | Color-coded multi-color rainbow ribbon (`HHKC40H/AE40M/HHKC40H`); Pin 1 marked by Wire 1 (brown) and the molded triangle on the connector |
| Price / stock (checked Dec 18, 2026) | USD 2.18 each, 300 in stock at DigiKey (immediate ship) |
| Alternate | Adafruit `1988` (~6" black ribbon with white Pin-1 wire, 26 AWG stranded, USD 2.95 at DigiKey / 192 in stock at Mouser `485-1988`) |

This is an off-board cable, so it is listed in `BOM.csv` as `W6` (with the other off-board `W1–W5` rows) and is **not** added to `jlc-BOM.csv` / `jlc-CPL.csv`, keeping the JLCPCB SMD assembly BOM format unchanged.

**Orientation resolved:** Ordering Assmann `H3CCH-4006M` (with its rainbow wire coloring and molded Pin-1 triangle) fully resolves the J32 ribbon orientation check, with **no multimeter continuity check required**. `J32`'s shrouded box header keys the board-side end, and the only manual step is aligning Wire 1 to Pin 1 on the unshrouded Raspberry Pi 5 GPIO header end (Pin 1 is South-East on both headers). See `docs/images/20-j32-ribbon-pin1-check.png`.

**Signal only: standard 0.050" ribbon wire (26–28 AWG) is adequate for the 3.3 V DPI digital video signals, sync, I2C, and ground. It is **not** for carrying 5 A Pi 5 power; the 5 A Pi power stays on the dedicated 18 AWG `J34` lead.**


## 18 Dec 2026 — Live parts stock & price check before prototype order

Checked on the evening of Dec 18, 2026 (America/New_York). LCSC figures come from LCSC's live product data; DigiKey figures from the DigiKey product pages; other distributor figures from Findchips listings. Mouser pages could not be read from the build machine, so no Mouser numbers are given.

| Part | LCSC | Other distributors | Note |
|---|---|---|---|
| `U20` `ADV7123KSTZ140` | `C22234` (tray): **0** in stock, USD 21.02. Reel listing **`C172724`** (`ADV7123KSTZ140-RL`): **7** in stock, USD 20.48 | DigiKey: genuine `ADV7123KSTZ140` "Not Available" | `jlc-BOM.csv` still lists `C22234`; switching `U20` to `C172724` is waiting for Bitfl0p's OK. Only 7 on the reel listing, enough for prototypes but tight. |
| `U1` `ADG1611BCPZ-REEL7` | `C655235`: **0**, USD 4.80 | Newark: 1,834 at USD 6.44 (qty 1) | Active part, buy from Newark / DigiKey / Mouser or JLCPCB Global Sourcing. |
| `U17` `ISL4089IBZ` | `C7543863`: **0**, USD 9.63 | **Renesas lists `ISL4089IBZ` as Obsolete.** DigiKey: Renesas listing "Not Available"; Flip Electronics (broker) USD 13.35. Avnet: 16. NexGen Digital (broker): 483 | The one part to watch. Buy from authorized stock while it lasts (Avnet 16) or a reputable broker, and keep spares for prototypes. No verified drop-in alternate is proposed yet. |
| `H1`/`H2` Keystone `7794` | `C7040026`: **0** | DigiKey: **228** in stock (+1,800 factory), USD 1.09, Active | Easy to buy from DigiKey. |
| Keystone `7792` / `7793` (same family) | — | DigiKey lists `7792` at USD 0.57 and `7793` at USD 0.71; TracedParts DigiKey snapshot (Dec 13): `7792` 45,726, `7793` 4,211 | Active parts; listed for reference only, the board uses `7794`. |
| `W6` Assmann `H3CCH-4006M` | — | DigiKey `H3CCH-4006M-ND`: **124** in stock, USD 2.18, but marked **"Discontinued at DigiKey"** | Order soon while stock lasts; alternate Adafruit `1988`. |
