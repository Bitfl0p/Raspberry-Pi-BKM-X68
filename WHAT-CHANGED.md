# usbmove copy — what changed

This folder is a copy of the a2fe503d main board. The live main board, the face-down variant, and every existing lock were left untouched. This is not a fab-ready board.

## Step 1 — USB-C moved to the rear edge; output BNCs removed

### Placement options (rear / left edge at x = 51.54)

With the four input BNCs, SW1/SW2 and H1/H2 left in place, the back-edge gaps (silk plus 0.5 mm stroke) were:

- J1–J2 24.750 mm
- J2–J3 24.722 mm
- J3–J4 24.748 mm
- J4–SW2 32.214 mm

The GCT USB4105 footprint is about 9.6 mm wide, so it fits in any of those gaps. The J13 (old PR/R OUT) corridor is blocked by dense PR_R_IN copper. The J16 corridor hits DPI routing. The J17 slot hits H5, the Pi / J32 area and DPI at y ≈ 200–206. The old J15 (Y/G OUT) slot at y ≈ 126.6 is the only corridor that is clear inboard and can T-join the existing 1.5 mm PI_5V spine (B.Cu, x = 110.6) and PI_GND spine (B.Cu, x = 104.5).

J1–J4 were not moved. That wait is for later.

### Chosen seat

J25 is at (55.215, 126.63), rotation 270°, face flush with the rear edge at x = 51.54 (3.675 mm inset, same as the footprint's front fab line).

Oversight suggested rotation 90°. In KiCad 5 (Y-down) that points the receptacle inboard. Rotation 270° maps the footprint's local +Y (the face) to board −X, which is the correct orientation. Do not use rotation 90° for this edge.

The three front silk lines that used to run 0.225 mm past the old top edge (local y = 3.9) were clipped to local y = 3.675 before the move, so after rotation they sit on x = 51.54, y = 121.93–131.33, not past the edge.

R91 and R92 moved with the jack, to (65.0, 125.38) and (65.0, 128.38), still 5.1 kΩ Rd from CC1/CC2 to PI_GND, on the CC pad rows so the CC traces stay east-only and clear the 5 V / GND pad pitch.

### Output BNCs

A short note was written in OUTPUT-BNCS.md before anything was deleted.

Removed:

- J13 PR/R OUT, net Net-(J13-Pad1), only went to SW3 pin 3
- J15 Y/G OUT, net Net-(J15-Pad1), only went to SW4 pin 3
- J16 PB/B OUT, net Net-(J16-Pad1), only went to SW5 pin 3
- J17 EXT. SYNC OUT, net Net-(J17-Pad1), only went to SW6 pin 3
- the 15 F.Cu 0.5 mm loop-through segments and the four "PR/R OUT", "Y/G OUT", "PB/B OUT", "EXT. SYNC OUT" silk labels

These were passive loop-throughs. There were no buffers on them (U15, U2 and U1 are not on those nets).

Kept, because they are shared with the input / termination path:

- input BNCs J1–J4
- termination switches SW3–SW6 and 75 Ω R1–R4 (switch pin 3 is now open)
- clamp diodes D1–D8
- the "UP = 75R TERM / DOWN = PASSTHROUGH" silk and the input labels

Without the output BNCs the BVM can no longer loop the four analogue inputs out to another device. Leave the switches in the 75 Ω (up) position unless a later change says otherwise.

### Power and CC (step 1 only)

PI_5V and PI_GND were rerouted from the new J25 to the existing trunks at 1.5 mm where that width fits.

The USB-C power and ground fingers, and the first millimetres of escape, stay 0.6 mm because the 5 V / GND / CC pads are only 0.8–1.15 mm apart and a 1.5 mm trace cannot sit on that pad row. 1.5 mm starts after the jog at x = 61.5. Shield-to-GND ties next to the 5 V pads are 0.4 mm for the same reason; the four shield pads themselves are tied at 0.8 mm. The resistor ground ties are 0.5 mm on F.Cu into a via column at x = 93, then 1.5 mm (0.8 mm on the two resistor-row vias) on B.Cu to the PI_GND spine at x = 104.5, y = 121.0 and 132.26. PI_5V uses a four-via cluster on the north rail at x = 106.5 / 107.8, y = 122.3 / 123.2, then 1.5 mm on B.Cu to the spine at (110.6, 123.2).

The top-edge 2.5 mm PI_GND trunk and the J26 / spine copper were left in place.

This step still uses plain 5.1 kΩ Rd on CC1 and CC2. That only advertises a default 5 V sink at up to 3 A. A Pi 5 wants 5 A over USB Power Delivery. Do not treat this step as a 5 A path.

### Checks (step 1)

Unconnected pads: 0. Work-region clearance (x = 50–115, y = 110–145, 0.2 mm rule, excluding same-footprint pad-to-pad) had no shorts and no tight gaps. Board-wide, the only remaining shapely shorts outside that exclusion are the long-standing U15 pad / neighbouring-track set; none involve J25, R91 or R92. Hole check: only the J25 NPTH pegs sit closer than 0.3 mm to the connector's own pads (about 0.175 mm to the GND pads, 0.210 mm to the 5 V pads), which was already accepted on this footprint. pincheck: only the known J32 face-down fail (the mount is not decided).

KiCad 5.1.12 DRC, both default and all-errors: 77 pad-too-close (ErrType 19) — U15 67, U1 8, J25 2 (the two NPTH pegs vs the nearest GND pads). That is one fewer J25 pad-to-pad than the 78 on a2fe503d (which had three J25 pairs). 0 unconnected pads. No clearance, width or other error types in either mode.

Gerbers are in usbmove/gerbers-kicad5 (aux origin off). Spot-check: new J25 pads and the 1.5 mm T-joins at (104.5, 121.0), (104.5, 132.26) and (110.6, 123.2) are present; R91/R92 pads are present; J25 front silk sits on x = 51.54 at y = 121.93 and 131.33, not past the edge; the four output-BNC PTH holes and the four OUT silk labels are gone; the old top-edge J25 PTH is gone. Lock: usbmove/_lock_5895c352.kicad_pcb (sha 5895c352530f79772a6340e81946c85d1eec7930dd602e704c10bdac300bcef3).

The board is not fab-ready.

## Step 2+3 — PD sink, 5 A-width rails, packed J1–J4, HDMI keepout

Locked as usbmove/_lock_65f9362b.kicad_pcb (sha 65f9362b336adc66c1eb89b58a14d9ac7506d8b827b5eec031f817fefbc7c8da). Promoted only to usbmove/bkm-68x-simple.kicad_pcb. The live main board (a2fe503d), the face-down variant, usbmove/_lock_5895c352 and every earlier lock were left untouched. This is still not a fab-ready board.

### STUSB4500 PD sink

U24 is STUSB4500QTR (QFN-24, 4×4 mm, exposed pad). It is a standalone PD sink. Dead-battery pins CC1DB and CC2DB are tied to CC1 and CC2; there is no external 5.1 kΩ Rd (R91 and R92 from step 1 were removed). J33 is a 4-pin I2C / 3.3 V / GND header for NVM programming.

The QFN-24 land on this board was measured against ST DS13102 Figure 10 / Table 17 (same package as STUSB4500): pads 0.25×0.60 mm, 0.50 mm pitch, pad centres 1.90 mm from the origin (outer 4.4 mm), along-side positions ±1.25 / 0.75 / 0.25 mm, exposed pad 2.70 mm (typ; allowed 2.55–2.80). Four PI_GND vias sit at (±0.65, ±0.65) mm, 0.6 mm diameter / 0.3 mm drill, inside the exposed pad (±1.35 mm). They were pulled in from (±0.8, ±0.8) so a 0.6 mm via (the board minimum) stays inside the pad.

The factory NVM image is not a 5 V / 5 A sink. The part has to be programmed over I2C (J33) for that profile. A 5 A-capable USB-C source and a 5 A-rated cable are also required. This step does not by itself make the card a 5 A path.

U24 sits at (88.0, 121.0), east of the J4 / D8 cluster and north of the 2.8 mm rails, with J33 at (102.5, 114.0) and the nearby passives C102–C105, R98–R102, R100.

### 2.8 mm power rails

PI_5V and PI_GND from J25 were respaced and widened to 2.8 mm where the geometry allows (IPC-2221 estimate for 1 oz, 5 A, 10 °C, on the assumption of 1 oz copper). F.Cu PI_GND runs at y = 129.80, F.Cu PI_5V at y = 143.00, starting at x = 64.5, with a F.Cu 2.8 mm join at x = 107 from the south 5 V rail up to the north 5 V path. Opposite-net 2.8 mm copper is not stacked with vias between them. J25 pad-row escapes stay 0.6 mm for the first segment (south 5 V is orthogonal at y = 138.40 to x = 62.8) because the 5 V / GND / CC pads are too close for a 2.8 mm (or even 0.8 mm) first segment.

Four segments were widened to 2.8 mm. 178 others were left narrower and listed in usbmove/step23_necks.txt. The ones that could not take 2.8 mm are: the J32 pin field (widening shorts DPI), the top-edge J26 2.5 mm trunk pair (centres are only about 2.66 mm apart), and various 0.2–0.25 mm escapes and ties.

### J1–J4 repack and input path

The four input BNCs were moved to x = 59.44, y = 60, 77, 94, 111 (17.0 mm pitch), still on the rear edge, rotation unchanged. SW3–SW6, R1–R4 and D1–D8 moved with their BNC clusters. +5VA was rebuilt onto the new diode pads and joined to the existing trunk. Mid-board IN copper west of the AC caps was deleted and redrawn as staggered 0.5 mm runs that go south of each switch’s east pad row (PR_R at y = 64.00, Y_G at 78.30, PB_B at 95.28, EXT_SYNC at 110.00) so they do not run through SW pad 5 or 6, then via x = 146 / 144 / 142 / 140 to the existing cap pads. B.Cu east feeds into U20 were kept. The leftover output nets on SW3–SW6 pin 3 are single-pad and expected.

### J25 and HDMI keepout

J25 is at (55.215, 136.00), rotation 270°, face flush at x = 51.54 (same inset as step 1; it moved south from y = 126.63 to clear the packed J4 at y = 111 and to leave room for the HDMI keepout).

HDMI is digital only, with no analog conversion, and goes directly from the Pi 5 micro-HDMI (Type D) port to the faceplate Type A jack on a panel-mount cable. There is no HDMI copper and no transmitter chip on the card. The HDMI keepout (x = 51.54–91.54, y = 146.50–182.00, centre y = 164.25, screw pitch 29.0 mm, labelled “HDMI PANEL KEEPOUT”) stays empty of copper. Cutout geometry is taken from Delock 91194 (Type A F–F coupler, citation only) and Farsince FSP1003 (Type D male to Type A female panel cable, 29 ± 1 mm, M3). The FSP1003 0.2 m stock length is the tight minimum for both Pi 5 mounting styles (ports face east). A 300 mm cable is recommended so there is a service loop in either orientation; that cable and its M3 screws/nuts are listed as off-board rows in bom/BOM.csv only.

### Faceplate

usbmove/faceplate/ already matches these final seats (J1–J4 at 59.44 / 60, 77, 94, 111; USB-C slot at board Y 136; HDMI cutout centred at 164.25 with Ø 3.3 mm screws at 149.75 and 178.75). Nothing in those seats moved after the plate was written, so the plate was not regenerated. The 2021 front-plate drawing was not found; this plate is derived from the card edge and H1/H2. The 2021 faceplate no longer matches this rear edge. Outline 233.5 × 22.0 mm, thickness assumed 1.6 mm. BNC D-holes Ø 12.9 with a 5.06 mm flat.

### Checks (step 2+3)

Unconnected pads: 0. Work-region shapely clearance (about x = 50–160, y = 45–200, 0.2 mm rule, excluding same-footprint pad-to-pad): 0 shorts and 0 tight gaps on the locked board. Input nets PR_R_IN, Y_G_IN, PB_B_IN and EXT_SYNC_IN are each one island, as are PI_5V, the CC nets and the STUSB signal nets. pincheck: only the known J32 face-down fail (the mount is not decided).

KiCad 5.1.12 DRC, both default and all-errors: 77 pad-too-close (ErrType 19) — U15 67, U1 8, J25 2 (the two NPTH pegs vs the nearest GND pads). Same set and count as step 1. 0 unconnected pads. No clearance, via-size, width or other error types in either mode.

Gerbers are in usbmove/gerbers-kicad5, plotted with KiCad 5.1.12 (aux origin off). Spot-check: J25 pads at the new y (132.80 / 133.60 / 134.75 / 137.75 / 138.40 / 139.20), U24 exposed pad at (88, 121), J33 at (102.5, 114), R98 / R99 / C104 / C105 pads, 2.8 mm rail ends at y = 129.80 and 143.00 and the x = 107 join, B.Cu stitch at (104.5, 127.50), J1–J4 PTH at x = 64.52 and the D-hole pairs on x = 59.44, J25 NPTH pegs at (57.82, 133.11) and (57.82, 138.89), J25 front silk on x = 51.54 at y ≈ 131.3–140.7 (not past the edge), HDMI keepout silk in the reserved box, Edge_Cuts still at x = 51.54 and 281.94, old top-edge J25 PTH and the four output-BNC holes / OUT silk still gone. BNC body silk still extends west of the board edge (the connectors sit through the panel); that is unchanged in kind from earlier steps.

The STUSB4500 / passives were not written into BOM.csv or jlc-BOM.csv.

The board is not fab-ready.

## J33 footprint name and BOM (11 Nov 2026)

J33's footprint *name* was PinHeader_1x03 even though the part has 4 pads. Only that name field was changed to PinHeader_1x04_P2.54mm_Vertical. Pads, position and copper were not changed. Saved with a KiCad 5.1.12 ZONE_FILLER refill. Track, pad and zone copper match _lock_65f9362b, so gerbers were not replotted.

New lock: usbmove/_lock_1f96ef77.kicad_pcb (sha 1f96ef77ed9dbdf6636167de1dc5a5f4f4cda8b6d6ffbd8fc76451911adb3aef). Promoted only to usbmove/bkm-68x-simple.kicad_pcb. The previous usbmove lock _lock_65f9362b and the live main (a2fe503d) were left untouched.

The parts list in bom/ now tracks this usbmove lineage (see bom/BOM-NOTES.md). Output BNCs J13/J15/J16/J17 and Rd resistors R91/R92 were removed from BOM.csv, jlc-BOM.csv and jlc-CPL.csv. The STUSB4500 PD-sink parts were added with LCSC numbers and JLC stock checked on 11 Nov 2026. Pre-usbmove copies are in bom/_backup_20261111_pre-usbmove/. The TBD proposals were not applied.

The board is not fab-ready.


## VBUS load switch and 5 A path (11 Nov 2026)

Worked from usbmove/_lock_1f96ef77. Locked as usbmove/_lock_9dbb59b7.kicad_pcb (sha 9dbb59b7c5d6fcee9360661de6b5efe7b3703f5b157839dff89a9bcf41a59740). Promoted only to usbmove/bkm-68x-simple.kicad_pcb. The previous usbmove locks (_lock_1f96ef77, _lock_65f9362b, _lock_5895c352) and the live main board (a2fe503d) were left untouched. This is still not a fab-ready board.

### Load switch

A P-channel load switch now sits between J25 VBUS and PI_5V, following the STUSB4500 datasheet / EVAL arrangement (PMOS, 100 kΩ source-to-gate, 1 kΩ series from VBUS_EN_SNK to the gate). U24 pin 16 (open-drain, active low) drives the gate. PI_5V only sees VBUS after a PD or 5 V contract. U24 pin 24 (VDD) and the VBUS sense / CC-side caps stay on the pre-switch net J25_VBUS so the controller can negotiate before the FET turns on.

Parts, JLC-stocked, added to bom/BOM.csv, jlc-BOM.csv and jlc-CPL.csv (prices and stock are qty-1 USD, checked 11 Nov 2026, America/New_York):

- Q2 AO4407C, LCSC C469397, stock 29418, $0.1498, SOIC-8 at (71.5, 138.5) rotation 0 (source pads 1–3 on J25_VBUS, gate pad 4, drain pads 5–8 on PI_5V)
- R103 1 kΩ, LCSC C17513, stock 40199389, $0.0035 Basic, 0805 at (64.2, 132.40) rotation 0, series from VBUS_EN_SNK to the gate
- R104 100 kΩ, LCSC C149504, stock 2533768, $0.0059 Basic, 0805 at (68.8, 132.40) rotation 0, source-to-gate pull-up

CPL Mid Y is −board Y; rotation is the KiCad orientation (0°). Silk near the FET: "Program U24 NVM (5V/5A)" / "before connecting Pi". The factory NVM image is still not a 5 V / 5 A sink; J33 must be used to program that profile, and the programmer still supplies STUSB_3V3. J33 silk is "1 GND, 2 3V3 (from programmer), 3 SCL, 4 SDA". U24's footprint name is QFN-24-1EP_4x4mm_P0.5mm_EP2.70x2.70mm, with a real courtyard.

### 5 A-width path

J25 pad-row VBUS and GND escapes stay 0.6 mm on F.Cu because the 5 V / GND / CC pads are only 0.8 mm apart; a wider first segment will not fit. After the pad row, the two VBUS pairs join on F.Cu and B.Cu with vias (south jog at x=62.8, then 2.0 mm at y=136.0; north B.Cu 2.0 mm at y=134.5) into a 2.8 mm F+B bus through Q2 (source at x=69.025, drain at x=73.975) onto the existing 2.8 mm F.Cu PI_5V rail at y=143 and the B.Cu spine at x=110.6. GND uses the 2.8 mm F.Cu rail at y=129.80 (north) and the 2.8 mm B.Cu rail at y=143 (south, stubbed from the 0.6 mm rise at x=61 to the 2.8 mm start at x=62.5) into the B.Cu spine at x=104.5. The HDMI keepout still has no copper. J32, the HDMI keepout, J1–J4, DPI, and U20/U22/U23 were not moved.

Measured minimum effective width (1 oz, IPC-2221 external, 10 °C rise), counting parallel layers where they overlap:

- At the J25 pad row: 0.6 mm F.Cu on each VBUS pair and each GND pair (about 1.65 A per escape; the two VBUS pairs run in parallel, as do the two GND pairs).
- After x ≈ 62.5, on the VBUS join to Q2: 2.0–2.8 mm on F+B (effective about 3.5–5.6 mm, about 5.9–8.3 A) except the short south riser at x=62.8, which is 0.6 mm F + 0.6 mm B (1.2 mm, about 2.73 A) before it widens at y=136.0.
- Q2 drain onto the y=143 rail and along the 2.8 mm F.Cu rail / B.Cu spine: 2.8 mm, two layers where they overlap (about 5.05 A per layer).
- The B.Cu PI_5V spine at x=110.6 necks to 1.5 mm from y=144.7 to clear H3 (measured 1.48 mm, about 3.18 A) before the J32 box.
- The B.Cu PI_GND spine at x=104.5 stays 1.5 mm through the J33 row (y=111–124); 2.8 mm otherwise.
- Inside the J32 pin field the previous 1.5 mm and 0.2 mm necks are unchanged (widening would short DPI).

Via count on the path (0.6 mm / 0.3 mm drill): 10 on J25_VBUS between J25 and Q2; 24 on PI_5V along the rails and spine up to the J32 box; 26 on PI_GND along the escapes, rails and spine up to the J32 box. A single 0.3 mm via is about 0.9 A (IPC-2221 internal, 10 °C, 25 µm plating) to about 1.8 A if treated as external.

### Checks

Unconnected pads (KiCad 5.1.12): 0. Work-region shapely clearance (about x=50–160, y=45–200, 0.2 mm rule, excluding same-footprint pad-to-pad and the long-standing J32 overlaps): 0 new shorts and 0 new tight gaps. HDMI keepout: 0 copper. Copper-overlap islands (vias and through-hole pads linking F and B): J25_VBUS, PI_5V, PI_GND, VBUS_EN_SNK, VBUS_GATE, both CC nets, the STUSB signal nets and the four input nets are each one pad group. Hole check: only the known J25 NPTH pegs vs that connector's own GND pads (0.175 mm) and a pre-existing via vs C44 on the lock board (0.261 mm). pincheck: only the known J32 face-down fail (the mount is not decided).

KiCad 5.1.12 DRC, both default and all-errors, with no zone refill and no save from the GUI: 77 pad-too-close (ErrType 19) — U15 67, U1 8, J25 2 (the two NPTH pegs vs the nearest GND pads). Same set and count as _lock_1f96ef77 / _lock_65f9362b. 0 unconnected pads. No new error types.

Gerbers were replotted into usbmove/gerbers-kicad5 with KiCad 5.1.12 (aux origin off). Spot-check: J25 VBUS/GND/CC pads at the existing y, Q2 drain T-junction at (73.975, 143.0), source/drain vias at (69.025, 138.5) and (73.975, 138.5), enable vias at (94.50, 121.10) and (61.85, 132.20), south GND stub at (62.5, 143.0), 2.8 mm spine ends, J25 NPTH pegs, old top-edge J25 PTH and the four output-BNC holes / OUT silk still gone.

The board is not fab-ready.


## J34 Pi power connector, OVP, and 5 A path to J34 (11 Nov 2026)

Worked from usbmove/_lock_9dbb59b7, folding in the Card Oversight audit of that lock. Locked as usbmove/_lock_3475cf1a.kicad_pcb (sha 3475cf1a3f79eb0f4846e7d51d264ed49d7c1d8c5dcb8502c074233b9f0c2ed3). Promoted only to usbmove/bkm-68x-simple.kicad_pcb. Previous usbmove locks (_lock_9dbb59b7, _lock_1f96ef77, _lock_65f9362b, _lock_5895c352) and the live main board (a2fe503d) were left untouched. This is still not a fab-ready board.

Mariel decided the Pi gets 5 V through a separate pair of heavier wires, and that J32 carries signals and GND only (the interconnect — ribbon, direct mount, or stacking header — is not decided).

### J34

J34 is a JST B2P-VH(LF)(SN), LCSC C160315, 10 A, 3.96 mm pitch, through-hole, JLC Extended, stock 220761, qty-1 USD $0.0515 on 11 Nov 2026 America/New_York. Pin 1 is at (96.0, 150.0), rotation 0, on PI_5V; pin 2 is at (99.96, 150.0) on PI_GND. Silk: "5V 5A to Pi". The courtyard sits east of the HDMI keepout (about 2 mm gap), south of the y=143 rails, and clear of J32, H3, the faceplate, and J1–J4. PTH vias on this connector start south of y=144.4 so they do not short the stacked opposite-net rails at y=143.

J32 pins 2 and 4 are now no-net (copper to them was removed). The eight J32 GND pins and every signal were kept. Card loads (U22, U20, J26, C93–C100) stay on the PI_5V rail via a 0.5 mm B.Cu bypass at (110.6, 150.6)–(113.5, 150.6)–(113.5, 154.213). The H3 PI_5V spine, the J33 spine and the J32.6 tie are not on the 5 A path to J34, so they were not widened to 2.8 mm.

### Overvoltage cut-off on Q2

Silk alone is not accepted as protection: the factory STUSB4500 NVM still allows 15/20 V. A 5.6 V zener plus NPN sense plus PNP gate-to-source clamp was added on J25_VBUS / VBUS_GATE. Trip is about Vz + Vbe ≈ 6.25 V (BZT52C5V6 typ 5.6 V at 5 mA, plus one Vbe). An NPN emitter-follower cannot pull the gate up to a 15–20 V source, so the PNP (Q4) does the clamp.

Parts, JLC-stocked, added to bom/BOM.csv, jlc-BOM.csv and jlc-CPL.csv (qty-1 USD, 11 Nov 2026, America/New_York):

- D15 BZT52C5V6, LCSC C2119, expand, stock 48568, $0.0216, SOD-123 at (77.0, 134.2)
- Q3 MMBT3904, LCSC C20526, Basic, stock 4300146, $0.0103, SOT-23 at (82.2, 134.2) (pin 1=B, 2=E, 3=C)
- Q4 MMBT3906, LCSC C2143, expand, stock 154635, $0.0115, SOT-23 at (82.2, 137.6)
- R105 10 kΩ, LCSC C17414, Basic, $0.0034, 0805 at (77.5, 137.6)
- R106 4.7 kΩ, LCSC C17673, Basic, $0.0033, 0805 at (86.5, 134.2)
- R107 100 kΩ, LCSC C149504, Basic, $0.0059, 0805 at (90.0, 137.6)

The NVM silk now reads "PROGRAM U24 WITH 5 V-ONLY (NON-PD) SOURCE". J33's silk box was closed past pin 4 (to about y=122.8). U24 has a silk outline and a pin-1 mark. U24's BOM footprint prefix was changed to match the board (the board FPID has an empty library nickname; the name is QFN-24-1EP_4x4mm_P0.5mm_EP2.70x2.70mm).

### 5 A copper (J25 → Q2 → J34, and the GND return)

J25 pad-row escapes stay 0.6 mm for x≤59.6 (0.8 mm pitch). After the pad row: VBUS north is 1.4 mm on F.Cu with a via onto a 1.4 mm B.Cu jog, then 2.0 mm into the 2.8 mm bus; VBUS south is 1.4 mm F+B (starting at x=61.3 to clear CC2) into a 2.0 mm F+B riser at x=62.8, with the via at (62.8, 138.4) so the B.Cu riser is live. GND south is 0.6 mm through the pad row, then a 1.2 mm rise into a 2.0 mm F+B rail at y=140.8 with four or more vias. GND north is 0.6 mm at the pad-row tee, then 1.2 mm and a 1.5 mm join into the 2.8 mm rail. The old dead PI_5V B.Cu stub at y=129.8 is now a 2.8 mm PI_GND rail (F.Cu is 2.8 mm to x=98.5, then 0.8 mm to the via at 99.5 so it keeps 0.2 mm to the 2.8 mm PI_5V at x=101.5). The 5 A path itself uses the y=143 rails and the 2.8 mm drops to J34 (F+B from y=146.6, six vias per polarity). The dead F.Cu PI_5V stub at y=143, x=64.5–73.975, and the duplicate via at (99.5, 127.5), were removed.

Via count is reported as a net difference versus _lock_9dbb59b7 only: 299 → 341, net +42 (PI_GND +21, PI_5V +11, J25_VBUS +8, VBUS_GATE +2). Layer changes on the 2.8 mm source/drain and on the J34 drops have six or more vias; the south VBUS riser has four at x=62.8.

### Resistance-network calc at 5 A (1 oz, ρ = 1.70×10⁻⁸ Ω·m, IPC-2221 external 10 °C)

USB4105 is rated 5.00 A collective VBUS (6.25 A collective GND). Loop resistance J25 → Q2 → J34 and the GND return is about 29 mΩ typ (Q2 14.7 mΩ typ) and about 33 mΩ at Q2 max 18.5 mΩ, so about 0.14–0.16 V and 0.72–0.82 W at 5 A. After the pad row, the 1.4 / 2.0 / 2.8 mm segments (including F-only 2.8 mm on y=143) are at or under 10 °C at the current they carry. The 0.6 mm pad-row escapes cannot be widened (0.8 mm pitch). At the resistive split (~2.2 A north / ~2.8 A south on VBUS; ~2.4–2.6 A on each GND pair) those 0.6 mm segments are the hottest: about 19–34 °C on the VBUS pad-row traces and about 24–27 °C on the GND pad-row traces (IPC-2221 1 oz external, 10 °C formula; 0.6 mm is only about 1.65 A at 10 °C). That limit is the connector footprint, not the 2.8 mm spine.

### Q2 heat check

AO4407C official datasheet, Rds(on) typ 14.7 / max 18.5 mΩ at Vgs=−4.5 V, Id=−10 A. With the source at about 5 V and the gate pulled to GND through R103 when enabled, Vgs is about −5 V, so those figures apply. At 5 A: typ 73.5 mV / 0.368 W, max 92.5 mV / 0.463 W — under the 0.1 V / 0.5 W target. Datasheet RθJA of 75 °C/W is on 1 in² of 2 oz copper and is optimistic for this 1 oz, 2.8 mm layout; junction rise will be higher than 0.463×75 ≈ 35 °C if the board is treated as small 1 oz copper. No FET swap in this pass.

Q2 pin 1 is at the north-west pad at KiCad rotation 0. jlc-CPL Mid Y is −board Y and Rotation is 0, which matches this project's convention and the usual JLC SOIC-8 (pin 1 upper-left at rotation 0).

### Off-board cable (BOM.csv only, not jlc-BOM/CPL)

No ready-made VH-to-USB-C 5 A lead was found. The Pi end is a kit: official JST VHR-2N-BK housing (C595405, stock 23394, $0.0514), two SVH-21T-P1.1 crimps (C160349, AWG 18–22, $0.0262 each), and a Nadadora USB-C 5 A 20 AWG 1 ft pigtail, Amazon B0H6S57YNL, $3.99 in stock 11 Nov 2026 America/New_York (https://www.amazon.com/USB-C-Power-Pigtail-20AWG-Repair/dp/B0H6S57YNL). Many two-pin pigtails are sink-wired (Rd on CC). The plug into the Pi must present as a source (Rp ≈ 10 kΩ from each CC to VBUS for a 3 A advertisement). A Pi 5 still needs `usb_max_current_enable=1` to draw 5 A from a non-PD source, because Rp only advertises up to 3 A. 20 AWG at 0.3 m is acceptable (loop drop about 0.1 V).

### Checks

Unconnected pads (KiCad 5.1.12): 0. Shapely shorts versus _lock_9dbb59b7: 0 new hard shorts (83 inherited, same as the lock; U15/U13/U1). Work-region clearance: no new gaps under 0.2 mm except the long-standing J25 pad-row 0.200 mm pairs. HDMI keepout: 0 copper. pincheck: J32.2 and J32.4 are now expected no-net; U22 is still on PI_5V; the only fail is the known J32 face-down geometry (the mount is not decided).

KiCad 5.1.12 DRC, both default and all-errors, with no zone refill and no save from the GUI: 77 pad-too-close (ErrType 19) — U15 67, U1 8, J25 2 (the two NPTH pegs vs the nearest GND pads). Same set and count as _lock_9dbb59b7. 0 unconnected pads. No new error types.

Gerbers were replotted into usbmove/gerbers-kicad5 with KiCad 5.1.12 (aux origin off). Spot-check: J25 VBUS/GND/CC pads at the existing y, J34 1.7 mm PTH at (96.0, 150.0) and (99.96, 150.0), Q2 drain via at (73.975, 138.5), south VBUS via at (62.8, 138.4), 2.8 mm rail ends at y=129.80 and 143.00, silk strokes at the J34 "5V 5A to Pi" site, the new NVM wording, the U24 outline and the closed J33 box, J25 NPTH pegs, old top-edge J25 PTH and the four output-BNC holes / OUT silk still gone.

The board is not fab-ready.

## Oversight fix on _lock_3475cf1a: defined OVP, R103=10k, vias, trunk, silk (11 Nov 2026)

Worked from usbmove/_lock_3475cf1a in KiCad 5.1.12 only (one ZONE_FILLER save). Live main a2fe503d and every existing lock were left untouched.

### Earlier undeclared copper (on 3475cf1a, declared here)

These were already on _lock_3475cf1a and were not written into the previous WHAT-CHANGED section:

- The CC1 via was moved to (60.2, 135.55).
- The CC2 via was moved to (61.0, 136.8).
- The PI_GND via at (61.0, 139.2) was removed so the south VBUS 1.4 mm cap could widen.
- The PI_5V B.Cu rail at y=129.8 was converted to PI_GND (the F.Cu 2.8 mm at that y was already GND on part of the run).

### OVP (replaces D15 zener + Q3 NPN)

The zener/NPN trip was unbounded. It is replaced by an onsemi TLV431CSN1T1G (U25, LCSC C894747, SOT-23-3 SN1, pin 1=REF, 2=anode, 3=cathode) in the old Q3 seat at (82.2, 134.2) rot 0, a 1% 75 kΩ / 20 kΩ divider (R105 / R108), and diode hysteresis (D15 = 1N4148W, C81598 Basic, anode on VBUS_GATE, cathode through R109 430 kΩ into REF) so the hysteresis only injects when the clamp is on. Q4, R106 4.7 kΩ and R107 100 kΩ are unchanged: U25's cathode pulls Q4's base down and Q4 clamps Q2 G–S.

Rising trip typ 5.89 V (in the 5.8–6.0 V window). Release typ 5.29 V. Worst-case over U25 Vref 1.228–1.252 V (−40 to 85 °C), 1% resistors, Iref 0–0.38 µA, Vka effect, and Vce 0.05–0.30 V / Vf 0.30–0.65 V:

- Rising trip: 5.71–6.07 V. Minimum 5.71 V is above 5.35 V, so the clamp does not trip at a good 5 V rail.
- Release: 5.12–5.50 V.
- Worst-case hysteresis (rising min − falling max) is 0.21 V, which is above the ~0.15 V 5 A cable/copper drop, so Q2 stays out of the linear region.

VKA stays inside the 16 V recommended rating in normal use: below trip, K ≈ VBUS ≤ 6 V; under clamp, K ≈ 2 V.

### R103 = 10 kΩ and 20 V dissipation

R103 is now 10 kΩ (C17414). At 5.0 V with R104 = 100 kΩ and U24.16 at 0 V, Vgs ≈ −4.55 V, so the AO4407C −4.5 V Rds figures still apply: typ 14.7 / max 18.5 mΩ, typ 73.5 mV / 0.368 W and max 92.5 mV / 0.463 W at 5 A. (If U24.16 sits at its VOL of ~0.4 V, Vgs is closer to −4.18 V and Rds may be a little higher than the −4.5 V curve.)

At 20 V under clamp (GATE ≈ VBUS): U24.16 sink ≈ 2.0 mA; R103 40 mW; R104 ≈ 0 (both ends at VBUS); R106 ≈ 63 mW; R107 ≈ 3.7 mW; the 75 kΩ+20 kΩ divider 4.2 mW; R109 under 1 mW. All of those 0805 resistors are 125 mW parts.

### Vias and 2.8 mm trunk

The only F→B transition that was carrying 1.94 A was the via at (62.2, 133.6). Two more 0.6/0.3 vias were added at (61.7, 133.0) and (62.85, 133.8), so that node is three vias at about 0.65 A each. The via at (69.025, 138.5) that was carrying 1.24 A got two neighbours at (69.025, 137.3) and (69.825, 138.5), about 0.41 A each. No via on those nodes is over 1 A.

The 2.8 mm 5 A trunks were widened to 3.2 mm where there was room, with the north edge of the y≈143 rails kept at 141.6 mm so the B.Cu 5 V drain cap still has 0.2 mm to the B.Cu GND rail: F.Cu drain from y=140.5, F.Cu (73.975–96, 143.2), F+B drops to J34, and the B.Cu GND return at y=143.2. IPC-2221 1 oz external at 5 A on 3.2 mm is about 8.5 °C, under the 10 °C mark. The Q2 source 2.8 mm at (69.025, 138.5) was left at 2.8 mm because widening it south would close the 0.2 mm gap to the gate pad. Pad-row 0.6 mm escapes are unchanged.

### Dead stub

The open-ended F.Cu PI_5V run from (101.5, 129.8) to (107.0, 129.8) was deleted. The (107.0, 129.8)–(110.6, 129.8) segment was kept; it is the live stitch between the y=143 drop and the 110.6 spine.

### Silk and CPL

'+' and '−' were added at J34 pin 1 (96.0, 152.7) and pin 2 (99.96, 152.7). U24's old pin-1 tick was removed. The four corner brackets were moved to 0.19 mm from pad copper (was 0.065 mm), and a distinct pin-1 silk circle was added west of pad 1. D15 (1N4148W, SOD-123) stays rotation 0, pin 1 (cathode) west, Mid Y = −134.2; that matches the usual JLC SOD-123 convention. U25 is rotation 0, pin 1 (REF) north-west, Mid Y = −134.2, same SOT-23_Handsoldering seat as Q3.

### J34 rating, pigtail, and Pi config

J34 is rated 7 A with SVH-21T crimps at AWG18 (JST's 10 A figure is for AWG16 / SVH-41T). The kit specifies AWG18 wire. The Nadadora Amazon B0H6S57YNL listing is a sink pigtail (“USB-C side plug into charger or power bank”) and 20 AWG, so it must not be used as-is into the Pi. Use an 18 AWG USB-C male pigtail plus two 10 kΩ 1% from CC1 and CC2 to VBUS (W5), and remove any 5.1 kΩ Rd, so the plug presents Rp and advertises 3 A. The Pi still needs `usb_max_current_enable=1` in config.txt to draw 5 A from a non-PD source.

### Checks

k5rn unconnected 0. Shorts vs _lock_3475cf1a: 83 inherited HARD, 0 new HARD, 0 new SOFT under 0.2 mm. Holes: via drills 0.3 mm × 192 and 0.4 mm × 159, min size 0.6 mm; work-region hole spacing ≥ 0.6 mm; J25 NPTH pegs unchanged. pincheck: only the known J32 face-down fail. HDMI keepout empty. DRC, both default and all-errors, no zone refill and no save from the GUI: 77 pad-too-close (ErrType 19) — U15 67, U1 8, J25 2 — and 0 unconnected, same as the parent lock. Via net +10 vs _lock_3475cf1a (J25_VBUS +4, OVP_REF +3, OVP_HYST +2, PI_GND +1). Locked usbmove/_lock_42272b50 (sha 42272b50a0b98269b832640b4f4a2ea1e9c887119adbe0cfdc0351814667d94f), promoted only to usbmove/bkm-68x-simple.kicad_pcb.

The board is not fab-ready.

## Oversight fix on _lock_42272b50: U25 pinout, start-up lock-out, Rp, silk (11 Nov 2026)

Worked from usbmove/_lock_42272b50 in KiCad 5.1.12 only (one ZONE_FILLER save). Live main a2fe503d and every existing lock were left untouched.

### U25 pinout

The onsemi TLV431 datasheet (Rev. 28, June 2025) was checked directly. SN1 SOT-23-3 (CASE 318) is pin 1=Reference, pin 2=Cathode, pin 3=Anode. (TO-92 is 1=REF, 2=Anode, 3=Cathode; that is not this package.) The previous board had pad 2 on PI_GND and pad 3 on OVP_COL, which would have held Q4 on and Q2 off. Pads were swapped and the copper was rerouted: pad 2 (80.7, 135.15) is OVP_COL to R106, pad 3 (83.7, 134.2) is PI_GND through a new via at (83.7, 133.20). The old GND via at (81.6, 135.25) was removed.

### Start-up lock-out

D15's anode was on VBUS_GATE, so in the pre-contract Hi-Z state (U24.16 floating, R104 holding the gate at VBUS) the hysteresis already pulled REF down and the worst-case turn-on was 5.22–5.55 V. A legal 5.5 V VBUS could trip and stay clamped, and Q2 would never come on after the contract.

The hysteresis now comes from a new net, OVP_CLAMP, that is high only when Q4 is on:

- Q4 collector was disconnected from VBUS_GATE and is now OVP_CLAMP.
- R110 (100 kΩ) pulls OVP_CLAMP to PI_GND when Q4 is off.
- D16 (1N4148W, same as D15) couples OVP_CLAMP to VBUS_GATE: anode on the clamp net, cathode on the gate, so a high clamp can raise the gate, but a high gate in Hi-Z cannot raise the clamp net.
- D15's anode was moved from VBUS_GATE to OVP_CLAMP, still through R109 into REF.

R107 was moved 1.8 mm west to (88.2, 137.6) so the clamp column could pass between Q4 and R107. D16 sits at (90.6, 134.2) rot 180; R110 at (91.8, 139.85).

Worst-case over U25 Vref 1.228–1.252 V (−40 to 85 °C), 1% resistors, Iref 0–0.38 µA, dVka 0 to −1.5 mV/V, and, when clamped, Vce 0.05–0.30 V / Vf 0.30–0.65 V:

| State | Hysteresis | Trip or release | Notes |
| --- | --- | --- | --- |
| Pre-contract (U24.16 Hi-Z, GATE at VBUS, OVP_CLAMP low) | off | rising typ 5.888 V, WC 5.710–6.071 V | Will not trip at any VBUS up to 5.5 V (min 5.710 V). |
| Contract (U24.16 low, Q2 on, OVP_CLAMP low) | off | same rising typ 5.888 V, WC 5.710–6.071 V | Trips at ≤6.071 V, which is ≤6.1 V. |
| Clamped (Q4 on, OVP_CLAMP ≈ VBUS, D15 injects) | on | release typ 5.30 V, WC 5.119–5.496 V | Worst-case hysteresis (rise min − fall max) is 0.214 V, above the ~0.15 V 5 A drop, so Q2 stays out of the linear region. |

### Rp / pigtail

A USB-C plug has one CC pin (A5). W5 is now one 10 kΩ Rp from VBUS to that CC only; the other CC/VCONN (B5) is left open. The Maixbomr B0H1XFWZ32 listing was checked and is an 18 AWG 2-pin pigtail with no CC wire, so it was removed. The pigtail specified is the ELNONE 6-wire USB-C male, Amazon B0CGVNG7Y4 (https://www.amazon.com/ELNONE-Type-C-Pigtail-Wires-Charge/dp/B0CGVNG7Y4), USD 7.99 for two 1 ft leads, in stock on 11 Nov 2026 America/New_York. The listing (verified this turn) brings out CC1 (yellow) and CC2 (blue), rates the cable at 5 A, and calls VBUS/GND 20 AWG. Use one 10 kΩ on the A5 CC wire and AWG18 for the J34 / SVH-21T run. `usb_max_current_enable=1` is still required on the Pi.

### Minor items

- The via at (69.025, 137.3) was moved to (69.025, 137.23). Copper gap to Q2 pad 2 is 0.035 mm (same net); mask web to the drill is 0.185 mm.
- The U24 pin-1 silk circle was moved west to (85.38, 119.75). Outer edge to pad 1 copper is 0.165 mm.
- Board footprint fields were brought in line with jlc-BOM: R104 and R107 are 100 kΩ / C149504 / 0805W8F1003T5E; R106 is 4.7 kΩ / C17673 / 0805W8F4701T5E; Q4 is MMBT3906 / C2143; Q2 is AO4407C / C469397.
- R105 was already at (77.2, 137.6) on _lock_42272b50, 0.3 mm west of the earlier (77.5, 137.6) seat. That move was not declared in the previous WHAT-CHANGED section and is declared here.

### Pin-function check (datasheets, this turn)

- U25 TLV431CSN1T1G, onsemi SN1 SOT-23-3: 1=REF, 2=Cathode, 3=Anode. Board: 1=OVP_REF, 2=OVP_COL, 3=PI_GND. PASS.
- Q2 AO4407C, AOS SO-8 top view: 1–3=Source, 4=Gate, 5–8=Drain. Board: 1–3=J25_VBUS, 4=VBUS_GATE, 5–8=PI_5V. PASS.
- Q3 is not on the board (replaced by U25). N/A.
- Q4 MMBT3906, onsemi SOT-23 CASE 318 STYLE 6: 1=Base, 2=Emitter, 3=Collector. Board: 1=OVP_PBASE, 2=J25_VBUS, 3=OVP_CLAMP. PASS.
- D15 and D16 1N4148W, C81598 SOD-123: pin 1=Cathode, pin 2=Anode. D15 rot 0: 1 (west)=OVP_HYST, 2 (east)=OVP_CLAMP. D16 rot 180: 1 (east)=VBUS_GATE, 2 (west)=OVP_CLAMP. PASS.

### Checks

k5rn unconnected 0. Shorts vs _lock_42272b50: 83 inherited HARD, 0 new HARD, 0 new SOFT under 0.2 mm. Holes: work-region spacing ≥ 0.6 mm; via drills 0.3 mm × 193 (net +1 vs the parent: the 137.3 via moved to 137.23, the 81.6, 135.25 via was removed, and GND vias were added at 83.7, 133.20 and 92.8, 139.40). pincheck: only the known J32 face-down fail. HDMI keepout empty. DRC, both default and all-errors, no zone refill and no save from the GUI: 77 pad-too-close (ErrType 19) — U15 67, U1 8, J25 2 — and 0 unconnected, same as the parent lock. Locked usbmove/_lock_20e819ab (sha 20e819abcae3e9727c491a56b9b385cd1a909f5d6b4f8f4dc5ee103dc0cc49c5), promoted only to usbmove/bkm-68x-simple.kicad_pcb.

The board is not fab-ready.

## Oversight fix on _lock_20e819ab: OVP_CLAMP short, voltage drop, OVP latch, silk (11 Nov 2026)

Worked from usbmove/_lock_20e819ab in KiCad 5.1.12 only (one ZONE_FILLER save). Live main a2fe503d and every existing lock, including _lock_20e819ab, were left untouched.

The checks reported for _lock_20e819ab did not match that locked file. Card Oversight measured DRC 79 (both modes) and 85 hard shorts (2 new) on the lock: the OVP_CLAMP jog at y=134.2 and the column at x=88.2 overlap R106 pad 2 (OVP_PBASE) by 0.025 mm. From this pass on, every check is run on the exact locked file after the last edit, and the sha of the file that was checked is recorded next to the results.

### OVP_CLAMP / R106 short

The shorting tracks F (88.950, 134.200)–(88.200, 134.200) and F (88.200, 134.200)–(88.200, 138.700) were removed. The clamp now jogs south of R106 pad 2 and then uses the same x=88.20 column between R107's pads:

- F (88.950, 134.200)–(88.950, 135.300)
- F (88.950, 135.300)–(88.200, 135.300)
- F (88.200, 135.300)–(88.200, 138.700)

R106 pad 2 edges are x=86.900–88.100, y=133.500–134.900. The jog at y=135.30 clears the pad south by 0.275 mm (half-width 0.125 mm). The column at x=88.20 clears R106 pad 2, R107 pad 1 (east 87.800) and R107 pad 2 (west 88.600) by 0.275 mm each. No other-net pad is closer than 0.2 mm to the new tracks.

### Voltage at the Pi, lead length, and continuous current limit

The path is J25 (source plug into the card) → board copper and Q2 → J34 VH → wire → USB-C plug into the Pi. The charger cable up to J25 is not included; the source is taken as 5.0 V at J25. Board copper comes from the PDN solve on this layout (5 V copper 5.76 mΩ, Q2 typ 14.7 / max 18.5 mΩ at Vgs ≈ −4.5 V, GND copper 4.35 mΩ). Worst-case copper uses a 70 °C rise (×1.196). USB Type-C LLCR is 40 mΩ max initial per mated contact (plug + receptacle); four VBUS and four GND pins in parallel give a 20 mΩ loop max per connector pair (100 mV at 5 A). Typical is taken as half of that (10 mΩ loop, 50 mV). JST VH is 10 mΩ max initial per contact, 20 mΩ after environmental tests; typical is taken as 5 mΩ per contact. The loop is one VBUS contact plus one GND contact.

The ELNONE B0CGVNG7Y4 listing (rechecked 11 Nov 2026 America/New_York) shows one red 20 AWG VBUS and one black 20 AWG GND, not doubled conductors. The pack is two 1 ft (0.3 m) leads; a second-lead parallel is not assumed. 20 AWG copper is 33.31 mΩ/m at 20 °C; 18 AWG is 20.95 mΩ/m.

The shortest practical lead for the J25→Pi layout is about 10 cm of conductor from the J34 housing to the Pi USB-C plug (J34 sits next to the Pi USB area; 10 cm leaves room to insert the plug and strain-relieve the cable without a taut run). Use AWG18 or heavier (AWG16 is the VH maximum) for the J34 / SVH-21T run. Cut the 20 AWG ELNONE lead down to about 10 cm, or splice AWG18 for most of the run and leave only a short 20 AWG stub at the plug. Do not use the full uncut 0.3 m 20 AWG lead if the Pi input has to stay near 4.75 V.

Recommended hookup, 10 cm AWG18, 5.0 V at J25:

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

At 5 A from a 5.0 V source the Pi input is about 4.705 V typical and 4.522 V worst case, so 5 A does not keep the Pi at ≥4.75 V. The continuous current that does keep the Pi input ≥4.75 V (a 250 mV budget) on this hookup is **4.2 A typical** (250 mV / 59.00 mΩ = 4.24 A, rounded down) and **2.6 A worst case** (250 mV / 95.60 mΩ = 2.62 A, rounded down). If the 0.3 m 20 AWG pigtail is left uncut, add 15.8 mΩ typ / 18.9 mΩ WC to the wire and the limits fall to about 3.3 A typ / 2.2 A WC.

Bring-up: meter the CC wire to the plug's CC pin and confirm there is no internal Rd (the CC pin should be open to GND before W5 is fitted; after W5 it should read about 10 kΩ to VBUS and still open to GND). Then fit the single 10 kΩ Rp (W5) on plug pin A5 only. `usb_max_current_enable=1` is still required on the Pi.

### OVP latch and D16

After an over-voltage event, if VBUS returns to 5.12–5.50 V the clamp can stay on until the cable is re-plugged. The worst-case release band is 5.119–5.496 V, so a still-legal 5 V rail in that window may not release Q2. Dropping VBUS (unplug and re-plug the source) clears the latch.

D16 must not be a Schottky. The isolation from the pre-contract Hi-Z gate to OVP_CLAMP, and the release figures, were computed for a 1N4148W. A Schottky's higher leakage can lift OVP_CLAMP while Q4 is off and pull the trip down into the 5.12–5.50 V band.

### Silk

D16, R106 and R107 reference text was sitting on pads (D16 REF over R107 pad 2, R106 REF over D16 pad 2, R107 REF over R110 pad 1). They were moved off every pad: D16 REF to (93.2, 135.6) horizontal size 1.0; R106 REF to (86.4, 130.4) horizontal size 1.0; R107 REF to (90.8, 135.6) vertical size 0.8.

### Checks

All of the following were run on the exact locked file `usbmove/_lock_ce78ae25.kicad_pcb`, sha `ce78ae2554fa502db19308bb7494c6ca02a25bcf02d5af185afdbc2dfdb1dfc3`, after the last edit (no further board changes after the lock).

- KiCad 5.1.12 DRC, both default and all-errors, no zone refill and no save from the GUI: **77** pad-too-close (ErrType 19) — U15 67, U1 8, J25 2 — and **0 unconnected**. Same set and count as the pre-short parent locks. No ErrType 4 or 13.
- k5rn unconnected: **0**.
- Shorts vs `_lock_a2fe503d` (sha `a2fe503dc8a639229e1ed3e92d12506b9949641d83f83ed3714bef3c83f8bd58`): **83 inherited HARD, 0 new HARD**. The previous OVP_CLAMP × OVP_PBASE pair is gone. Soft records at exactly 0.200 mm are the long-standing J25 pad-row and packed-input rail gaps, not new under-clearance.
- Islands: J25_VBUS, VBUS_GATE, OVP_CLAMP, OVP_PBASE, OVP_COL, OVP_REF, OVP_HYST, J25_CC1 and J25_CC2 are each one pad island. PI_5V and PI_GND unique pad sets are each one island (U22 and the other card loads remain on PI_5V).
- Holes: via drills 0.3 mm × 193 and 0.4 mm × 159, min size 0.6 mm, min annular 0.10 mm, no duplicate vias, via net 0 vs `_lock_20e819ab`. Work-region via centre spacing ≥ 0.6 mm (same 0.6 mm same-net columns as the parent). HDMI keepout empty.
- pincheck: only the known J32 face-down geometry fail (the mount is not decided).
- Gerbers were replotted into `usbmove/gerbers-kicad5` with KiCad 5.1.12 (aux origin off) from the promoted copy of this lock. The F_Cu gerber contains the 135.30 jog and the x=88.20 column from y=135.30, and does not contain the old y=134.2 shorting jog. Net-aware check of F_Cu: no other-net copper overlaps in the fix window; OVP_CLAMP to OVP_PBASE gap is 0.275 mm, OVP_CLAMP to J25_VBUS gap is 0.275 mm; no other net is within 0.2 mm of OVP_CLAMP.

Locked `usbmove/_lock_ce78ae25` (sha `ce78ae2554fa502db19308bb7494c6ca02a25bcf02d5af185afdbc2dfdb1dfc3`), promoted only to `usbmove/bkm-68x-simple.kicad_pcb`. Live main `a2fe503d` and every earlier lock, including `_lock_20e819ab`, were left untouched.

The board is not fab-ready.

## Oversight fix on _lock_ce78ae25: drop budget, lead length, OVP silk, prototype notes (11 Nov 2026)

Worked from `usbmove/_lock_ce78ae25` in KiCad 5.1.12 only (no ZONE_FILLER save; silk was edited in the board file text). Live main `a2fe503d` and every existing lock, including `_lock_ce78ae25`, were left untouched. Scripts were copied from the executor's `/tmp/co-20e8` set into `/tmp/exec-work`; `/tmp/co-ce78` was not used.

Copper is unchanged versus `_lock_ce78ae25`. A line-level diff of the board has 24 silk/text lines and 0 non-silk lines. F_Cu and B_Cu gerbers, plotted with KiCad 5.1.12 (aux origin off) and compared after stripping date/ProjectId headers, are identical to a replot of `_lock_ce78ae25`. B_SilkS is identical; F_SilkS differs only where the OVP refdes and the Q4 outline were moved.

### Voltage at the Pi, lead length, and continuous current limit

The previous table left out the source cable into J25, the JST VH 20 mΩ/contact rating after environmental testing, and Q2 Rds(on) hot. Typical is still 20 °C copper and wire, half of the USB-C 40 mΩ initial LLCR (10 mΩ loop), 5 mΩ typ per VH contact, and Q2 typ 14.7 mΩ at 25 °C, Vgs ≈ −4.5 V. Worst case is now 70 °C copper and wire (×1.196), USB-C 40 mΩ initial max (20 mΩ loop), **VH 20 mΩ per contact after environmental tests** (40 mΩ loop), and Q2 max 18.5 mΩ × **1.39 hot**. The ×1.39 is from the AO4407C datasheet at Vgs=−10 V: typ 9.5 mΩ at 25 °C → 13.2 mΩ at 125 °C (13.2/9.5=1.389); max 11.5 → 15.8 mΩ (1.374). Figure 4 (normalized Rds vs. TJ) is similar at Vgs=−4.5 V, so ×1.39 is applied to the −4.5 V 25 °C figures (WC 18.5 × 1.39 = 25.72 mΩ).

J34 is at (96.0, 150.0) / (99.96, 150.0), west of the Pi GPIO edge. The Pi 5 sits on H3–H6 (H3 108, 147.7; H4 157, 147.7; H5 108, 205.7; H6 157, 205.7). From RP-008347-DS-1 the outline is x=104.5–160.5 (GPIO west, USB-C/HDMI east) and y=134.2–219.2 (pin-1/SD north, Ethernet south). The USB-C mouth is on the far long edge at about (160.5, 145.4) (11.2 mm from the north short edge). Straight-line from the J34 midpoint is **62.7 mm**. A tight north-edge route (5 mm clearance, 20 mm plug body) is about **12 cm**; a practical route (10 mm clearance, 25 mm plug) is about **13.5 cm**. With strain relief, **15–20 cm** is the realistic cut.

W4 remains the ELNONE B0CGVNG7Y4 0.3 m 20 AWG pigtail already on the BOM (one red 20 AWG VBUS and one black 20 AWG GND, not doubled). Cut it to the measured length; the recommended cut is **15 cm of 20 AWG** (20 cm if a looser loop is wanted). 20 AWG is 33.31 mΩ/m at 20 °C. An AWG18 splice (20.95 mΩ/m) is a **proposal awaiting Mariel's approval** and was not added as a BOM line item.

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

At 5 A from 5.0 V at J25 the Pi input is about 4.676 V typical and 4.351 V worst case, so 5 A does not keep the Pi at ≥4.75 V. The continuous current that does (a 250 mV budget) on the recommended 15 cm 20 AWG hookup is **3.8 A typical** (250 mV / 64.80 mΩ = 3.86 A, rounded down) and **1.9 A worst case** (250 mV / 129.76 mΩ = 1.93 A, rounded down). Other 20 AWG lengths, 5.0 V at J25:

- 20 cm 20 AWG: 68.13 typ / 133.75 WC mΩ → **3.6 A typ / 1.8 A WC**
- uncut 0.3 m 20 AWG: 74.80 typ / 141.71 WC mΩ → **3.3 A typ / 1.7 A WC**

If 5.0 V is at the PSU and a 1 m 20 AWG source cable is included, the 15 cm 20 AWG limits fall to **1.9 A typ / 1.1 A WC**.

**AWG18 proposal (not on the BOM, awaiting Mariel's approval):** 15 cm AWG18 would be 61.10 typ / 125.33 WC mΩ → 4.0 A typ / 1.9 A WC at 5.0 V at J25. 20 cm AWG18: 63.19 / 127.83 mΩ → 3.9 A typ / 1.9 A WC.

Bring-up is unchanged: meter the CC wire to the plug's CC pin and confirm there is no internal Rd (open to GND before W5 is fitted; after W5 about 10 kΩ to VBUS and still open to GND). Then fit the single 10 kΩ Rp (W5) on plug pin A5 only. `usb_max_current_enable=1` remains required.

### Silk

Silk was still sitting on pads R108.1/.2, R107.2 and Q4.1/.2/.3 (R105, R108, R109, Q4 and U25 reference text, and Q4's north outline stroke). Those items were moved off every pad. Absolute refdes positions (F.SilkS, size 0.8): R105 (77.20, 141.50); R108 (81.20, 142.15); R109 (86.20, 142.15); Q4 (84.70, 135.90); U25 (82.20, 131.20). Q4's north silk stroke was shortened and dropped to y=138.50 so it no longer crosses R108.2 or Q4.2. A KiCad 5.1.12 bounding-box check shows no remaining overlap between this silk and any F.Cu pad.

### Prototype-order notes

LCSC stock rechecked 11 Nov 2026, America/New_York, on the live product pages (`schema.org/OutOfStock`, `stockNumber` 0): U20 ADV7123KSTZ140 C22234 **0**; U1 ADG1611BCPZ-REEL7 C655235 **0**; U17 ISL4089IBZ C7543863 **0**; U9 KC2520Z50.0000C1KX00 C1988428 **0**; H1/H2 Keystone 7794 C7040026 **0**.

`jlc-CPL.csv`: **removed 24 through-hole designators** so they are not presented for SMT placement. They are hand-assembled: CN985, CN986, H1, H2, J1–J4, J12, J14, J18, J26, J29–J34, SW1–SW6. (Oversight counted 20; the file had 24 TH designators, including J1–J4 and SW1/SW2 which are still TBD.) U23 stays in the CPL (SMD). No LCSC parts were picked for the TBD items (U23, R93, C18/C26, J1–J4, J32, SW1/SW2).

CPL rotation still needs a check in JLC's preview before a prototype order:

- D15 1N4148W SOD-123, Rotation=0, Mid Y=−134.2: pin 1 (cathode) **west**.
- D16 1N4148W SOD-123, Rotation=180, Mid Y=−134.2: pin 1 (cathode) **east**.
- U25 TLV431CSN1T1G SOT-23, Rotation=0, Mid Y=−134.2: pin 1 (REF) **north-west**; pin 2 (cathode) south-west; pin 3 (anode) east.
- Q4 MMBT3906 SOT-23, Rotation=0, Mid Y=−137.6: pin 1 (base) **north-west**; pin 2 (emitter) south-west; pin 3 (collector) east.
- Q2 AO4407C SOIC-8, Rotation=0, Mid Y=−138.5: pin 1 **north-west** (upper-left at rotation 0; the usual JLC SOIC-8 convention).
- U24 STUSB4500QTR QFN-24, Rotation=0, Mid Y=−121.0: pin 1 **north-west** (west pad row, toward the north; a pin-1 silk circle sits west of pad 1).

Mid Y = −board Y. Rotation is the KiCad orientation.

### Checks

All of the following were run on the exact locked file `usbmove/_lock_e87a0338.kicad_pcb`, sha `e87a0338be59d648aa3dcc865084245bdcca6279e93c94e263b14982458fc24d`, after the last edit (no further board changes after the lock). The same sha was read back at the end of the checks.

- KiCad 5.1.12 DRC, both default and all-errors, no zone refill and no save from the GUI: **77** pad-too-close (ErrType 19) — U15 67, U1 8, J25 2 — and **0 unconnected**. Same set and count as the parent locks. No ErrType 4 or 13. The two reports match except for the timestamp.
- k5rn / pcbnew unconnected: **0**.
- Shorts vs `_lock_a2fe503d` (sha `a2fe503dc8a639229e1ed3e92d12506b9949641d83f83ed3714bef3c83f8bd58`): **83 inherited HARD, 0 new HARD, 0 gone**. Soft records at exactly 0.200 mm are the long-standing J25 pad-row and packed-input rail gaps, not new under-clearance.
- Islands: J25_VBUS, VBUS_GATE, OVP_CLAMP, OVP_PBASE, OVP_COL, OVP_REF, OVP_HYST, J25_CC1 and J25_CC2 are each one pad island. PI_5V and PI_GND unique pad sets are each one island (U22 and the other card loads remain on PI_5V).
- Holes: via drills 0.3 mm × 193 and 0.4 mm × 159, min size 0.6 mm, min annular 0.10 mm, no duplicate vias, via net 0 vs `_lock_ce78ae25`. Work-region via centre spacing ≥ 0.6 mm (same 0.6 mm same-net columns as the parent). HDMI keepout empty (0 tracks, vias, pads, or filled-zone copper in the keepout interior).
- pincheck: only the known J32 face-down geometry fail (the mount is not decided).
- Gerbers were replotted into `usbmove/gerbers-kicad5` with KiCad 5.1.12 (aux origin off) from the promoted copy of this lock. F_Cu and B_Cu gerber bodies match a replot of `_lock_ce78ae25`. The F_Cu gerber still contains the 135.30 OVP_CLAMP jog and the x=88.20 column from y=135.30.

Locked `usbmove/_lock_e87a0338` (sha `e87a0338be59d648aa3dcc865084245bdcca6279e93c94e263b14982458fc24d`), promoted only to `usbmove/bkm-68x-simple.kicad_pcb`. Live main `a2fe503d` and every earlier lock, including `_lock_ce78ae25`, were left untouched.

The board is not fab-ready.

## Oversight fix on _lock_e87a0338: CPL, Pi outline, silk, USB-C after-env, C172724 (11 Nov 2026)

Worked from `usbmove/_lock_e87a0338` in KiCad 5.1.12 only (no ZONE_FILLER save; silk was edited in the board file text). Live main `a2fe503d` and every existing lock, including `_lock_e87a0338` and `_lock_ce78ae25`, were left untouched. Work was in `/tmp/exec-e87fix` (not `/tmp/co-*` or `/tmp/oversight-*`).

Copper is unchanged versus `_lock_e87a0338`. A copper-only strip of the board file (silk, fab, courtyard graphics and texts removed) is byte-identical to the parent. F_Cu and B_Cu gerbers, plotted with KiCad 5.1.12 (aux origin off) and compared after stripping date/ProjectId headers, are identical to a replot of `_lock_e87a0338`. B_SilkS is identical; F_SilkS differs where refdes, pin labels and board text were moved or shrunk.

### jlc-CPL / jlc-BOM

SW3–SW6 are SMD (JS202011SCQN). They were restored to `jlc-CPL.csv` at the pre-j34 Mid X/Y/Rotation. The 20 hand-assembled through-hole designators were **removed from jlc-BOM.csv** (not flagged) so the two files agree: CN985, CN986, H1, H2, J1–J4, J12, J14, J18, J26, J29–J34, SW1, SW2. SW3–SW6 remain in both. 216 designators in each. J25 stays in both. No LCSC parts were picked for TBD items.

### Pi 5 outline, lead length, plug clearance, and J32 rows

The previous docs used outline y=134.2–219.2 and a USB-C mouth at (160.5, 145.4), from treating the holes as 13.5 mm from both short edges. RP-008347-DS-1 places the holes 3.5 mm from the pin-1/SD short edge and 23.5 mm from the Ethernet short edge. H3–H6 are (108, 147.7) / (157, 147.7) / (108, 205.7) / (157, 205.7). J32.1 is at (106.689, 152.482). USB-C is on the long edge opposite GPIO, 11.2 mm from the pin-1 short edge.

The Pi mount and the J32 interconnect are **not decided**. The two physical placements below are only for lead-length and USB-C plug clearance; they are not a choice of J32 wiring. J32 copper was not changed.

**Face-down** (HAT-style, pin 1 at H3): outline x=104.5–160.5, y=144.2–229.2, USB-C mouth about **(160.5, 155.4)**. J34 midpoint (97.98, 150.0) to that mouth is **62.75 mm** straight. A tight north-edge route (5 mm clearance, 20 mm plug) is about 11.0 cm; a practical route (10 mm clearance, 25 mm plug) is about **15.0 cm**. Recommended cut **15 cm**.

Face-down USB-C plug vs U20 and J29–J31: a typical 20–25 mm plug body extends to about x=180.5–185.5, y≈155.4±6–8. U20 at (174, 160), pads about 169.1–178.9 × 155.1–164.9, substantially overlaps that XY — the north pads sit on the plug centreline, and the package starts about 9 mm inboard of the Pi east edge. J29–J31 (x=179.4/181.94/184.48, pads y=149.76–152.3) sit 19–24 mm inboard and 3–6 mm south of the mouth, in the path of a typical 20–25 mm overmold (or just south of a slim ~16 mm plug). Z depends on the TBD J32 / standoff height. The Pi USB-C receptacle is 4.1 mm off the component face (RP-008347 side view); face-down, the receptacle and plug overmold run toward the card over U20.

**Face-up** (component-side up, pin 1 at H5): outline x=104.5–160.5, y=124.2–209.2, USB-C mouth about **(160.5, 198.0)**. Straight-line from J34 is 78.82 mm. A practical south-end route is about **16.8 cm** (5 mm, 25 mm plug) to **17.8 cm** (10 mm, 25 mm). Recommended cut **16–17 cm**. The plug at y=198 is 38–46 mm from U20 and J29–J31 and clears them in XY.

The mount is not decided. J32 as drawn is correct only for a straight 1:1 ribbon to a face-up Pi (40/40). pincheck and a pad-by-pad net count on this (and later) lock:

- Straight 1:1 ribbon to a face-up Pi (J32.n ↔ Pi pin n): **40/40** correct.
- Face-down direct mount (rows swapped, same end): **6/40** correct. Pi 5V (pin 4) lands on J32.3 DPI_VSYNC; eight Pi GPIOs land on PI_GND (GPIO3, 15, 27, 10, 7, 5, 13, 21).
- Reversed ribbon, or face-up stacked (Pi pin n on J32 pin 41−n): **2/40** correct. Pi 5V (pin 2) lands on J32.39 PI_GND.

`variants/_lock_b7c2df3a` is the mirrored J32 for face-down (odd at x=109.229). The two layouts are mutually exclusive; this card still has the unmirrored footprint (odd at x=106.689). The unshrouded J32 cannot enforce a key. See bom/TBD.md.

### Voltage drop (USB-C after-env)

The previous WC table used the USB-C 40 mΩ *initial* max (20 mΩ loop) for both J25 and the Pi plug. The USB4105 GCT datasheet rates LLCR at 40 mΩ max initial and **50 mΩ max after environmental tests**. Four VBUS // + four GND // → **25 mΩ loop WC per connector**. This is a datasheet value, not a +10 mΩ assumption. Adding it at both ends raises the no-wire WC path from 117.81 to **127.81** mΩ. Typical is unchanged (10 mΩ loop, initial).

Face-down 15 cm 20 AWG, 5.0 V at J25: **64.80 typ / 139.76 WC mΩ** → **3.8 A typ / 1.7 A WC** for ≥4.75 V at the Pi (250/139.76=1.79 A, rounded down). At 5 A the Pi input is 4.676 V typ / 4.301 V WC.

Face-up 16 cm: 65.47 / 140.56 mΩ → **3.8 A typ / 1.7 A WC**. Face-up 17 cm: 66.14 / 141.36 mΩ → **3.7 A typ / 1.7 A WC**. 20 cm: 68.13 / 143.75 → 3.6 A typ / 1.7 A WC. Uncut 0.3 m: 74.80 / 151.71 → 3.3 A typ / 1.6 A WC. A 1 m 20 AWG source cable into J25 still adds 66.62 typ / 79.68 WC mΩ and takes the 15 cm limits to 1.9 A typ / 1.1 A WC if 5.0 V is at the PSU.

AWG18 remains a proposal awaiting Mariel (15 cm: 61.10 typ / 135.33 WC → 4.0 A typ / 1.8 A WC). It is not a BOM line item.

### Silk

Named silk-on-pad items were cleared, and every other refdes, pin label and board-text overlap that the KiCad 5.1.12 bounding-box scan found (71 items; Oversight reported 76 board-wide) was cleared with silk/text-only moves. Remaining: **87 footprint-body / courtyard graphics** (70 on their own pads, 17 body-silk kisses in the dense U15/diode area). Those were not moved.

### Proposed U20 substitute (not applied)

LCSC C172724 (ADV7123KSTZ140-RL, reel) was verified on the live product page on 11 Nov 2026 America/New_York: InStock, stock 31, qty-1 USD 21.4160 (≈ $21.42). C22234 remains 0 stock. Noted in BOM-NOTES only, awaiting Mariel. BOM.csv / jlc-BOM still list C22234.

### Checks

All of the following were run on the exact locked file `usbmove/_lock_d6f76659.kicad_pcb`, sha `d6f76659ee556eb64ad85631a7ed76ae4e89a81087e74eb243f0e5319ca101fe`, after the last edit (no further board changes after the lock). The same sha was read back at the end of the checks.

- KiCad 5.1.12 DRC, both default and all-errors, no zone refill and no save from the GUI: **77** pad-too-close (ErrType 19) — U15 67, U1 8, J25 2 — and **0 unconnected**. Same set and count as the parent locks. No ErrType 4 or 13. The two reports match except for the timestamp.
- k5 / pcbnew unconnected: **0**.
- Shorts vs `_lock_a2fe503d` (sha `a2fe503dc8a639229e1ed3e92d12506b9949641d83f83ed3714bef3c83f8bd58`): **83 inherited HARD, 0 new HARD, 0 gone**. Soft records at exactly 0.200 mm are the long-standing J25 pad-row and packed-input rail gaps, not new under-clearance.
- Islands: J25_VBUS, VBUS_GATE, OVP_CLAMP, OVP_PBASE, OVP_COL, OVP_REF, OVP_HYST, J25_CC1 and J25_CC2 are each one pad island. PI_5V and PI_GND unique pad sets are each one island (PI_GND 31 unique pads).
- Holes: via drills 0.3 mm × 193 and 0.4 mm × 159, min size 0.6 mm, min annular 0.10 mm, no duplicate vias. Work-region via centre spacing ≥ 0.6 mm. HDMI keepout empty (0 tracks, vias, pads, or filled-zone copper in the inset keepout interior, 51.59–91.49 × 146.05–182.45).
- pincheck: only the known J32 face-down geometry fail (the mount is not decided; as-drawn J32 is 40/40 only for a 1:1 ribbon to a face-up Pi). U20/U22/U23/J32 net checks pass.
- Gerbers were replotted into `usbmove/gerbers-kicad5` with KiCad 5.1.12 (aux origin off) from the promoted copy of this lock. F_Cu and B_Cu gerber bodies match a replot of `_lock_e87a0338`. The F_Cu gerber still contains the 135.30 OVP_CLAMP jog and the x=88.20 column from y=135.30.

Locked `usbmove/_lock_d6f76659` (sha `d6f76659ee556eb64ad85631a7ed76ae4e89a81087e74eb243f0e5319ca101fe`), promoted only to `usbmove/bkm-68x-simple.kicad_pcb`. Live main `a2fe503d` and every earlier lock, including `_lock_e87a0338`, were left untouched.

The board is not fab-ready.

## _lock_065a37a8 (silk restore + J32 mount docs; copper unchanged vs d6f76659)

Oversight audited `_lock_d6f76659` as not fab-ready (copper fine). This lock restores silkscreen text that had been shrunk below JLCPCB's 0.15 mm stroke / 1.0 mm height minima, keeps cathode and pin-1 marks visible after JLC's 0.15 mm pad trim, and documents that the J32 mount is not decided. Copper was not changed.

Locked `usbmove/_lock_065a37a8` (sha `065a37a8b8740c955edbf4ab25f8d39efd4ad0928e26ba24c9ad8d96a614366a`) on 11 Nov 2026 America/New_York. Promoted only to `usbmove/bkm-68x-simple.kicad_pcb`. Live main `a2fe503d` and earlier locks, including `_lock_d6f76659` and `_lock_e87a0338`, were left untouched. Work directory: `/tmp/exec-d6f76659fix`.

### Silk text

Texts previously shrunk to 0.70 mm / 0.10 mm (and the OVP refs that had been left at 0.80 / 0.12, plus the four "UP = 75R TERM / DOWN = PASSTHROUGH" strings) were restored to at least 1.0 mm height and 0.15 mm stroke, then moved or rotated off pads. C94 and C95 were raised from their original 0.80 / 0.12 to the JLC minimum. No targeted text was hidden or moved to F.Fab; every one of those labels found a legal silk position.

The four 75R strings cannot be restored to their original 1.5 mm / 0.30 mm: at that size they are about 26.9 mm wide and do not fit in the ~20 mm gap between the slide-switch pads (to x ≈ 81) and J33 (from x ≈ 101.65). They stay at the original coordinates at the JLC minimum 1.0 / 0.15, left-justified, and clear the pads.

U15's reference is at local (−7.2, −7.2), angle 0, on the package and clear of the center EP and lead pads. SW6 is at local (−4.5, 0).

25 silk texts that this lineage did not shrink remain below 1.0 / 0.15 and were left as they were: R107 (0.8 / 0.15); J34 "5V 5A to Pi" (0.9 / 0.14); J25 "USB-C 5V IN" (0.8 / 0.12); C93, C96–C101, R93–R97, J29–J32 (0.8 / 0.12); J32 "PIN1" (0.5 / 0.08); U23 (0.6 / 0.10); and the board labels "5 V-ONLY (NON-PD) SOURCE", "PROGRAM U24 WITH" (0.75 / 0.12), "no tall parts  (Delock 91194 / FSP1003)" (0.6 / 0.10), and "HDMI PANEL KEEPOUT" (0.8 / 0.12). J5–J11 and J19–J21 references remain hidden, as they already were on d6f76659.

### Footprint body silk and polarity / pin-1 marks

The remaining 62 silk-on-pad hits (CN985 and CN986, 25 each; H1 and H2, 4 each; SW1 and SW2, 2 each) are footprint body or courtyard outlines that cross their own through-hole pads. They were not redrawn. JLC clips silkscreen that overlaps a pad, with about 0.15 mm clearance, so ink on the pad surface is removed and soldering is not blocked; the rest of each outline is left. That clipping makes these harmless. Redrawing the mezzanine outlines would not be a simple fix.

The stock outlines of D1–D12, D15, D16, Q4 and U13 sit inside that 0.15 mm trim zone, including the stock SOD-123 cathode bar at local x = −2.25 (width 0.12). To keep the marks legible after trimming:

- Every D_SOD-123 (D1–D12, D15, D16) has an added F.SilkS cathode bar at local (start −2.60, −1) (end −2.60, 1), width 0.15. Actual line-to-pad-1 distance is 0.565 mm on D1–D8, D15, D16 and 0.561 mm on the 315° parts D9–D12, all outside the trim zone. (A trial cathode dot at −3.10 sat 0.075 mm into trim on the 315° diodes and was not kept. Bounding-box overlap of a 45° line is a false positive; distances above are the actual line-to-pad gap.)
- Q4 (SOT-23_Handsoldering) has an added pin-1 bar at local (start −3.05, −1.50) (end −3.05, −0.40), width 0.15, 0.543 mm from pad 1, outside trim.
- U13 (TO-263-3_TabPin2, rot 90) has an added pin-1 circle at local (center −8.70, −2.54) (end −8.40, −2.54), width 0.15, landing at about (251.61, 110.34), 0.25 mm from pad 1 (pad 1 is at local −5.775, −2.54), outside trim.

### J32 mount (not decided)

The Pi mount and the J32 interconnect are not decided. Wording that treated "the ribbon" or a face-up orientation as chosen has been removed from this file, from `bom/TBD.md`, and from the matching sentence in `bom/BOM-NOTES.md`. J32 as drawn (odd column at x=106.689 west / outer, even at x=109.229 east / inner, pin 1 at y=152.48) is correct only for a straight 1:1 ribbon to a face-up Pi. pincheck and a nearest-pad net count on this lock (all 40 pins within 0.4 mm, residual about 0.10 mm):

- Straight 1:1 ribbon to a face-up Pi (J32.n ↔ Pi pin n): **40/40** correct (including the intentional no-nets on pins 1, 2, 4 and 17).
- Face-down direct mount (rows swapped, same end): **6/40** correct (pins 1, 2, 15, 16, 17, 18). Pi 5V (pin 4) lands on J32.3 **DPI_VSYNC**. Eight Pi GPIOs land on PI_GND: GPIO3→J32.6, GPIO15→J32.9, GPIO27→J32.14, GPIO10→J32.20, GPIO7→J32.25, GPIO5→J32.30, GPIO13→J32.34, GPIO21→J32.39.
- Reversed ribbon, or face-up stacked (Pi pin n lands on J32 pin 41−n): **2/40** correct (pins 4 and 37). Pi 5V (pin 2) lands on J32.39 **PI_GND**.

`variants/_lock_b7c2df3a` is the mirrored J32 for face-down (odd at x=109.229, even at x=106.689, pin 1 still at y=152.48). The two layouts are mutually exclusive; this card still has the unmirrored footprint. The unshrouded J32 cannot enforce a key.

A 51 × 8.9 mm shroud body was checked on this lock and appeared to clear the H3/H5 pads. That 51 mm figure was not a real part. The correction is in `_lock_c0945aef`: a standard keyed box header (On-Shore 302-S401, 58.46 × 9.10 mm) centred on J32 overlaps the H3 and H5 holes, and even 51 mm would clear an M2.5 hex standoff by only 0.5–0.7 mm. A standard keyed shroud does not fit.

[edited for _lock_0b532eb5: this paragraph in the 065a37a8 section was rewritten in place during the c0945aef pass to record that the 51 mm shroud figure is not a real part and that a standard keyed box header does not fit.]

### Checks (run on this exact locked file)

SHA after DRC (no GUI save): `065a37a8b8740c955edbf4ab25f8d39efd4ad0928e26ba24c9ad8d96a614366a`.

- DRC default: 77, all ErrType 19 (U15 67, U1 8, J25 2). Unconnected pads in the DRC report: 0.
- DRC all-errors: 77, same breakdown.
- Unconnected (KiCad 5.1.12 connectivity): 0.
- shorts_v2 versus a2fe503d: 83 inherited HARD, 0 new, 0 gone.
- Islands: J25_VBUS, VBUS_GATE, OVP_CLAMP, OVP_PBASE, OVP_COL, OVP_REF, OVP_HYST, J25_CC1, J25_CC2, PI_5V and PI_GND are each one pad island (PI_GND 31 unique pads).
- Holes: via drills 0.3 mm × 193 and 0.4 mm × 159, min size 0.6 mm, min annular 0.10 mm, no duplicate vias, work-region via centre spacing ≥ 0.6 mm.
- HDMI keepout: 0 copper in the inset interior.
- pincheck: only the known J32 face-down geometry fail (the mount is not decided; as-drawn J32 is 40/40 only for a 1:1 ribbon to a face-up Pi). U20/U22/U23/J32 net checks pass.

Copper-only sexpr versus `_lock_d6f76659` is identical after blank lines left where silk graphics were inserted are ignored. F_Cu and B_Cu gerber bodies (CreationDate / ProjectId / G04 stripped) match a replot of `_lock_d6f76659`. F_SilkS differs, as expected. Gerbers were replotted into `usbmove/gerbers-kicad5` with KiCad 5.1.12 (aux origin off) from the promoted copy of this lock.

The board is not fab-ready.

## _lock_c0945aef (silk minima + shroud docs; copper unchanged vs 065a37a8)

Oversight audited `_lock_065a37a8` as not fab-ready (silk-only). This lock brings the remaining 25 undersized silk texts up to at least 1.0 mm / 0.15 mm, adds a bold PIN1 mark and arrow at J32 pin 1, and corrects the shroud documentation. Copper was not changed.

Locked `usbmove/_lock_c0945aef` (sha `c0945aef5c3fb01ddac33c12960c3015dfb07a26ee5b2ae48bb5e74c22649b91`) on 11 Nov 2026 America/New_York. Promoted only to `usbmove/bkm-68x-simple.kicad_pcb`. Live main `a2fe503d` and earlier locks, including `_lock_065a37a8` and `_lock_d6f76659`, were left untouched. Work directory: `/tmp/exec-065a37a8fix`.

### Shroud (does not fit)

The 51 × 8.9 mm body used on 065a37a8 is not a real part. A 40-position box header, On-Shore 302-S401, was checked against the 302-S drawing (https://www.on-shore.com/wp-content/uploads/302-S.pdf, retrieved 11 Nov 2026 America/New_York):

- Dim A = 58.46 ± 0.20 mm (A = 2.54 × (contacts/2) + 7.66). For 40 positions the table lists A 58.46, B 48.26 (pin span), C 56.14.
- Body width 9.10 mm overall (the top view also shows 8.85 mm and a 6.35 mm cavity). Insulation height 9.10 mm.

Centred on J32 (pin-box centre 107.959, 176.612) the 58.46 × 9.10 mm body is x 103.409–112.509, y 147.382–205.842 (y 147.4–205.8). H3 is a 2.7 mm NPTH at (108.0, 147.7); H5 is the same at (108.0, 205.7). The body edges pass 0.32 mm south of the H3 centre and 0.14 mm north of the H5 centre, both inside the 1.35 mm hole radius, so the shroud overlaps both holes.

A hypothetical 51 mm body (y 151.112–202.112) still only clears those hole centres by 3.41 mm (H3) and 3.59 mm (H5). An M2.5 hex standoff, 5 mm across flats / 5.77 mm across corners, occupies 2.89 mm of that, leaving **0.52 mm at H3 and 0.70 mm at H5** — 0.5–0.7 mm, too tight to treat as a fit.

A standard keyed shroud does not fit and is not on the BOM. If the interconnect is a ribbon, it needs another keying plan. Options for Mariel, **none of them picked**: a polarized or blocked-pin IDC, a mechanical stop, or a clear silk arrow at pin 1. This lock adds a bold PIN1 label and a silk triangle at J32 pin 1 as a visual aid only; it is not a mechanical key. See `bom/TBD.md` and `bom/BOM-NOTES.md`.

`bom/TBD-proposals.md` now warns next to the BOOMELE face-down stack pick that face-down requires the mirrored J32 (`variants/_lock_b7c2df3a`). The current usbmove J32 would put Pi 5V on DPI_VSYNC.

### Silk texts (all 25 brought to ≥ 1.0 / 0.15)

No targeted text was hidden, moved to F.Fab, or abbreviated. Every one of the 25 fitted at the JLC minimum or larger, after moving or (for C99, C101, R107) rotating as needed. All stay outside pads and the 0.15 mm trim zone.

- **J32 PIN1** (was 0.5 / 0.08): now 1.2 mm / 0.20 mm (bold) at local (−2.5, −2.2), west of the J32 reference, clear of J32.1 by 0.26 mm and of H3. A 0.15 mm silk triangle was added at local tip (−1.20, −1.00), pointing at pin 1; actual line-to-pad clearance 0.31 mm, outside trim. This is the visual pin-1 / reversal aid, not a mechanical key.
- **J32** reference: size only, stayed at local (1.27, −2.4).
- **U23**: size only, stayed at local (0, −2.2).
- **"no tall parts  (Delock 91194 / FSP1003)"**: size 1.0 / 0.15, nudged south to (71.54, 166.3) so it no longer overlaps the HDMI keepout title after both grow.
- **"PROGRAM U24 WITH"**: size only, stayed at (82, 128.4).
- **"5 V-ONLY (NON-PD) SOURCE"**: size 1.0 / 0.15, moved south to (82, 130.3) so the two lines no longer overlap.
- **"HDMI PANEL KEEPOUT"**: size only, stayed at (71.54, 164.25).
- **J25 "USB-C 5V IN"** and **J34 "5V 5A to Pi"**: size only, same positions.
- **C93, R97, J29, J30, J31**: size only, same positions.
- **C96, C97, C98**: moved slightly north to local (0, −2.8) so 1.0 height clears their own pad 2.
- **C99**: cannot sit north of the package at 1.0 (C93's pads fill that gap); moved south to local (0, 2.6).
- **R93, R94, R95, R96**: moved slightly north to local (0, −2.8).
- **C100**: moved to local (0, −1.8), in the gap between C100 and R97.
- **C101**: rotated to board-horizontal at local (−2.8, 2.8), north-west of the package (the vertical 1.0 string hit C95/C96/C101 pads).
- **R107**: moved to local (3.6, −1.8), angle 0, east of the part, to clear D16.1.

There are no remaining visible F.SilkS texts below 1.0 mm / 0.15 mm.

### Checks (run on this exact locked file)

SHA after DRC (no GUI save): `c0945aef5c3fb01ddac33c12960c3015dfb07a26ee5b2ae48bb5e74c22649b91`.

- DRC default: 77, all ErrType 19 (U15 67, U1 8, J25 2). Unconnected pads in the DRC report: 0.
- DRC all-errors: 77, same breakdown.
- Unconnected (KiCad 5.1.12 connectivity): 0.
- shorts_v2 versus a2fe503d: 83 inherited HARD, 0 new, 0 gone.
- Islands: J25_VBUS, VBUS_GATE, OVP_CLAMP, OVP_PBASE, OVP_COL, OVP_REF, OVP_HYST, J25_CC1, J25_CC2, PI_5V and PI_GND are each one pad island (PI_GND 31 unique pads).
- Holes: via drills 0.3 mm × 193 and 0.4 mm × 159, min size 0.6 mm, min annular 0.10 mm, no duplicate vias, work-region via centre spacing ≥ 0.6 mm.
- HDMI keepout: 0 copper in the inset interior.
- pincheck: only the known J32 face-down geometry fail (the mount is not decided; as-drawn J32 is 40/40 only for a 1:1 ribbon to a face-up Pi). U20/U22/U23/J32 net checks pass.

Copper-only sexpr versus `_lock_065a37a8` is identical after blank lines left where silk was edited are ignored. F_Cu and B_Cu gerber bodies (CreationDate / ProjectId / G04 stripped) match a replot of `_lock_065a37a8`. F_SilkS differs, as expected. Gerbers were replotted into `usbmove/gerbers-kicad5` with KiCad 5.1.12 (aux origin off) from the promoted copy of this lock.

The board is not fab-ready.


## _lock_0b532eb5 (silk label collisions; copper unchanged vs c0945aef)

Oversight audited `_lock_c0945aef` as not fab-ready over silk label collisions created when the remaining undersized refs were grown to 1.0 / 0.15. This lock restaggers those labels and runs a board-wide silk check (text overlap, 1.0 / 0.15 minima, 0.15 mm pad trim, each refdes closer to its own pads than to any other part's pads, plus the Oversight text-centre-to-origin metric on small parts). Copper was not changed.

Locked `usbmove/_lock_0b532eb5` (sha `0b532eb50ae779948b5f4c7feedde2985b5a600e043dc0b5f2aea97237d5605c`) on 11 Nov 2026 America/New_York. Promoted only to `usbmove/bkm-68x-simple.kicad_pcb`. Live main `a2fe503d` and earlier locks, including `_lock_c0945aef`, `_lock_065a37a8` and `_lock_d6f76659`, were left untouched. Work directory: `/tmp/exec-0b532eb5` (edits made in `/tmp/exec-c0945aeffix`).

### Named collision fixes

- **R94 / R95 / R96** (2.54 mm pitch): the three horizontal 1.0 mm labels had been running together as "R95R94R96". R95 is now vertical west of its body at local (−2.0, 0, 90); R94 is vertical north at local (0, −3.6, 90); R96 is vertical east at local (2.0, 0, 90). Each label sits beside its own part and no longer shares a line with its neighbours.
- **J29 / J30 / J31** (same pitch): the three labels had been running together as "J29J30J31". J29 is now vertical west of its header at local (2.0, 0, 90); J30 is vertical south at local (0, −2.8, 90); J31 stays at its original south-of-body position at local (0, −2.4), which is unique once J30 has moved. An east placement for J31 hit R93 and was not kept.
- **C101 vs U22**: C101 had overlapped U22 and sat nearer U22 (origin 2.7 mm) than C101 (3.9 mm). U22 stays at its original north-of-package position, local (0, −2.9). C96 and C97 were moved south to local (0, 2.6) so the slot north of those capacitors is free. C101 is now board-horizontal at local (−1.3, −3.9), absolute (174.3, 166.3), east of C101 and south of U20's south pads, unambiguously next to C101. U20 was moved off its own north pads to the west side of the TQFP, local (−6.8, 0, 90).
- **R107 vs D16**: D16 was rotated vertical, just north of its body, at local (0, 0.8, 90), clearing the old "R1076" smash. R107 itself has no legal 1.0 / 0.15 F.SilkS position that is off pads and the 0.15 mm trim zone and closer to R107 than to D16, R106, R109 and R110 (those parts sit about 2.3–4 mm away, and the 1.65 × 4 mm text bbox cannot fit in the remaining Voronoi cell). The R107 reference was therefore moved to F.Fab at local (0, 2.4) and is listed below.

### Other silk moves from the board-wide check

- **"5 V-ONLY (NON-PD) SOURCE"** was moved north to (82, 126.3) so it no longer runs through R106 / U25 / R104. "PROGRAM U24 WITH" stayed at (82, 128.4); the two lines no longer overlap the OVP cluster.
- **R104** moved north of its body to local (0, −2.0). **R103** moved further north to local (0, −3) so it no longer hits the USB-C caption.
- **J25 "USB-C 5V IN"** was moved south of the jack, horizontal, at local (6.4, −6.4), absolute (61.615, 142.4), clear of the connector body, the J25 reference, and R103. A trial that sat on the USB-C shell was rejected.
- **J32** reference moved west of pin 1, vertical, at local (−2.0, 2.0, 90), clear of the PIN1 label and arrow. **H5** was nudged to local (0, −2.4) so it is closer to H5 than to J32. **H1** and **H2** were nudged to local (0, 6.5, 180), just outside the 7794 pad clusters (not onto the hole).
- A number of other refs that sat on their own pads or on a neighbour after the 1.0 mm restore were moved off pads (including R1–R4, R98–R100, R110, C9, C13, C15, C20, C21, C57, C62, C63, C70, R27, R29–R31, R71, R72, R80, R101, R105, Q4, U1, U6, U7, U10, U16, U24, J14, R24, R45, R75, D13, D14, C2, C58, C59). VSYNC and Y/G were nudged off J11 / J5 pads.

### Refs moved to F.Fab (no legal 1.0 / 0.15 F.SilkS slot)

These references are no longer on F.SilkS. They remain visible on F.Fab. This is in addition to J5–J11 and J19–J21, which were already hidden on earlier locks.

- **R107** (named; see above).
- FPGA-area cluster around U15 / J14, where 1.0 mm texts cannot sit next to their own 0402/0603 parts without overlapping a neighbour or U15 / J14 pads: **C35, C37, C38, C39, C40, C43, C44, C45, C50, C52, C53, C60, D9, D10, D11, D12, R42, R43, R73, R74, R76, R82, R83**.

Pre-existing D1/D3/D5/D7 closeness to the adjacent switch pads, SW6's silk overlapping R4, and origin-metric near-ties on large parts (J25 vs R103, U15, U11, U13, U17, SW3–SW5) and a few small parts (R77, C14, R12, C48, R84) were left as they were; those labels already sit next to their own pads, and no better 1.0 / 0.15 silk slot was found without putting text on a body. Body silk / CN985–986 / H1–H2 / SW1–SW2 on-pad graphics were not redrawn.

The 065a37a8 shroud paragraph at the line that Oversight flagged (the in-place rewrite of the 51 mm figure) is now marked `[edited for _lock_0b532eb5]`.

### Checks (run on this exact locked file)

SHA after DRC (no GUI save): `0b532eb50ae779948b5f4c7feedde2985b5a600e043dc0b5f2aea97237d5605c`.

- DRC default: 77, all ErrType 19 (U15 67, U1 8, J25 2). Unconnected pads in the DRC report: 0.
- DRC all-errors: 77, same breakdown (report body matches default except the timestamp).
- Unconnected (KiCad 5.1.12 connectivity): 0.
- shorts_v2 versus a2fe503d: 83 inherited HARD, 0 new, 0 gone.
- Islands: J25_VBUS, VBUS_GATE, OVP_CLAMP, OVP_PBASE, OVP_COL, OVP_REF, OVP_HYST, J25_CC1, J25_CC2, PI_5V and PI_GND are each one pad island (PI_GND 31 unique pads).
- Holes: via drills 0.3 mm × 193 and 0.4 mm × 159, min size 0.6 mm, min annular 0.10 mm, no duplicate vias, work-region via centre spacing ≥ 0.6 mm.
- HDMI keepout: 0 copper in the inset interior.
- pincheck: only the known J32 face-down geometry fail (the mount is not decided; as-drawn J32 is 40/40 only for a 1:1 ribbon to a face-up Pi). U20/U22/U23/J32 net checks pass.

Copper-only sexpr versus `_lock_c0945aef` is identical after blank lines left where silk was edited are ignored. F_Cu and B_Cu gerber bodies (CreationDate / ProjectId / G04 stripped) match the c0945aef replot (raw F_Cu and B_Cu sizes also match). F_SilkS differs, as expected. Gerbers were replotted into `usbmove/gerbers-kicad5` with KiCad 5.1.12 (aux origin off) from the promoted copy of this lock.

BNC and DAC silk crops, rendered from those gerbers and inspected: `/tmp/exec-0b532eb5/renders/crop_bnc.png`, `/tmp/exec-0b532eb5/renders/crop_dac.png`. R94/R95/R96 and J29/J30/J31 each read as their own label. C101 sits next to C101, clear of U22.

The board is not fab-ready until Card Oversight's independent audit of this lock passes.


## _lock_20822b68 (H2 / SW6 / D1–D7 / D16 silk; F.Fab assembly drawing; copper unchanged vs 0b532eb5)

Oversight passed the label fixes on `_lock_0b532eb5` but still returned not fab-ready over four remaining silk issues and the lack of a readable F.Fab assembly drawing. This lock is silk- and Fab-text only. Copper was not changed.

Locked `usbmove/_lock_20822b68` (sha `20822b681d210337dba5cdae73023be2db8ef497b68010044ded0feb34ab1a3f`) on 11 Nov 2026 America/New_York. Promoted only to `usbmove/bkm-68x-simple.kicad_pcb`. Live main `a2fe503d` and earlier locks, including `_lock_0b532eb5`, `_lock_c0945aef`, `_lock_065a37a8` and `_lock_d6f76659`, were left untouched. Work directory: `/tmp/exec-20822b68` (edits made in `/tmp/exec-0b532eb5fix`). No in-place rewrites were made in earlier WHAT-CHANGED sections.

### Named silk fixes

- **H2**: the reference at local (0, 6.5, 180) sat on J1's 0.5 mm silk outline (text bottom 52.392 mm, J1 body line at y = 52.634 mm with a 0.25 mm half-width) and read as J1's label. It is now north of the 7794 pad cluster at local (0, −6.8, 180), absolute (59.14, 38.2), about 0.87 mm from H2's own north pads and well clear of J1. Not on the hole.
- **SW6**: the reference at local (−4.5, 0) sat 0.14 mm from R4's pads (and on SW6's own north silk edge). South of the switch, matching SW3–SW5, hits C104. The label is now vertical, east of SW6's east pads, at local (−1.21, −4.92, 270), absolute (81.946, 109.889). It is about 3.1 mm from R4's pads (the ≥0.3 mm request), 0.16 mm from SW6's own pads, 0.16 mm from the "UP = 75R TERM / DOWN = PASSTHROUGH" caption (that caption starts at x = 82.995 and is the limiting obstacle; a 0.3 mm pad-and-caption pack does not fit a 1.65 mm-wide vertical "SW6"), and closer to SW6 than to C102 or R4 on both the pads and origin metrics.
- **D1 / D3 / D5 / D7**: the four vertical refs sat in the 2.2 mm alley east of the diodes, nearer SW3–SW6's west pads than their own (pads-distance about 0.66 mm to the diode vs 0.22–0.35 mm to the switch). Each is now north of its own diode at local (−5.0, 0, 270) — D5 at absolute (70.079, 53.349), D1 at (69.914, 70.372), D3 at (69.914, 87.359), D7 at (69.914, 104.448) — about 1.85 mm from its own pads and 3.2–3.4 mm from the adjacent switch, clear of the BNC outlines and of D2/D4/D6/D8 (those remain south of their bodies). A legal 1.0 / 0.15 F.SilkS slot existed for all four, so none were moved to F.Fab.
- **D16**: the vertical ref at local (0, 0.8, 90) ran through its own SOD silk outline. It is now horizontal, fully north of the body, at local (0, 2.6, 180), absolute (90.6, 131.6), about 0.65 mm clear of the outline and still closer to D16 than to R106 (R107 remains on F.Fab).

### F.Fab assembly drawing (release file)

Every footprint now has a visible 1.0 / 0.15 mm refdes on F.Fab: existing `%R` user texts were moved to the silk-ref pose and grown to 1.0 / 0.15 (198), a `%R` was inserted where the footprint had none (42, including J5–J11 and J19–J21, whose silk refs stay hidden), and the 24 official references already on F.Fab (R107 and the U15-area cluster from `_lock_0b532eb5`) were kept and restaggered where they overlapped. Leftover 0.4–0.5 mm body `%R` texts were hidden so they do not double-print. [EDIT 14 Nov 2026, 4:42 PM ET (America/New_York): the next sentence was wrong and is struck as an edit, not as a new lock entry.] C40 and C44, which had been sitting on the U15 diamond, were moved off the package next to their own capacitors. Correction: they were not next to their own capacitors on this lock. Oversight found C40 still on U9 and C44 still on outlines (with C60 on the U15 outline). Fixed in `_lock_4f800378`. No two F.Fab refdes overlap.

The drawing was plotted with KiCad 5.1.12 from this lock: F.Fab + Edge.Cuts + F.SilkS outlines, silk texts hidden in memory at plot time (the board file was not saved with those hides), official values not plotted, aux origin off, scale 1:1, A3 landscape (1191 × 842 pt). A title-block frame was not used: `SetPlotFrameRef(True)` trips a KiCad 5.1.12 `Pgm()` assert and yields a zero-byte PDF. There are no B-side parts, so there is no B-side page.

Release file (also copied into the gerber pack):

- `usbmove/assembly/bkm-68x-simple-assembly-F.pdf`
- `usbmove/gerbers-kicad5/bkm-68x-simple-assembly-F.pdf`

[EDIT 14 Nov 2026, 4:42 PM ET (America/New_York): the claim that C40 / C44 no longer sit on the diamond, and that the cluster was legible, was wrong.] The U15 area was rendered to PNG at 400 dpi and inspected; refs around the FPGA are legible at A3 zoom, including the restaggered cluster west of U15, and C40 / C44 no longer sit on the diamond. Correction: that inspection missed C40 on U9, C44/C60/C45/C50 on outlines, D9/D11/R74/R76 over diode bodies, R107 on R109, and several refs nearer a neighbour than their own part. Crop of that lock: `/tmp/exec-0b532eb5fix/assembly/png/u15_400b-1.png`. The corrected drawing is `_lock_4f800378`.

### Checks (run on this exact locked file)

SHA after DRC (no GUI save): `20822b681d210337dba5cdae73023be2db8ef497b68010044ded0feb34ab1a3f`.

- DRC default: 77, all ErrType 19 (U15 67, U1 8, J25 2). Unconnected pads in the DRC report: 0. Report body matches `_lock_0b532eb5` except the timestamp.
- DRC all-errors: 77, same breakdown.
- Unconnected (KiCad 5.1.12 connectivity): 0.
- shorts_v2 versus `_lock_0b532eb5`: 83 inherited HARD, 0 new, 0 gone (83/0).
- Islands: J25_VBUS, VBUS_GATE, OVP_CLAMP, OVP_PBASE, OVP_COL, OVP_REF, OVP_HYST, J25_CC1, J25_CC2, PI_5V and PI_GND are each one pad island (PI_GND 31 unique pads).
- Holes: via drills 0.3 mm × 193 and 0.4 mm × 159, min size 0.6 mm, min annular 0.10 mm, no duplicate vias, work-region via centre spacing ≥ 0.6 mm.
- HDMI keepout: 0 copper in the inset interior.
- pincheck: only the known J32 face-down geometry fail (the mount is not decided; as-drawn J32 is 40/40 only for a 1:1 ribbon to a face-up Pi). U20/U22/U23/J32 net checks pass.

F_Cu, B_Cu, F_Mask, B_Mask, F_Paste, B_Paste, Edge_Cuts and courtyard gerber bodies (CreationDate / ProjectId / G04 stripped) match the 0b532eb5 replot; raw F_Cu and B_Cu sizes also match. PTH and NPTH drills differ only in the CreationDate comments. F_SilkS and F_Fab differ, as expected. Gerbers were replotted into `usbmove/gerbers-kicad5` with KiCad 5.1.12 (aux origin off) from the promoted copy of this lock.

The board is not fab-ready until Card Oversight's independent audit of this lock passes.


## _lock_4f800378 (F.Fab assembly legibility around U15; copper unchanged vs 20822b68)

Oversight passed the silk fixes on `_lock_20822b68` but still returned not fab-ready because the F.Fab assembly PDF was not legible around U15, and because `usbmove/gerbers-kicad5` still held a stale `step1-*` gerber set. This lock is F.Fab only (F.SilkS is byte-identical to 20822b68). Copper, nets, tracks, vias, zones, pads and module placements were not changed.

### F.Fab assembly refs

A programmatic check of every visible F.Fab assembly ref (nearer its own part than any other part; no overlap with F.Fab or silk body graphics, including pads; no overlap with other F.Fab assembly or board text) found 41 failures on 20822b68. 21 of those (the ones outside the tight U15 cluster, including R107 / R109 / R106 / Q4 / U25 and several IC `%R` labels that sat on their own outlines) were moved to a legal 1.0 / 0.15 mm slot next to their own part.

The 20 failures in the dense U15 cluster could not all keep a full refdes in their Voronoi cell at JLC's 1.0 / 0.15 mm minimum, so they became 1-character callouts (1–9, A–H, J–L; I and O skipped) plus a two-block key table on F.Fab:

1 C35, 2 C37, 3 C38, 4 C40, 5 C43, 6 C44, 7 C45, 8 C50, 9 C52, A C53, B C60, C D9, D D11, E D12, F R43, G R73, H R74, J R76, K R82, L R83.

The official F.Fab ref and any leftover visible F.Fab `%R` on those 20 parts were hidden so each part has exactly one assembly id. The key sits inside the empty HDMI keepout, inset from the silk keepout box, in two 2-column blocks that leave a gap for the existing "HDMI PANEL KEEPOUT" / "no tall parts…" silk captions (upper block (52.2, 146.7)–(90.9, 162.9) with the title; lower (52.2, 167.9)–(90.9, 181.9)). Leader lines were tried and then dropped: a short leader sat on the R43 callout and failed the body-graphic check, and the key plus the "nearer its own part" rule already identify each callout.

The earlier claim on `_lock_20822b68` that C40 and C44 sit next to their own capacitors was wrong; it is marked as an edit in that section. On this lock, C40 is callout 4 and C44 is callout 6, each nearer its own part than any other, and neither sits on U9 or on the U15 outline.

The drawing was plotted with KiCad 5.1.12 from this lock: F.Fab + Edge.Cuts + F.SilkS outlines, silk texts hidden in memory at plot time (the board file was not saved with those hides), official values not plotted, aux origin off, scale 1:1, A3 landscape (1191 × 842 pt), no title-block frame. There are no B-side parts, so there is no B-side page.

Release file (also copied into the gerber pack):

- `usbmove/assembly/bkm-68x-simple-assembly-F.pdf`
- `usbmove/gerbers-kicad5/bkm-68x-simple-assembly-F.pdf`

The U15 area and the R107 cluster were rendered to PNG at 400 dpi and inspected. Diode bodies are no longer covered by D9/D11/R74/R76; R107 sits east of its own body and is not on R109; callouts 4 and 6 (C40, C44) and B (C60) sit beside their parts, not on U9 or the U15 outline. Crops: `/tmp/exec-20822b68b/assembly/png/u15_400-1.png`, `u15_400b-1.png`, `r107b-1.png`, `key-1.png`.

### Stale step1 gerbers

The 15 `step1-*` gerber/drill files (03:28 ET on 11 Nov, different F_Cu / B_Cu / F_SilkS from the current set) were moved, not deleted, to `usbmove/_old/step1-gerbers/`. After the replot, `usbmove/gerbers-kicad5` holds only the `bkm-68x-simple-*` gerbers, drills, and the assembly PDF. Upload zip of the gerbers and drills only: `usbmove/bkm-68x-simple-gerbers-4f800378.zip`.

### Checks (run on this exact locked file)

SHA after DRC (no GUI save): `4f800378679a62a6b0d90862e8aa2d5796c00aac8744d1583cfa8ec4e11a51c3`.

- DRC default: 77, all ErrType 19 (U15 67, U1 8, J25 2). Unconnected pads in the DRC report: 0.
- DRC all-errors: 77, same breakdown.
- Unconnected (KiCad 5.1.12 connectivity): 0.
- shorts_v2 versus `_lock_a2fe503d`: 83 HARD on both, 0 new (83/0).
- Islands: J25_VBUS, VBUS_GATE, OVP_CLAMP, OVP_PBASE, OVP_COL, OVP_REF, OVP_HYST, J25_CC1, J25_CC2, PI_5V and PI_GND are each one piece.
- Holes: via drills 0.3 mm × 193 and 0.4 mm × 159, min size 0.6 mm, min annular 0.10 mm, no duplicate vias, via centre spacing ≥ 0.6 mm.
- HDMI keepout: 0 copper in the inset interior.
- pincheck: only the known J32 face-down geometry fail (the mount is not decided; as-drawn J32 is 40/40 only for a 1:1 ribbon to a face-up Pi). U20/U22/U23/J32 net checks pass.
- F.Fab programmatic check: 264/264 assembly ids, 0 missing, 20 callouts, 0 closer / body / text / offboard failures. [EDIT 14 Nov 2026, 5:02 PM ET (America/New_York): this "0 closer" result used bbox-to-body-union distance, which is not Oversight's test. Measured to pads, to the fab+pads outline-hull, and to the module origin, callouts C (D9), D (D11), E (D12), H (R74) and J (R76) were nearer a neighbour than their own part. Fixed on the following lock.]
- Copper extract (segments, vias, zones, nets, module placements and pads, non-silk/fab drawings) is identical to `_lock_20822b68`. F.SilkS items are identical.

F_Cu, B_Cu, F_Mask, B_Mask, F_Paste, B_Paste, F_SilkS, Edge_Cuts, courtyard and drill file sizes match the 20822b68 replot (F_Cu 1715794, F_SilkS 412839, PTH 12116). F_Fab differs, as expected (712014). Gerbers were replotted into `usbmove/gerbers-kicad5` with KiCad 5.1.12 (aux origin off) from this lock.

The board is not fab-ready until Card Oversight's independent audit of this lock passes.

## _lock_91ddb082 (U15-cluster callouts C, D, E, H, J moved; copper unchanged vs 4f800378)

Oversight audited `_lock_4f800378` as NOT READY: five U15-cluster callouts sat nearer a neighbour than their own part on pads, outline-hull and origin. The builder's "0 closer failures" claim on that lock used the wrong metric (text-bbox distance to a pads+silk+fab body union) and is marked as an edit in the previous section. This lock is F.Fab only. Copper, nets, tracks, vias, zones, pads, module placements and F.SilkS are identical to `_lock_4f800378`.

### Checker

The F.Fab checker was rewritten before any further moves. It reports **244 full refs + 20 callouts** (264/264 assembly ids, I and O skipped in the callout alphabet). For every label it takes the KiCad text bounding box and its centre, and measures three ways against every part:

- **pads** — distance to the union of the part's front-copper pad rings
- **outline** — distance to the convex hull of the F.Fab outline plus pads (Oversight's outline-hull; courtyard is also computed and reported)
- **centre** — Euclidean distance to the module origin

A **callout** fails if any other part is nearer on any official metric, using both bbox-edge and bbox-centre distances for pads and outline, and bbox-centre for origin (margin 0.01 mm, the same slack Oversight used). That is the test that recovers Oversight's R107 pass (bbox-edge to own pads 0.12 mm vs R110 0.66 mm) and the five callout failures on 4f800378. A **full ref** fails the official closer test on bbox-edge to pads or outline-hull only; origin-only failures on large packages (the label sits on the edge of the body, far from the origin) are informational. C59 is still the known inherited outline-marginal case (visually fine, unchanged). Mounting holes with no front pads skip the pads metric. The checker also flags ink-core overlap with pads or fab outline, label-label overlap, and off-board labels.

On `_lock_4f800378` the fixed checker flagged C (D9), D (D11), E (D12), H (R74) and J (R76) exactly as Oversight did, plus callouts 2 (C37) and A (C53) under the stricter combined edge+centre rule.

### F.Fab moves

C, D, E, H and J (and, so the same checker is clean, 2 and A) were moved to axis-aligned 1.0 / 0.15 mm slots on the north-west side of their own parts, still as the same 1-character callouts, with no leader lines. Each slot is strictly closer to its own part than to any neighbour on pads, outline-hull and origin (bbox-edge and bbox-centre). No slot also passed the optional courtyard metric for H and J (the courtyards of D10/D9 overlap those Voronoi cells); official outline remains the fab+pads hull, matching Oversight. The key table is unchanged.

On this lock the checker reports: 244 full refs + 20 callouts, 0 official callout closer failures, 0 body / text / off-board failures. Pre-existing and unchanged: U16 is closer to R90 on bbox-edge-to-pads (0.505 vs 0.253) — this was already true on 4f800378 and was not in Oversight's U15-cluster fail list, so it was left alone; C59 inherited outline-marginal vs C58; 15 large-package full refs fail origin-only (including U15, U13, U11).

The U15 / JTAG diode cluster was plotted from this lock (F.Fab + Edge.Cuts + F.SilkS outlines, silk texts hidden in memory, aux origin off, 1:1, A3) and rendered at 400 dpi. C sits by D9, D by D11, E by D12, H by R74 and J by R76; none of them still read as R76, R75, R74, J14/D10 or D11/C52. Crop: `/tmp/exec-4f800378b/assembly/jtag-400.png` (wider companion `jtag-400w.png`).

### Release files

New read-only lock `usbmove/_lock_91ddb082.kicad_pcb`, promoted only to `usbmove/bkm-68x-simple.kicad_pcb`. `_lock_4f800378`, `_lock_a2fe503d` and earlier locks were not overwritten.

Gerbers were replotted with KiCad 5.1.12 into `usbmove/gerbers-kicad5` (aux origin off) from this lock and renamed to `bkm-68x-simple-*`. That directory holds only those 15 gerber/drill files plus the assembly PDF. Copper, mask, paste, silk, edge, courtyard and drill file bodies are identical to the 4f800378 replot except CreationDate / ProjectId header lines (F_Cu 1715794, F_SilkS 412839, PTH 12116). F_Fab differs, as expected (same 712014 byte size, 66 line differences). Upload zip of the gerbers and drills only: `usbmove/bkm-68x-simple-gerbers-91ddb082.zip`.

Assembly PDF (also copied into the gerber pack):

- `usbmove/assembly/bkm-68x-simple-assembly-F.pdf`
- `usbmove/gerbers-kicad5/bkm-68x-simple-assembly-F.pdf`

### Checks (run on this exact locked file)

SHA after DRC (no GUI save): `91ddb082bd26ffca425f3336412505af856e953244df213036b853a6796f3a76`.

- DRC default: 77, all ErrType 19 (U15 67, U1 8, J25 2). Unconnected pads in the DRC report: 0. Body identical to the 4f800378 DRC report.
- DRC all-errors: 77, same breakdown (body identical to default).
- Unconnected (KiCad 5.1.12 connectivity): 0.
- shorts_v2 versus `_lock_a2fe503d`: 83 HARD on both, 0 new (83/0).
- Islands: J25_VBUS, VBUS_GATE, OVP_CLAMP, OVP_PBASE, OVP_COL, OVP_REF, OVP_HYST, J25_CC1, J25_CC2, PI_5V and PI_GND are each one piece.
- Holes: via drills 0.3 mm × 193 and 0.4 mm × 159, min size 0.6 mm, min annular 0.10 mm, no duplicate vias, via centre spacing ≥ 0.6 mm.
- HDMI keepout: 0 copper in the inset interior.
- pincheck: only the known J32 face-down geometry fail (the mount is not decided; as-drawn J32 is 40/40 only for a 1:1 ribbon to a face-up Pi). U20/U22/U23/J32 net checks pass.
- F.Fab programmatic check: 264/264 assembly ids (244 full refs + 20 callouts); 0 official callout closer failures; 0 body / text / off-board failures. Method as above.
- Copper extract (segments, vias, zones, nets, module placements and pads) is identical to `_lock_4f800378`. F.SilkS gerber body is identical.

The board is not fab-ready until Card Oversight's independent audit of this lock passes.

### Note 2026-11-14 5:10 PM ET (America/New_York), _lock_91ddb082
- Oversight passed the assembly-label fix. Stale zip bkm-68x-simple-gerbers-4f800378.zip moved to _old/zips/. The only upload zip is bkm-68x-simple-gerbers-91ddb082.zip.
- Correction to the 91ddb082 write-up: 7 of the 15 origin-only refs are small parts (for example C48, D10, R12, R77, R84, R107), not large packages. J passes the courtyard metric on Oversight's measure.

### Note 2026-12-14 10:50 PM ET (America/New_York): schematic synced to board lock 91ddb082
- The schematic was brought into line with `bkm-68x-simple.kicad_pcb` (sha256 91ddb082…3a76, unchanged before and after). Tool: KiCad 5.1.12 from the localhost/kicad:5.1.12 image, run through an overlay chroot of the image layers, because podman is not installed. The netlist was exported from eeschema 5.1.12 (Tools > Generate Netlist, driven headless on Xvfb). `bkm-68x-simple.net` is that export.
- Removed: J13, J15, J16, J17 (output BNCs, video sheet), R91, R92 (Rd, pi-usb sheet).
- Added on the new sheet `usbmove-power.sch`: U24 STUSB4500QTR, Q2 AO4407C, Q4 MMBT3906, U25 TLV431CSN1T1G, D15, D16 1N4148W, J33 PD_I2C, J34 B2P-VH, C102-C105, R98-R110. J25 was moved there from pi-usb.sch. New symbol library: `usbmove.lib`.
- pi-usb.sch was redrawn with global labels named like the board nets. J32 pins 1, 2 and 4 have no net, so PI_5V is no longer on the header. The broken Conn_02x20 symbol in pi-additions.lib (its pin lines were run together, so J32 dropped out of the netlist) was rewritten.
- fpga.sch: added +3V3 and GND global labels on the U19 unit B VCC and GND pins. Before, these common pins produced extra one-pin nets.
- Result (by pad grouping, KiCad 5.1.12 export against the board's pad nets): parts 264/264, 0 on one side only, 0 value mismatches, 0 footprint mismatches, 0 pin-net mismatches. All 219 multi-pin nets have the same members and the same names. ERC: 0 errors, 39 warnings.
- Not changed: the .kicad_pcb, the gerbers, the BOM files. The netlist was not imported into the board.

### Note 2026-12-15 (America/New_York): project/card name is now Raspberry BKM68 (formerly usbmove)
- The project/card name is now **Raspberry BKM68**, formerly usbmove. Prose references to the old project name were changed to Raspberry BKM68 in README.md, bom/BOM-NOTES.md (the top current-status line), bom/TBD-proposals.md, faceplate/README.md, the sym-lib-table description text, and the text note on the USB-C PD power sheet.
- File names keep "usbmove": `usbmove-power.sch`, `usbmove.lib`, `usbmove.dcm`, and `schematic-plots/usbmove-power-wired.pdf`. The `usbmove` symbol library name was not changed. The hierarchical sheet name "usbmove power" was renamed to "Raspberry BKM68 power", and the symbol "Kit" field value "usbmove" on the 25 power-path symbols was changed to "Raspberry BKM68". `bkm-68x-simple.net` was re-exported with KiCad 5.1.12 to reflect these changes. Earlier entries in this file, in bom/BOM-NOTES.md and in OUTPUT-BNCS.md keep the historical usbmove names and paths.
- Not changed: the .kicad_pcb (sha256 91ddb082…3a76), the gerbers, the BOM CSV files. The netlist was not imported into the board.

### Note 2026-12-15 (America/New_York): off-board HDMI path documented in a schematic note
- Added a text-only note on the Pi USB sheet (`pi-usb.sch`, sheet 6/7, where the Pi connects through J32) in the empty top-right area, at (11200, 1100) mil, size 60, four lines: "HDMI: OFF-BOARD. Digital only, no HDMI copper or circuitry on this card." / "Pi 5 micro-HDMI (Type D) -> 300 mm panel-mount cable (BOM W1, Farsince FSP1003) -> HDMI Type A jack on the rear faceplate" / "(cutout 16.8 x 22.3 mm at board Y 164.25, M3 screws 29.0 mm pitch)." / "The board reserves the rear-edge box x 51.54-91.54, y 146-182.5 labelled HDMI PANEL KEEPOUT (no copper)."
- Only KiCad 5 text notes were added. No symbol, footprint, net, connector, wire or label was added. Tool: KiCad 5.1.12 eeschema from the localhost/kicad:5.1.12 image, run through the overlay chroot, used for the netlist export, ERC and plot checks.
- Result: the KiCad 5.1.12 netlist export is identical to the pre-change export and to the committed `bkm-68x-simple.net` apart from the date and source/library paths. ERC: 0 errors, 39 warnings, unchanged, and the ERC report is identical to the pre-change report apart from its date.
- Not changed: the .kicad_pcb (sha256 91ddb082…3a76, including the HDMI PANEL KEEPOUT silk), the gerbers, the BOM files, `bkm-68x-simple.net`. The netlist was not imported into the board. Nothing was pushed.

### Note 2026-12-15 (America/New_York): schematic titles renamed to "Raspberry Pi BKM 68X"
- The `Title` line in the title block of all 7 schematic sheets was renamed. The 5 original sheets (`bkm-68x-simple.sch`, `bkm-68x-video.sch`, `connectors.sch`, `fpga.sch`, `power-supply.sch`) went from `Title "BKM-68X Alternative"` to `Title "Raspberry Pi BKM 68X"`. The 2 added sheets (`pi-usb.sch`, `usbmove-power.sch`) went from `Title "BKM-68X Alternative derivative"` to `Title "Raspberry Pi BKM 68X derivative"`.
- Only those 7 `Title` lines changed (one line per file). The `Comp "L33T TEK"` fields are unchanged (undecided), as are the Comment fields, Hejnfelt's credit, the CERN-OHL-W notes, and every symbol, wire, net and text note.
- NOT changed yet: the board's front silkscreen text ("BKM-68X Alternative / (SKM-69X) / (2021) Martin Hejnfelt / www.immerhax.com" at x 170.4975, y 49.784) and the board title block. The board file is locked, so the board still carries the old wording and Hejnfelt's website.
- ERC (KiCad 5.1.12 eeschema, overlay chroot): 0 errors, 39 warnings, unchanged, and the ERC report is identical to the pre-change report apart from its date.
- Not changed: the .kicad_pcb (sha256 91ddb082…3a76), the gerbers, the BOM files, `bkm-68x-simple.net`. The netlist was not imported into the board. Nothing was pushed.

### Note 2026-12-15 (America/New_York): visuals folder added
- Added `visuals/`: 4 3D renders (`visuals/renders/`), every schematic sheet overview and close-up (`visuals/schematics/<n-sheet>/`, including the HDMI off-board note crop `6-pi-usb/01-piusb-hdmi-note.png` and the three root-sheet versions with labels drawn inside the sheet links, `1-root/*-labelled.png`), `visuals/manifest.md`, `visuals/model-assignments.csv`, and a new plain-language index `visuals/README.md`. Scratch folders (`_old-*`, `_retitled-preview`, `sch-boxed`, `work`, `p3d`, `venv`, the COPY .kicad_pcb) were not included.
- The schematic images were rendered from the wired-schematic branch. The same image set is used on both branches, as `visuals/README.md` says.
- The root and video overviews show the renamed schematic title "Raspberry Pi BKM 68X". Images are unchanged originals; the folder is about 25 MB, so nothing was downscaled.
- Not changed: the .kicad_pcb (sha256 91ddb082…3a76), the gerbers, the schematics, the BOM files. The netlist was not imported into the board. Nothing was pushed.

### Note 2026-12-15 (America/New_York): L33T TEK removed from schematic title blocks
- The `Comp` (company) line in the title block of all 7 schematic sheets was changed from `Comp "L33T TEK"` to `Comp ""`, so the company field now plots blank. No GitHub link or other text was added, because that branding change is not approved yet.
- Only those 7 `Comp` lines changed (one line per file). The Title lines, Date, Rev, Comment fields (including `Comment1 "Derivative. CERN-OHL-W. Additions are not Martin Hejnfelt's."` on `pi-usb.sch` and `usbmove-power.sch`), Hejnfelt's credit, the CERN-OHL-W notes, and every symbol, wire, net and text note are unchanged.
- Not changed: the .kicad_pcb (sha256 91ddb082…3a76; its title block still says "L33T TEK / www.immerhax.com" because the board is locked), the gerbers, the BOM files, `bkm-68x-simple.net`. The netlist was not imported into the board. Nothing was pushed.

### Note 2026-12-15 (America/New_York): labelled schematic sheet images added
- Added a labelled overview picture (`00-overview-labelled.png`) for each of the 7 schematic sheets under `visuals/schematics/`, refreshed the existing sheet overview pictures, and linked the labelled overviews from `visuals/README.md`. The labelled overviews mark the blank title-block fields, such as "Company: (blank)".
- Why: so each schematic sheet can be understood at a glance from a labelled picture, and so the pictures match the schematic title blocks after "L33T TEK" was removed from the company field.
- Not changed: the .kicad_pcb (sha256 91ddb082…3a76), the schematics, the gerbers, the BOM files, the netlist and the README pictures in `docs/images/`.

### Note 2026-12-15 (America/New_York): Pi 5 mounted renders and A20 fit visuals added
- Added three illustrative renders of a Raspberry Pi 5 mounted face-up on the card (`visuals/renders/05-pi5-mounted-angled.png`, `06-pi5-mounted-side.png`, `06-pi5-mounted-side-dims.png`), three reference pictures about the Sony BVM-A20 option slots (`visuals/fit/`), a fit visuals guide and a sources note, and linked them all from `visuals/README.md`.
- Why: to show how the Pi 5 sits on the card and to gather the reference pictures for checking whether the card with the Pi fits in the A20 option slot. The fit is NOT VERIFIED: the A20 slot width has not been measured, and the standoff height in the renders is a 12 mm placeholder.
- Not changed: the .kicad_pcb (sha256 91ddb082…3a76), the schematics, the gerbers, the BOM files, the netlist and the README pictures in `docs/images/`.

### Note 2026-12-16 (America/New_York): project pictures added to the README
- Added seven pictures in `docs/images/`: illustrative 3D renders of the board (angled view, top view, and a Raspberry Pi 5 mounted face-up), labelled overview pictures of the root, Pi USB and Raspberry BKM68 power schematic sheets, and the before/after picture of the J32 relocation experiment.
- Updated `README.md` with a visual overview near the top that shows these pictures, so visitors and reviewers can immediately see the board layout, the schematic overviews and the current J32 work on the repository front page. The README notes that the 3D renders are illustrative, and that the J32 west-side relocation is an in-progress experiment on a board copy. All existing README text, links and the license and credit were kept.
- The three large renders were scaled down to 1800 pixels wide so the page loads faster. The schematic pictures and the J32 picture are unchanged copies at full resolution.
- Not changed: the .kicad_pcb (sha256 91ddb082…3a76), the schematics, the gerbers, the BOM files and the netlist. The netlist was not imported into the board.

### Note 2026-12-16 (America/New_York): cleaned-up J32 west-side board copy and updated before/after image
- What changed: Added the cleaned-up experimental west-side J32 board copy (`experiments/j32-move/bkm-68x-j32moved.kicad_pcb`, sha256 b7e654bc…1879) and updated the J32 before/after comparison image so it shows the tidied traces. The existing README picture `docs/images/14-j32-moved-before-after.png` was replaced with the cleaned-up comparison, which also updates it on the EEVblog opening post because that post loads the picture from this path, and the same picture was added to the visuals folder as `visuals/renders/15-j32-moved-tidied-before-after.png`.
- Why: The experiment moves the 40-pin DPI header J32 beside the Pi on the west side, so the Raspberry Pi 5 can stay face-up and the total stack height stays under 25 mm. The copy was cleaned up so the rerouted traces are neater and both ground islands are reconnected before anyone reviews it.
- What changed in the board copy: Both disconnected ground islands were fixed with one 0.6 mm / 0.3 mm-drill GND via each, at (157.1, 176.5) for the U22/C101/R97 island and at (175.4, 140.8) for the J29 island, and the zones were refilled in KiCad 5.1.12. Jagged DPI and PI_GND traces were straightened into 0/45/90 degree runs, so segments under 0.3 mm dropped from 206 to 39 (the original board has 38). KiCad 5.1.12 DRC shows 0 unconnected items (down from 2) and 77 pre-existing pad-to-pad errors, unchanged. The 22 video/sync lines are 2088.44 mm with 33 vias (was 1783.17 mm / 24 vias), PI_GND is 782.66 mm with 65 vias (was 746.83 mm / 61 vias), and the whole board has 8330 tracks and 367 vias (was 8299 tracks / 352 vias).
- Not changed / status: The real board file `bkm-68x-simple.kicad_pcb` (sha256 91ddb082…3a76) is completely untouched. This copy is experimental and NOT fab-ready until an independent audit, a check of the real cable ribbon orientation, and an A20 slot fit measurement are completed.

### Note 2026-12-16 (America/New_York): new 3D renders of the final J32 layout, and wording update
- What changed: The three board renders were made again from the relocated board file, so they now show the final layout with the 40-pin Pi header J32 on the west side beside the Raspberry Pi 5, both new ground vias, and the straightened traces. Replaced, with the same file names so the README and the EEVblog post links keep working: `docs/images/01-hero-angled.png` (1800 x 1200), `docs/images/02-top.png` (1800 x 1800), `docs/images/05-pi5-mounted-angled.png` (1800 x 1200, Pi 5 face-up with a ribbon from J32 up to the Pi), and the same three files in `visuals/renders/`. `docs/images/14-j32-moved-before-after.png` already shows the tidied traces and was left as is.
- What changed: The relocated board file moved from `experiments/j32-move/bkm-68x-j32moved.kicad_pcb` to `j32-relocated/bkm-68x-j32moved.kicad_pcb` (file contents unchanged, sha256 b7e654bc…1879). `README.md`, `visuals/README.md` and `visuals/manifest.md` now describe the west-side J32 position beside the Pi as the final layout. The earlier notes in this file that call it an experiment are kept as history.
- Why: Moving J32 beside the Pi is the design decision for this board, not a trial, so the front page pictures and wording should show the board as it is being built.
- How: Same picture pipeline as before: 3D models assigned on a copy, exported with KiCad 5.1.12 kicad2step, copper/mask/silk plotted with KiCad 5.1.12, rendered in Blender 4.2 Cycles. The renders are illustrative, and some 3D models are stand-ins as listed in `visuals/README.md`.
- Not changed: `bkm-68x-simple.kicad_pcb` (sha256 91ddb082…3a76) is untouched. The schematics and the three schematic overview pictures are unchanged, because moving J32 on the board does not change any connections. The board is still not ready to manufacture until the open checks in the status section are done.

### Note 2026-12-17 (America/New_York): 5 mm standoff Pi 5 renders, A20 slot insertion render, review layer images and README reordering
- What changed: The Raspberry Pi 5 mounted renders were made again with the Pi on 5 mm standoffs instead of the earlier 12 mm placeholder, so they now show the planned stack height (top of the Pi about 22.5 mm above the card, about 24.1 mm including the 1.6 mm PCB). Replaced `docs/images/05-pi5-mounted-angled.png` and `visuals/renders/05-pi5-mounted-angled.png`, and replaced `visuals/renders/06-pi5-mounted-side.png` and `visuals/renders/06-pi5-mounted-side-dims.png`. Added the side views to the README pictures as `docs/images/06-pi5-mounted-side.png` and `docs/images/06-pi5-mounted-side-dims.png`.
- What changed: Added a new illustrative 3D render of the Raspberry Pi BKM 68X card (west-side J32, Pi 5 on 5 mm standoffs, ribbon, 2-wire power lead and the custom rear faceplate with 4 BNCs, USB-C and the HDMI opening) shown partly slid into the open rear option slot of a Sony BVM-A20 monitor: `docs/images/07-bvm-a20-slot-insertion.png` and `visuals/renders/07-bvm-a20-slot-insertion.png`. The monitor, slot bay, faceplate, standoffs, ribbon and power lead are simplified models, and the physical fit in the A20 slot has not been checked.
- What changed: Added 13 review images in `docs/images/review-layers/`, plotted with KiCad 5.1.12: six PCB views of the relocated 2-layer board (front copper, back copper, front and back silkscreen/assembly, top and bottom composite) and the seven schematic sheets (root, video, connectors, power supply, FPGA, Pi USB, Raspberry BKM68 power).
- What changed: Reordered `README.md` so the title, status line and "What this board is" come first, followed by the visual overview (board renders, Pi 5 on 5 mm standoffs, A20 slot insertion, schematic overviews and the J32 before/after picture), then a new "PCB layers and schematic sheets" section with the 13 review images. In "Next steps", item 2 now reads "Independent design review before manufacturing" instead of the earlier wording. The files table now lists `docs/images/review-layers/`.
- Why: so the front page shows the planned 5 mm standoff height and the card going into the monitor, and so reviewers can see every PCB layer and schematic sheet directly on the page without digging through the project files.
- Not changed: `bkm-68x-simple.kicad_pcb` (sha256 91ddb082…3a76) is untouched. The schematics, the relocated board file, the gerbers, the BOM files and the netlist are unchanged. The board is still not ready to manufacture until the open checks in the status section are done.

## 2026-12-17 (later): README intro, low-standoff angled render, and locked-in decisions

- **Why:** Clarified the project's purpose right up front in `README.md`, fixed the `ILLUSTRATIVE` badge padding and cache-busted the 5 mm standoff angled Pi 5 render (`docs/images/05-pi5-mounted-angled-5mm.png`), replaced personal name references with `Bitfl0p`, and recorded the hardware decisions locked in during review.
- **What changed:**
  - Rewrote **What this board is** in `README.md` to explain clearly that the card mounts a Raspberry Pi 5 onto a Sony BVM-A CRT input card so you can emulate and play retro games from multiple consoles without external consoles, and removed the board outline dimensions from the intro.
  - Added `docs/images/05-pi5-mounted-angled-5mm.png` (and refreshed `docs/images/05-pi5-mounted-angled.png` and `visuals/renders/05-pi5-mounted-angled.png`) with the 5 mm low standoffs and clean badge padding.
  - Recorded locked-in decisions in `README.md`: face-up Pi 5 on 5 mm standoffs, shrouded keyed 40-pin box header for J32, 18 AWG wire for J34, LCSC C172724 for U20 (ADV7123-compatible footprint), and hybrid split for out-of-stock parts (in-stock JLCPCB drop-in for `U9`; genuine `U1`, `U17`, `H1/H2` from DigiKey/Mouser).
  - Left `bkm-68x-simple.kicad_pcb` (lock `91ddb082`) untouched.

## 2026-12-17 (badge fix): Clean ILLUSTRATIVE badge on 5 mm angled Pi 5 render

- **Why:** Fixed the `ILLUSTRATIVE` label box padding on the 1800x1200 5 mm standoff angled render (`docs/images/05-pi5-mounted-angled-5mm.png`, `docs/images/05-pi5-mounted-angled.png`, `visuals/renders/05-pi5-mounted-angled.png`).

## 2026-12-17 (review Gerbers for the relocated board)

- **What changed:** Plotted fresh Gerbers and drill files from the latest relocated board file `j32-relocated/bkm-68x-j32moved.kicad_pcb` (40-pin Pi header J32 on the west side beside the Pi) and added them as `j32-relocated/bkm-68x-j32moved-gerbers.zip`. Plotted with KiCad 5.1.12 using the same settings and file naming as the earlier zip: 13 Gerber layers (F.Cu, B.Cu, F.Mask, B.Mask, F.SilkS, B.SilkS, F.Paste, B.Paste, F.CrtYd, B.CrtYd, F.Fab, B.Fab, Edge.Cuts) plus separate metric Excellon PTH and NPTH drill files. The board outline in the new Edge.Cuts file is the same as before. The earlier `bkm-68x-simple-gerbers-91ddb082.zip` is kept unchanged.
- **Why:** The only Gerber zip in the repository was plotted from the earlier locked board, before J32 moved to the west side. These new files back up the manufacturing outputs of the current relocated layout on GitHub so they cannot be lost.
- **Review images:** The PCB copper, silkscreen and composite views in `docs/images/review-layers/` were made from this same relocated layout, so they show what these Gerbers contain.
- **README:** The Files table and the Status section now list the relocated board file and the new Gerber zip as the latest relocated board and its review-only Gerbers.
- **Status:** These Gerbers are review-only, NOT ready to manufacture and not for ordering. Still pending: the shrouded keyed J32 footprint, the board silkscreen name pick, the TBD BOM picks, the Card Oversight audit and the physical BVM-A20 slot fit check.
- **Not changed:** `bkm-68x-simple.kicad_pcb` (sha256 91ddb082...3a76), `j32-relocated/bkm-68x-j32moved.kicad_pcb`, the schematics, the BOM files and the earlier Gerber zip are untouched.

## 2026-12-17 (audio note and SW1/SW2 note)

- **What changed:** Added an **Audio** section to `README.md`. It explains that the Raspberry Pi 5 has no 3.5 mm audio jack, and that its 40-pin GPIO header shares the standard hardware I2S audio pins (`GPIO18-21`) and PWM audio pins (`GPIO12-13`) with DPI video. Analog audio is therefore handled with no PCB layout changes, using an off-the-shelf USB-to-3.5 mm audio adapter plugged into a Pi 5 USB port plus a short panel-mount 3.5 mm extension cable to the rear faceplate, the same approach used for the panel-mount HDMI extension.
- **What changed:** Added a short **SW1 and SW2** note to `README.md`: the two buttons (`FORCE_VIDEO` / `FORCE_VIDEO2`) are carried over from Martin Hejnfelt's original `bkm-68x-simple` board and are commented out ("empty for now") in his released FPGA Verilog (`skumlos/bkm-68x-fpga`), so they can be left unpopulated if desired.
- **Why:** The onboard audio redesign was dropped because the Pi 5 cannot send standard audio over the 40-pin header while DPI video is running. The USB audio adapter and panel-mount extension give analog audio at the rear faceplate without redrawing the board. The switch note answers what SW1 and SW2 are for.
- **Not changed:** The PCB (`bkm-68x-simple.kicad_pcb`, sha256 91ddb082...3a76), the relocated board, the schematics, the netlist, the Gerbers, the BOM and all existing renders and images are unchanged. The board is still not ready to manufacture.

## 2026-12-17 (J32 shrouded box header shifted 3.5 mm south)

- **What changed:** In `j32-relocated/bkm-68x-j32moved.kicad_pcb`, J32 (the 40-pin Pi ribbon header on the west side beside the Pi) now uses the outline of the shrouded keyed 2x20, 2.54 mm box header (BOOMELE C9138, body 58.46 x 8.90 mm). The silkscreen, fab outline and courtyard come from the KiCad 5.1.12 footprint `Connector_IDC:IDC-Header_2x20_P2.54mm_Vertical`. Pad 1 stays square, and a PIN1 arrow and a KEY mark show pin 1 and the key notch, which faces east toward the Pi. The pads, drill sizes and nets are the same as before.
- **What changed:** J32 moved 3.5 mm south (pin 1 from (99.02, 206.13) to (99.02, 209.63) mm). All 30 connected J32 pins (22 DPI signals and 8 PI_GND) were re-routed. The tracks next to the header moved with it, and each DPI track rejoins its old path to U20 with a short 45-degree jog between x 101.0 and 104.5 mm. Pins 1, 2 and 4 are still unconnected. The copper pours were refilled. The "5V 5A to Pi" label of J34 was turned to run beside J34 so it no longer sits on the J32 outline.
- **Why:** The shrouded header is wider than the bare pin header. At the old position its body would have overlapped the J34 power connector (courtyards by 3.03 mm). After the move, the J32 body clears the J34 body by 1.47 mm and the courtyards are 0.47 mm apart. The J32 body is 2.91 mm from the M2.5 standoffs at H3/H5 and 2.30 mm from the Pi 5 board edge.
- **Checks (KiCad 5.1.12):** DRC with zones refilled shows 0 unconnected pads and 0 unrouted connections. The 77 "pad too close to pad" items are all at J25, U1 and U15 and are the same as in the report from before the move. There are none at J32, J34 or on the new tracks, and no courtyard overlaps.
- **Regenerated:** `j32-relocated/bkm-68x-j32moved-gerbers.zip` (same 15 files: 13 Gerber layers plus PTH and NPTH drill files) and the PCB review images in `docs/images/review-layers/` (`pcb-01` and `pcb-04` to `pcb-08`). Added `docs/images/15-j32-shrouded-clearance.png`, a close-up plot of J32 and J34 with the measured clearances:

  ![J32 shrouded box header shifted 3.5 mm south, clearing J34](docs/images/15-j32-shrouded-clearance.png)

- **Status:** Still review-only, NOT ready to manufacture and not for ordering until the Card Oversight audit, the ribbon pin-1 orientation check and the physical BVM-A20 slot fit check are done. The 3D renders were not made again, so they show J32 at its earlier spot 3.5 mm further north.
- **Not changed:** `bkm-68x-simple.kicad_pcb` (sha256 91ddb082...3a76), the schematics, the netlist, the BOM files and the earlier `bkm-68x-simple-gerbers-91ddb082.zip` are untouched.

## 2026-12-17 (Option E silkscreen title on the relocated board)

- **What changed:** In `j32-relocated/bkm-68x-j32moved.kicad_pcb`, the front silkscreen title near the top edge, at (170.50, 49.78) mm, was changed to the approved 4-line Option E text. It replaces the original text "BKM-68X Alternative" / "(SKM-69X)" / "(2021) Martin Hejnfelt" / "www.immerhax.com". The new text, in the same 3 mm size and the same spot, reads:

  ```
  Raspberry Pi BKM 68X
  for Sony A-Series BVMs
  derived from Martin Hejnfelt (2021)
  Bitfl0p 2026
  ```

  All four lines are centered on the same vertical axis (x = 170.50 mm), the same way the original four lines were centered. The old title-block company field "L33T TEK / www.immerhax.com" was cleared.
- **Why:** The board should carry its new name, say which monitors it is for, and credit Martin Hejnfelt's 2021 design it is derived from, without the old L33T TEK / immerhax wording.
- **Checks (KiCad 5.1.12):** The plotted silkscreen does not touch any pads, holes, vias, other silkscreen or component outlines. The nearest pad, hole or via opening is 20.8 mm away, the nearest other silkscreen (the J26 labels) is 10.4 mm away, the nearest courtyard is 33.3 mm away, and the top board edge is 6.9 mm away. DRC with zones refilled shows 0 unconnected pads and 0 unrouted connections. The 77 "pad too close to pad" items are all at J25, U1 and U15 and are exactly the same as in the report from before this change. No copper, tracks, pads or footprints were changed.
- **Regenerated:** `j32-relocated/bkm-68x-j32moved-gerbers.zip` (same 15 files: 13 Gerber layers plus PTH and NPTH drill files; only the front silkscreen layer differs apart from the plot date) and the PCB review images in `docs/images/review-layers/` (`pcb-01` and `pcb-04` to `pcb-08`). Added `docs/images/16-silkscreen-title.png`, a close-up of the plotted front silkscreen with the new title:

  ![Option E silkscreen title on the relocated board](docs/images/16-silkscreen-title.png)

- **Status:** Still review-only, NOT ready to manufacture and not for ordering until the Card Oversight audit, the ribbon pin-1 orientation check and the physical BVM-A20 slot fit check are done.
- **Not changed:** `bkm-68x-simple.kicad_pcb` (sha256 91ddb082...3a76), the schematics, the netlist, the BOM files, the 3D renders and the earlier `bkm-68x-simple-gerbers-91ddb082.zip` are untouched.


## 2026-12-18 — 4-layer stackup, onboard 5.1 V / 5 A synchronous PD buck converter, and 0 DRC errors (`j32-relocated/bkm-68x-j32moved.kicad_pcb`)

- **What changed:**
  1. **Upgraded PCB from 2 layers to 4 layers (JLCPCB 1.6 mm `JLC04161H-7628` stackup):**
     - `F.Cu`: primary signals, components, and the new buck power stage.
     - `In1.Cu`: full-board **solid, unbroken `GND` plane** directly beneath `F.Cu`, providing a continuous ground return reference under all 22 `J32` → `U20` (`ADV7123`) DPI traces and the analog video output path, stitched with 16 `GND` vias along the DPI corridor.
     - `In2.Cu`: dedicated low-impedance power distribution pours (`VBUS_PD`, `PI_5V`, local `PI_GND` buck return, and `+3V3` under the FPGA) surrounded by a full-board `GND` fill for copper balance and shielding.
     - `B.Cu`: secondary signals, `GND` pour, and stitching vias.
  2. **Added onboard USB-C PD → 5.1 V / 5 A synchronous buck converter (`U26` + `L1`):**
     - Selected **SCT2450STER** (LCSC `C509400`, ESOP-8 with exposed thermal pad, 3.8–36 V input, 5 A continuous output, 500 kHz, ~92% efficiency) paired with a shielded **TAI-TECH TMPC1004H-4R7MG-D** 4.7 µH / 10 A Irms / 17 A Isat molded power inductor (`L1`, LCSC `C155155`), 2× 22 µF 35 V input ceramics (`C106`/`C107`) + 100 nF HF bypass (`C108`), 4× 22 µF 16 V output ceramics (`C109`–`C112`, 88 µF total), feedback divider tuned to **5.106 V** (`R111 = 54.9 kΩ`, `R112 = 10.2 kΩ`), EN/UVLO divider (`R114 = 174 kΩ`, `R115 = 42.2 kΩ`), RT resistor (`R113 = 200 kΩ`), COMP network (`R116 = 33.2 kΩ`, `C114 = 3.3 nF`, `C115 = 22 pF`), and bootstrap cap (`C113 = 100 nF`).
     - Placed in the open 32 × 27 mm bay north of the Pi 5 footprint (`x = 114..147, y = 118..141`), clear of the Pi 5 standoffs, HDMI keepout, and analog video output stage, with 6 thermal vias under `U26`'s exposed pad.
     - **Isolated `VBUS_PD` from `PI_5V`:** reassigned `Q2` (`AO4407C`) drain pads 5–8 to `VBUS_PD` and removed all 11 legacy direct `Q2` → `PI_5V` tracks/vias so high-voltage USB-C PD input cannot short to the 5 V rail.
     - **Updated OVP threshold:** changed `R105` from `75 kΩ` (5.89 V trip) to **`340 kΩ` 1% 0805** (LCSC `C17636`), raising the `U25` (`TLV431`) OVP clamp to **22.32 V** so 9 V, 12 V, 15 V, and 20 V USB-C PD profiles operate cleanly while protecting `Q2` (30 V) and the 35 V input caps.
     - **STUSB4500 (`U24`) NVM note:** factory-default PDOs (5 V / 15 V / 20 V) are safe for initial bring-up; for full 5.1 V / 5 A continuous output from any ≥30 W USB-C PD charger, program `U24` via `J33` to PDO2 = 12 V / 3 A (36 W), PDO3 = 15 V / 3 A (45 W), with 9 V / 3 A (27 W) fallback.
  3. **Cleared all 77 inherited KiCad DRC errors (`77 → 0`):**
     - All 77 inherited errors were `ErrType(19): Pad too close to pad` on rotated fine-pitch footprints (`U15`: 67, `U1`: 8, `J25`: 2) against the 0.20 mm global rule. Set `0.15 mm` local pad clearance on `U15`, `U1`, and `J25` (conservative vs JLCPCB's 0.09 mm 4-layer minimum) while keeping the 0.20 mm default clearance everywhere else.
     - Verified with KiCad 5.1.12 DRC (saved in `j32-relocated/bkm-68x-j32moved-drc.rpt`): **0 DRC errors, 0 unconnected pads, 0 unrouted connections** across all 281 footprints.
- **Why:** Implements the three community-review upgrades (`jorge0` on EEVblog and `r/PrintedCircuitBoard`) greenlit by `Bitfl0p` so any standard USB-C PD charger can deliver full 5 V / 5 A to the Raspberry Pi 5, the 22 parallel DPI video traces have an unbroken ground return plane, and the board passes KiCad 5.1.12 DRC cleanly before manufacturing review.
- **Regenerated & updated:**
  - `j32-relocated/bkm-68x-j32moved.kicad_pcb` (sha256 `94338410...6280`)
  - `j32-relocated/bkm-68x-j32moved-drc.rpt` (official 0-error KiCad 5.1.12 DRC report)
  - `j32-relocated/bkm-68x-j32moved-gerbers.zip` (17 files: `F_Cu`, `In1_Cu`, `In2_Cu`, `B_Cu`, masks, silkscreens, pastes, courtyards, fab, `Edge_Cuts`, `PTH.drl`, `NPTH.drl`)
  - `bom/BOM.csv`, `bom/jlc-BOM.csv`, `bom/jlc-CPL.csv`, `bom/BOM-NOTES.md` (18 new buck components + `R105` updated to `340k`)
  - `README.md` (updated for 4-layer stackup, 5.1 V / 5 A buck, 0-DRC status, new images, and cleared completed silkscreen open item)
  - `docs/images/review-layers/pcb-01` through `pcb-08` (including new `pcb-02-In1_Cu_GND.png` and `pcb-03-In2_Cu_PWR.png`)
  - `docs/images/17-4layer-in1-gnd-dpi-plane.png`, `docs/images/18-buck-5v5a-closeup.png`, `docs/images/19-drc-zero-errors.png`:

  ![Unbroken In1.Cu GND plane under all 22 J32 to ADV7123 DPI traces](docs/images/17-4layer-in1-gnd-dpi-plane.png)

  ![Onboard 5.1 V / 5 A synchronous buck converter close-up](docs/images/18-buck-5v5a-closeup.png)

  ![KiCad 5.1.12 DRC verification: 0 errors, 0 unconnected pads](docs/images/19-drc-zero-errors.png)

- **Not changed:** `bkm-68x-simple.kicad_pcb` (sha256 `91ddb082bd26ffca425f3336412505af856e953244df213036b853a6796f3a76`), `bkm-68x-simple-gerbers-91ddb082.zip`, and the legacy schematic sheets (`*.sch` — still synced to lock `91ddb082`; schematic capture sync for the new buck stage remains on the pre-fab checklist).

## 2026-12-18 — Pre-fab checks complete (J32 ribbon CAD check, buck schematic sync, TBD BOM resolved, A20 stack-height budget)

Completed all remaining software, CAD, and BOM pre-fab tasks on `main` (`bkm-68x-simple.kicad_pcb` lock `91ddb082` and `j32-relocated/bkm-68x-j32moved.kicad_pcb` 4-layer board both verified untouched):

- **J32 shrouded header & 1:1 IDC ribbon pin-1 verification (`docs/images/20-j32-ribbon-pin1-check.png`):** Verified `J32` pad coordinates (`Pin 1 = (99.02, 209.63)`, `Pin 2 = (96.48, 209.63)`, `Pin 39 = (99.02, 161.37)`, `Pin 40 = (96.48, 161.37)`) and east-side keyway notch (`x = 101.0..102.3`, odd-pin side) against a face-up Raspberry Pi 5. Both face-up headers share identical handedness (East = odd, West = even, South = Pin 1/2, North = Pin 39/40), confirming a **40/40 exact 1:1 match** with a standard straight-through 40-pin 2.54 mm IDC ribbon cable (e.g., Adafruit `#1988`, 10–15 cm, both polarizing bumps facing East, red stripe Wire 1 on South edge). Added diagram and 30-second physical multimeter check steps.
- **Schematic sync for the 5.1 V / 5 A synchronous buck stage (`usbmove-power.sch`, `usbmove.lib`, `bkm-68x-simple-cache.lib`):** Added `SCT2450STER` (`U26`) and `L` (`L1`) symbols; updated `Q2` drain global labels to `VBUS_PD`, raised `R105` to `340k` (22.32 V OVP), and added `U26`, `L1`, `C106–C115`, and `R111–R116` with exact footprints, values, LCSC numbers, and net names matching `j32-relocated/bkm-68x-j32moved.kicad_pcb`. Verified clean load in KiCad 5.1.12 `eeschema`.
- **Resolved all remaining TBD BOM picks (`bom/BOM.csv`, `bom/jlc-BOM.csv`, `bom/BOM-NOTES.md`):** Filled every remaining TBD and blank LCSC cell against the exact PCB footprints — `C18/C26` (`RYHV10V330UF6*7`, LCSC `C48970624`), `J1–J4` (Amphenol RF `031-71043-1`, 75 Ω right-angle THT BNC), `J32` (ZHOURI `DC3-2.54-40PAS`, LCSC `C5156665`), `R93` (UNI-ROYAL `0805W8F5360T5E`, LCSC `C17746`), `SW1/SW2` (Littelfuse/C&K `PTS645VL58-2 LFS`, `C221892`), and `U23` (Nexperia `74LVC1G02GW,125`, LCSC `C353856`). Zero TBD placeholders remain.
- **Sony BVM-A20 stack-height budget (`README.md`):** Documented the full vertical breakdown: 1.60 mm PCB + 5.00 mm standoffs + 17.50 mm Pi 5 = **24.10 mm** total (0.90 mm under the 25.0 mm single-slot envelope), `J32` + mated IDC ribbon = 15.10 mm, Pi 5 GPIO + low-profile IDC ribbon + bend = 21.7–23.2 mm. Only external/physical gates remain before manufacturing: Card Oversight audit, 30-second physical ribbon continuity check on arrival, and physical A20 slot test-fit.

---

## 2026-12-18 (Pre-Fab Audit Blocker Fixes — U25 36 V OVP, Duplicate Drill, Buck Copper Pours, STUSB4500 Bring-Up)

### What changed and why (plain English)
- **Fixed 20 V USB-C PD overvoltage risk on `U25` (CRITICAL):** Replaced `U25` (`TLV431CSN1T1G`, rated 16 V recommended / 18 V absolute max, which would be overstressed by a 20 V PD charger) with **Texas Instruments `TL432AIDBZR`** (LCSC `C82720`, SOT-23-3 DBZ, rated **36 V recommended / 37 V absolute max**, `Vref = 2.495 V ±1%`, exact drop-in **Pin 1 = REF, Pin 2 = Cathode, Pin 3 = Anode** match for `U25`'s PCB pads). Rescaled the OVP divider to **`R105 = 78.7 kΩ`** (`C26012`), **`R108 = 10 kΩ`** (`C17414`), and **`R109 = 680 kΩ`** (`C17797`), giving a **22.29 V typical OVP trip** (21.52–23.07 V worst-case) and **20.31 V typical release** (**1.98 V hysteresis**, tightened from 8.98 V), with `3.75–4.17 mA` cathode current through `R106` (well above the 1.0 mA regulation minimum). Updated PCB, `usbmove-power.sch`, `bom/BOM.csv`, and `bom/jlc-BOM.csv`.
- **Removed CAM/fab-blocking duplicate drill at `(104.5000, 125.0000)`:** Removed the stacked `0.6/0.3 mm` `PI_GND` via sitting directly on top of the `0.8/0.4 mm` `PI_GND` via at `(104.5, 125.0)`. Audited all 648 PCB drills and all 777 plotted Excellon `.drl` hits: **0 duplicate or close (<0.25 mm) drills** remain board-wide.
- **Widened high-current buck copper (`BUCK_SW` and `VBUS_PD`):** Upgraded `BUCK_SW` (`U26` Pin 8 → `L1` Pin 1, previously `1.20 mm`) to a **`3.70 mm` wide `F.Cu` copper pour** (with a `2.80 mm` spine) for low temperature rise and low EMI at 5 A continuous / 6+ A peak. Widened the `VBUS_PD` entry into `U26` Pin 2 (previously `0.80 mm × 3.10 mm`) with a **`1.90–2.50 mm` `F.Cu` pour** and `2.0 mm → 1.8 mm → 1.2 mm` tapered feed (`0.60 mm` stub only `< 0.5 mm` outside the SOIC-8 pad) while nudging `BUCK_EN` south for full clearance.
- **Documented `STUSB4500` NVM programming & `U26` UVLO bring-up:** Added prominent callouts in `README.md` and `bom/BOM-NOTES.md` explaining that factory-default unprogrammed `STUSB4500QTR` caps at 20 W (`5 V/1.5 A`, `15 V/1.5 A`, `20 V/1.0 A`) and must be programmed via `J33` before powering a Pi 5 at 5 A, and that `U26` EN UVLO (`R114 = 174 kΩ` / `R115 = 42.2 kΩ`: `VIN_ON ≈ 6.06 V`, `VIN_OFF ≈ 5.09 V`) intentionally keeps the buck off on a 5 V-only non-PD charger.
- **Re-verified & replotted everything in KiCad 5.1.12:** Official KiCad 5.1.12 GUI DRC passes with **0 DRC errors** and **0 unconnected pads** (`j32-relocated/bkm-68x-j32moved-drc.rpt`); replotted the 17-file 4-layer Gerber + drill zip (`j32-relocated/bkm-68x-j32moved-gerbers.zip`); regenerated `docs/images/18-buck-5v5a-closeup.png`, `docs/images/19-drc-zero-errors.png`, and `docs/images/review-layers/`; master `bkm-68x-simple.kicad_pcb` remains untouched (`sha256: 91ddb082bd26ffca425f3336412505af856e953244df213036b853a6796f3a76`).

---

## 2026-12-18 — J32 DPI ribbon cable chosen: Assmann WSW `H3CCH-4006M`

### What changed and why (plain English)
- **What changed:** The 40-pin ribbon cable that runs from `J32` on the card to the Raspberry Pi 5's 40-pin GPIO header now has a chosen part: **Assmann WSW Components `H3CCH-4006M`** (DigiKey `H3CCH-4006M-ND`, [DigiKey listing](https://www.digikey.com/en/products/detail/assmann-wsw-components/H3CCH-4006M/1218572)). It is a 40-position (2×20), 0.100" (2.54 mm) connector pitch, 0.050" (1.27 mm) cable pitch, socket-to-socket IDC cable, 6.00" (152.4 mm) long, with a polarizing key, gold flash contacts, no strain relief (which keeps the stack height low inside the A20 slot), and a color-coded multi-color rainbow ribbon (`HHKC40H/AE40M/HHKC40H`). Price and stock checked Dec 18, 2026: **USD 2.18 each, 300 in stock at DigiKey** (immediate ship). Alternate: Adafruit `1988` (~6" black ribbon with white Pin-1 wire, 26 AWG stranded, USD 2.95 at DigiKey / 192 in stock at Mouser `485-1988`).
- **Why:** The earlier pre-fab checklist still left the ribbon cable open and asked for a physical multimeter check of the ribbon's Pin-1 orientation. Picking one specific cable with clear Pin-1 markings settles that.
- **Where it was recorded:** Added as off-board row `W6` in `bom/BOM.csv` and as a new section in `bom/BOM-NOTES.md`; named as the chosen ribbon cable in the `README.md` J32 ribbon section and pre-fab checklist. `bom/jlc-BOM.csv` and `bom/jlc-CPL.csv` were not changed, so the JLCPCB assembly BOM format is untouched.
- **Status:** J32 ribbon selection & Pin-1 orientation item — **Resolved (pending order of Assmann `H3CCH-4006M`)**. Ordering Assmann `H3CCH-4006M` (with its rainbow wire coloring and molded Pin-1 triangle) fully resolves the J32 ribbon orientation check, with **no multimeter continuity check required**. `J32`'s shrouded box header keys the board-side end, and the only manual step is aligning Wire 1 to Pin 1 on the unshrouded Raspberry Pi 5 GPIO header end (Pin 1 is South-East on both headers).
- **Signal only: standard 0.050" ribbon wire (26–28 AWG) is adequate for the 3.3 V DPI digital video signals, sync, I2C, and ground. It is **not** for carrying 5 A Pi 5 power; the 5 A Pi power stays on the dedicated 18 AWG `J34` lead.**
- **Reference diagram:** `docs/images/20-j32-ribbon-pin1-check.png` (existing J32 shrouded header and 1:1 IDC ribbon Pin-1 diagram, reused here; no image was changed).

![J32 shrouded 40-pin box header and 1:1 IDC ribbon pin-1 verification diagram](docs/images/20-j32-ribbon-pin1-check.png)

- **Not changed:** `bkm-68x-simple.kicad_pcb`, `j32-relocated/bkm-68x-j32moved.kicad_pcb`, all Gerber files, and all schematic sheets. This is a documentation and BOM update only.


---

## 2026-12-18 — Cosmetic label cleanup, Pre-Order & Bring-Up Guide, and live parts stock check

### What changed and why (plain English)
- **Why:** Card Oversight's review found three text labels that still described the old design. They do not change any copper, pad, or part, but they could confuse anyone reading the KiCad files. Bitfl0p asked for them to be cleaned up, for the GitHub documentation to be organized with a pre-order guide, and for one last board check before ordering.
- **Power schematic (`usbmove-power.sch`, `usbmove.lib`):** `U25` was still placed from the library symbol named `TLV431`, and the note at the bottom of the sheet still said "R105=340k sets TLV431 (U25) OVP clamp to 22.32 V". `U25` now uses the same symbol under the name `TL432` (added as an alias in `usbmove.lib`; the drawn symbol is unchanged), and the note now reads: "U25 = TL432AIDBZR (36 V) with R105=78.7k / R108=10k / R109=680k sets the OVP clamp to 22.29 V typ trip / 20.31 V release". The visible value `TL432AIDBZR` was already correct.
- **Pi USB schematic (`pi-usb.sch`):** the `J32` footprint field said `pi-additions:PinHeader_2x20_P2.54mm`. It now says `Connector_IDC:IDC-Header_2x20_P2.54mm_Vertical`, the 40-pin shrouded IDC box header actually on `j32-relocated/bkm-68x-j32moved.kicad_pcb`. Checked in the KiCad 5.1.12 symbol properties.
- **Board (`j32-relocated/bkm-68x-j32moved.kicad_pcb`):** the `R93` value text on the `F.Fab` layer said `530`. It now says `536`, matching the 536 ohm `R93` in `bom/BOM.csv` and `bom/jlc-BOM.csv`. Nothing else in the board file changed.
- **Board re-check in KiCad 5.1.12 (via `/workspace/j32-move/kc.sh`):** official DRC gives **0 DRC errors** and **0 unconnected pads** (report saved again in `j32-relocated/bkm-68x-j32moved-drc.rpt`). The 17-file Gerber + drill zip `j32-relocated/bkm-68x-j32moved-gerbers.zip` was plotted again. Compared with the previous zip, ignoring the plot date stamps: **`F_Cu`, `In1_Cu`, `In2_Cu` and `B_Cu` are identical**, as are masks, silks, pastes, courtyards, `B_Fab`, `Edge_Cuts` and both drill files. Only `F_Fab` changed, where the `R93` text sits. Drill check: 771 plated + 6 non-plated holes, **0 duplicate drills**.
- **README (`README.md`):** added a **Pre-Order & Bring-Up Guide** section with the JLCPCB 4-layer order settings (`JLC04161H-7628`, 1.6 mm, the relocated Gerber zip, `bom/jlc-BOM.csv`, `bom/jlc-CPL.csv`), the CPL rotation preview check (`U25` and `U24` Pin 1 north-west), the measured BVM-A20 clearance (25.74 mm slot vs 24.10 mm Pi 5 stack on 5.0 mm standoffs = 1.64 mm margin), the `W6` `H3CCH-4006M` signal-only ribbon and the 18 AWG `J34` power lead, the required `U24` `STUSB4500QTR` NVM programming through `J33` before 5 A Pi 5 use, and how to switch between the Raspberry Pi and the external BNC inputs (`U20` shares `PR_R_IN`/`Y_G_IN`/`PB_B_IN` with `J1`–`J3` and adds sync-on-green through `DPI_SYNC` from `U23`).
- **BOM notes (`bom/BOM-NOTES.md`):** appended a live stock and price table for `U20`, `U1`, `U17`, `H1`/`H2` and `W6`. Main findings: `U17` `ISL4089IBZ` is listed as **Obsolete** by Renesas and has no LCSC stock; the DigiKey ribbon `H3CCH-4006M` is marked discontinued there with 124 left; the `C172724` reel listing for `U20` has 7 in stock.
- **Reference images (unchanged, reused):** `docs/images/19-drc-zero-errors.png` (0-error DRC), `docs/images/20-j32-ribbon-pin1-check.png` (J32 ribbon Pin 1), `docs/images/06-pi5-mounted-side-dims.png` (Pi 5 stack height).

![KiCad 5.1.12 DRC verification: 0 errors, 0 unconnected pads](docs/images/19-drc-zero-errors.png)

![J32 shrouded 40-pin box header and 1:1 IDC ribbon pin-1 verification diagram](docs/images/20-j32-ribbon-pin1-check.png)

![Illustrative side view with dimensions of the Pi 5 on 5 mm standoffs](docs/images/06-pi5-mounted-side-dims.png)

- **Not changed:** `bkm-68x-simple.kicad_pcb` (sha256 `91ddb082bd26ffca425f3336412505af856e953244df213036b853a6796f3a76`), `bkm-68x-simple-gerbers-91ddb082.zip`, `bom/BOM.csv`, `bom/jlc-BOM.csv` and `bom/jlc-CPL.csv`. `bom/jlc-BOM.csv` still lists `U20` as `C22234`; switching it to `C172724` waits for Bitfl0p's OK. One more old text remains: the `pi-usb.sch` note "R93 = 530 ohm" (the ADV7123 datasheet nominal value) was not in the flagged list and was left as is.


---

## 2026-12-19 — JLCPCB BOM consolidation, in-stock LCSC swaps, and live 2-board PCBA quote

### What changed and why (plain English)
- **Why:** During the first live JLCPCB 4-layer Economic PCBA upload, 95 passive and switch placements (11 LCSC codes across 27 BOM rows) were automatically unchecked as "Do not place" because JLCPCB flags duplicate LCSC part numbers split across multiple rows and model-name mismatches. In addition, `U20`, `C106`/`C107`, `U9`, and `J25` were out of stock or hit minimum-order limits at LCSC/JLCPCB.
- **Merged & cleaned `bom/jlc-BOM.csv`:** Consolidated 93 rows into **72 unique LCSC rows** (all 234 placements preserved and verified 1:1 against `bom/jlc-CPL.csv`, 0 duplicates) and matched Comment strings to exact JLCPCB part names (`J25`, `U1`, `U3`, `U17`, `U20`, `U9`).
- **Verified in-stock LCSC replacements:**
  - `U20` (`ADV7123KSTZ140`): `C22234` (0 stock) → **`C172724`** (`ADV7123KSTZ140-RL`, 7 in stock, $20.17).
  - `C106, C107` (22 µF 35 V 1206): `C69612` (0 stock) → **`C342620`** (TDK `C3216X5R1V226MTJ00E`, 99,757 in stock, $0.284).
  - `U9` (50 MHz 2520 osc): `C1988428` (0 stock) → **`C7434935`** (YXC `OT3EL89CJI-111YLC-50M`, 2,090 in stock, $0.552; pin 1 enable floats active, matches PCB).
  - `J25` (`USB4105-GF-A` USB-C): `C3020560` (2 in stock, MOQ 8) → **`C5184243`** (`USB4105-GF-A-120`, 5,417 in stock, MOQ 1, $1.06; identical GCT PCB layout with 1.20 mm shell legs for the 1.6 mm board).
- **Extended-fee Basic-part swaps (-$12.36):** `C1711` → `C49678`, `C91367` → `C1634`, `C82028` → `C1790`, `C90146` → `C12891` (same footprints and ratings).
- **Live JLCPCB re-upload & Global Sourcing check (5 bare PCBs + 2 Economic PCBA, Top side, 1.6 mm, LeadFree HASL):**
  - All 68 in-stock BOM lines (including every passive and switch) matched with **0 warnings**.
  - Live quote before shipping & coupons: **$518.87** ($64.50 PCB + $454.37 Economic PCBA; **$498.87** with the $20 PCBA Coupon Center coupon).
  - Remaining 3 ICs: `U1` (`ADG1611BCPZ-REEL7`, $35.94 MOQ 5 via Mouser) and `U17` (`ISL4089IBZ-T7`, $45.04 qty 2 via Element) are available on JLCPCB Global Sourcing; `U3` (`ISL59885ISZ`, SOIC-8) is obsolete with 0 Global Sourcing results (JLCPCB has 1 left; Bitfl0p confirmed hand-soldering the broker-sourced `U3` chips).
- **Reference image added:** `docs/images/21-jlcpcb-updated-quote-2026-12-19.png`.

![Updated JLCPCB live 4-layer PCB and Economic PCBA quote ($518.87)](docs/images/21-jlcpcb-updated-quote-2026-12-19.png)

- **Not changed:** `bkm-68x-simple.kicad_pcb` (archived lock), `j32-relocated/bkm-68x-j32moved.kicad_pcb`, `j32-relocated/bkm-68x-j32moved-gerbers.zip`, `bom/jlc-CPL.csv`, and all schematic sheets.


## 2026-12-19 — Upstream FPGA firmware, J14 flashing guide, U23 XOR sync fix, fresh renders, and concise README

### What changed and why (plain English)
- **Upstream FPGA firmware added (`firmware/`):** Downloaded Martin Hejnfelt's official `BKM-68X-SIMPLE.pof`, `.sof`, `.cdf`, Verilog HDL v1.3 source (`bkm-68x-fpga` @ `2ff58b0f`), and Quartus project (`bkm-68x-quartus` @ `9943ecc4`) with SHA256 checksums and full attribution/licenses, so the blank `10M08SCE144C8G` (`U15`) FPGA can be flashed right away.
- **J14 FPGA flashing guide added (`docs/fpga-flashing.md` + `docs/images/22-j14-jtag-pinout.png`):** Verified `J14` pinout and orientation directly from `fpga.sch` and the active PCB, documented bench powering via 5 V on `J18` (`STBY_5V`, since USB-C/Pi power does not feed `+3V3`), and added step-by-step Quartus Prime Lite + USB-Blaster `.pof` flashing instructions.
- **`U23` BOM swap (`bom/jlc-BOM.csv` and `bom/BOM.csv`):** Analysis of Martin's actual `firmware/source/top.v` and original `bkm-68x-simple` board confirmed that `U15` never touches Pi DPI sync (`U23`/`U20`) and that Martin's original card had no `U23` (BNC composite/SoG inputs only). The NOR gate (`74LVC1G02GW`, `C353856`) drops all horizontal serration pulses during vertical sync; swapped `U23` to the drop-in `SOT-353` 2-input XOR gate **`74LVC1G86GW`** (**`C19829656`**, 8,244 in stock) paired with `dtparam=vsync-invert` in Pi 5 `config.txt` so the Pi outputs true standard RS-343A Sync-on-Green.
- **Fresh board renders & updated visuals (`docs/images/`, `visuals/renders/`, `visuals/README.md`):** Regenerated angled, top, bottom, numbered-callout, and Pi 5 mounted renders directly from `j32-relocated/bkm-68x-j32moved.kicad_pcb`.
- **Reorganized `README.md`:** Tightened from 286 lines to 94 concise lines with fresh renders at the top, key specs, bring-up essentials, and clean links to `firmware/`, `docs/fpga-flashing.md`, `bom/`, `visuals/`, and `WHAT-CHANGED.md`.

![Fresh angled render of the 4-layer Raspberry BKM68 board](docs/images/01-hero-angled.png)

![Top view with numbered callouts](docs/images/23-top-annotated-callouts.png)

![Bottom render of the 4-layer Raspberry BKM68 board](docs/images/03-bottom.png)

![J14 JTAG header pinout for FPGA flashing](docs/images/22-j14-jtag-pinout.png)

- **Not changed:** `bkm-68x-simple.kicad_pcb` (archived lock `91ddb082...`), `j32-relocated/bkm-68x-j32moved.kicad_pcb`, `j32-relocated/bkm-68x-j32moved-gerbers.zip`, and `bom/jlc-CPL.csv`.

## 2026-12-20 — 3.5 mm stereo audio jack on the rear faceplate and v3 bare 5052 aluminum four-sided bent-tray faceplate

### What changed and why (plain English)
- **3.5 mm stereo analog audio added to the parts list and rear faceplate (`bom/BOM.csv`, `faceplate/`):** Added two off-board parts so the card can bring analog stereo sound out of the back panel. `W7` is the **Adafruit 3319** panel-mount 3.5 mm stereo (TRS) extension cable, whose socket mounts in the faceplate. `W8` is the **Plugable USB-AUDIO** adapter, which plugs into a Pi 5 USB-A port and gives the Pi a 3.5 mm headphone/line-out jack; the `W7` plug goes into it. The rear faceplate drawings (`faceplate/rear-faceplate.dxf`, `.svg`, `.png`) and `faceplate/README.md` now include the Ø 6.5 mm AUDIO hole and its AUDIO label. Nothing on the PCB changed.
- **New v3 bare 5052-H32 aluminum four-sided bent-tray rear faceplate package (`faceplate/jlccnc-aluminum-tray/`):** Added a ready-to-order JLCCNC sheet-metal package: the formed 3D STEP file (`bkm68-tray-faceplate-5052al.step`), the unfolded flat pattern with cutouts, bend lines and labels (`bkm68-tray-faceplate-flat-and-labels.dxf`), order settings (`JLCCNC-ORDER-SETTINGS.md`), a folder README, the build script (`build_tray.py`), a preview image, and a zip of the package (`bkm68-jlccnc-tray-package.zip`). The tray is **24.80 × 255.00 × 16.00 mm** in bare 1.5 mm 5052-H32 aluminum, with flanges bent up on all four sides, like the original Sony input/output cards. Its size matches Martin Hejnfelt's original BVM-A20 bracket.
- **Why v3:** The earlier tray had a few fit problems with the board, and v3 fixes them. Each connector opening is now placed at its real height above the PCB, taken from the official connector datasheets, instead of everything sharing one centerline. That matters because the right-angle BNCs sit much higher than the USB-C jack. The `H1`/`H2` bracket holes are now Ø 4.4 mm because the Keystone 7794 brackets are M4, not M3. The slot width, flange depth and thumbscrew spacing (241.0 mm pitch) were checked against Hejnfelt's bracket and `j32-relocated/bkm-68x-j32moved.kicad_pcb`, and a clearance check found no collisions between the flanges and the board or its parts.
- **Before ordering, two quick checks:** (1) If you buy the single-piece Premier Cable `PCM-D-0012` HDMI cable instead of the Farsince `FSP1003`, make sure its flange fits the 15.2 × 22.3 mm HDMI opening and its screw holes are 29 mm apart. (2) The Ø 4.4 mm thumbscrew holes fit either M3 or M4 thumbscrews, so use thumbscrews that match the thread in your BVM-A20 chassis.

![v3 bare 5052-H32 aluminum four-sided bent-tray rear faceplate preview](faceplate/jlccnc-aluminum-tray/bkm68-tray-faceplate-preview.png)

![Rear faceplate drawing with the new 3.5 mm AUDIO hole](faceplate/rear-faceplate.png)

- **Not changed:** `bkm-68x-simple.kicad_pcb` (archived lock `91ddb082...`), `j32-relocated/bkm-68x-j32moved.kicad_pcb`, `j32-relocated/bkm-68x-j32moved-gerbers.zip`, `bom/jlc-BOM.csv`, and `bom/jlc-CPL.csv`.


## 2026-12-20 — HDMI cutout resized for the Premier Cable PCM-0835 panel-mount cable

### What changed and why (plain English)
- **HDMI cable `W1` switched to Premier Cable `PCM-0835` (`bom/BOM.csv`):** `W1` is now the **Premier Cable `PCM-0835`** micro-HDMI (Type D) male to HDMI (Type A) female panel-mount cable, 0.3 m, with a rectangular 2-ear flange and M3 screws and nuts. It can be bought as a 2-pack direct from Premier Cable (https://www.premier-cable.store/products/micro-hdmi-to-hdmi-screw-panel-mount-cable) or one at a time on Amazon (https://www.amazon.com/dp/B0FKMQ3NQ5). The HDMI screw/nut row in the same BOM now refers to the `PCM-0835` flange and the new hole size.
- **Why:** The earlier single-piece option, Premier Cable `PCM-D-0012`, turned out to have a 25.8 × 31 mm Neutrik D-series (XLR-style) flange. That flange is wider than the whole 24.80 mm tray, so it cannot fit. The Farsince `FSP1003` cable is only sold with a factory minimum order of 200–500 pieces. `PCM-0835` is an in-stock rectangular 2-ear cable that can be bought in single quantity.
- **HDMI cutout resized on the v3 aluminum tray faceplate (`faceplate/jlccnc-aluminum-tray/`):** The HDMI opening changed from 15.20 × 22.30 mm to **8.00 mm across the tray width (X) × 19.30 mm along the tray length (Y)**, still centered at `X = 14.10`, `Y = 141.80 mm`. The two M3 screw holes changed from Ø 3.30 mm at 29.00 mm pitch to **Ø 3.50 mm at 27.00 mm pitch** (`Y = 128.30` and `155.30 mm`, `X = 14.10 mm`). The build script was updated and the STEP model, flat-pattern DXF, preview image and zip package were regenerated. Every other v3 dimension is unchanged.
- **Clearance check:** The new HDMI opening spans `X = 10.10–18.10 mm`, so it is 3.60 mm above the PCB top (`X = 6.50 mm`) and 4.20 mm from the component-side bend tangent (`X = 22.30 mm`). The south HDMI screw hole is 6.50 mm from the `J25` USB-C slot, and the north HDMI screw hole is 20.45 mm from the `W7` audio hole. The STEP file is one valid, watertight solid with no self-intersections.
- **2D rear faceplate kept in sync (`faceplate/rear-faceplate.dxf`, `.svg`, `.png`, `faceplate/README.md`):** The same HDMI opening (8.0 × 19.3 mm) and Ø 3.5 mm screw holes at 27.0 mm pitch were applied to the older 2D rear faceplate drawing, and its README now names `PCM-0835`.
- **Docs updated:** `faceplate/jlccnc-aluminum-tray/README.md` and `JLCCNC-ORDER-SETTINGS.md` now list the `PCM-0835` HDMI cutout, screw holes and buying links.

![v3 aluminum tray faceplate with the PCM-0835 HDMI cutout](faceplate/jlccnc-aluminum-tray/bkm68-tray-faceplate-preview.png)

![2D rear faceplate with the PCM-0835 HDMI cutout](faceplate/rear-faceplate.png)

- **Not changed:** `bkm-68x-simple.kicad_pcb` (archived lock `91ddb082...`), `j32-relocated/bkm-68x-j32moved.kicad_pcb`, `j32-relocated/bkm-68x-j32moved-gerbers.zip`, `bom/jlc-BOM.csv`, and `bom/jlc-CPL.csv`.


## 2026-12-20 — Design note (next revision): Planned low-profile RJ45 Ethernet jack on rear faceplate

### Planned change and why (plain English)
- **Planned for the next faceplate revision (not the current v3 order):** Add a low-profile female RJ45 Ethernet panel-mount jack to the rear aluminum tray faceplate, connected by an internal short patch cable to the Raspberry Pi 5's Ethernet port.
- **Why:** The BVM-A20's internal `CN986` option-slot bus is monitor-mastered and cannot send remote commands to the monitor, whereas the BVM-A20's rear `LAN (10/100)` port accepts Martin Hejnfelt's reverse-engineered **BKM-15R** Ethernet remote protocol (TCP port `53484`). Bringing the Pi 5's Ethernet port out to the rear faceplate lets a short external patch/crossover cable link the Pi to the monitor's rear LAN port so the Pi can switch inputs, navigate menus, and adjust picture settings per-game via EmulationStation launch scripts.
- **Placement & constraints:** Exact Y position along the faceplate is flexible because it is a cable run; the only mechanical constraints are clearing the tray's inside bend tangents (`X = 2.50..22.30 mm`, PCB top at `X = 6.50 mm`) and avoiding any collision with the existing `PCM-0835` HDMI cutout / M3 screw holes, `W7` 3.5 mm audio jack, and `SW1`/`SW2` switches. Mariel noted there looks to be enough room visually; exact slim RJ45 part selection and cutout dimensions will be verified when starting the next revision.
- **Not changed:** Current v3 aluminum tray order files (`faceplate/jlccnc-aluminum-tray/*`), `bkm-68x-simple.kicad_pcb`, `j32-relocated/bkm-68x-j32moved.kicad_pcb`, `bom/jlc-BOM.csv`, and `bom/jlc-CPL.csv` remain untouched.

![Current v3 aluminum tray faceplate — reference for planned next-revision RJ45 Ethernet placement](faceplate/jlccnc-aluminum-tray/bkm68-tray-faceplate-preview.png)


## 2026-12-21 — Replaced 4-layer PCB review images with crisp black-label white-background renders

### What changed and why (plain English)
- **Updated all four copper-layer review plots and top/bottom composites (`docs/images/review-layers/pcb-01-F_Cu.png`, `pcb-02-In1_Cu_GND.png`, `pcb-03-In2_Cu_PWR.png`, `pcb-04-B_Cu.png`, `pcb-07-top-composite.png`, `pcb-08-bottom-composite.png`):** Replaced the older plots with newly rendered white-background `pcb-07`-style images for all four layers of the current 4-layer board, using distinct copper colors per layer (red = Layer 1 Top Copper `F.Cu`, gold = Layer 2 Inner 1 Ground Plane `In1.Cu`, green = Layer 3 Inner 2 Power & Signal `In2.Cu`, blue = Layer 4 Bottom Copper `B.Cu`) and bold **Layer 1** through **Layer 4** headers at the top.
- **Why:** The previous composite plots drew silkscreen labels in yellow, which was hard to read against white background areas, and the individual copper sheets lacked component reference labels. Rendering all four layers in the white-background composite style with crisp **black** silkscreen labels makes every layer easy to read and share directly on Discord and GitHub.
- **Not changed:** `bkm-68x-simple.kicad_pcb`, `j32-relocated/bkm-68x-j32moved.kicad_pcb`, `j32-relocated/bkm-68x-j32moved-gerbers.zip`, `bom/jlc-BOM.csv`, and `bom/jlc-CPL.csv` remain untouched.

![Layer 1 — Top Copper (F.Cu) with black silkscreen labels](docs/images/review-layers/pcb-01-F_Cu.png)

![Layer 2 — Inner 1 Ground Plane (In1.Cu) with black component labels](docs/images/review-layers/pcb-02-In1_Cu_GND.png)

![Layer 3 — Inner 2 Power & Signal (In2.Cu) with black component labels](docs/images/review-layers/pcb-03-In2_Cu_PWR.png)

![Layer 4 — Bottom Copper (B.Cu) with black component labels](docs/images/review-layers/pcb-04-B_Cu.png)

## 2026-12-23 — Onboarding project context and Cursor standing rules

### What changed and why (plain English)
- **Added `docs/PROJECT-CONTEXT.md`:** A single standing brief for humans and future Grok Build threads. It records Mariel Vasconcelos’s owner rules, locked hardware decisions, dated JLCPCB / Pi 5 / MiSTer budget notes, open items, a short inventory of what this repo currently contains, and a discrepancy list where the Dec 23, 2026 handoff brief and the repo do not match (HDMI cable/cutout, JLCPCB quote scope, buck voltage wording, thumbscrew status, and handoff-only research figures).
- **Added `.cursor/rules/bkm-68x-project.mdc` (`alwaysApply: true`):** Encodes the non-negotiable standing rules: do not overwrite the locked PCB/BOM/CPL files without Mariel’s explicit approval; deliver substantive updates by branch and Pull Request; keep `WHAT-CHANGED.md` append-only; include images and a plain-English change note on every push/PR; use the white-background Layer 1–4 copper-render style; never present untouched 2021 Hejnfelt plots as the deliverable; do not claim unfinished Pi 5 / USB / USB-C / HDMI / audio/Ethernet rear-panel work is done.
- **README:** Added a one-line Files-table link to `docs/PROJECT-CONTEXT.md` so the brief is easy to find. Hardware content in the README was not changed.
- **Why:** Work is moving into a Grok Build Project attached to this GitHub repo. Future threads need the standing rules and locked decisions in the repo itself, without rewriting history or touching manufacturing files.
- **Not changed:** `bkm-68x-simple.kicad_pcb`, `j32-relocated/bkm-68x-j32moved.kicad_pcb`, `j32-relocated/bkm-68x-j32moved-gerbers.zip`, `bom/jlc-BOM.csv`, `bom/jlc-CPL.csv`, schematics, Gerbers, and faceplate CAD files.

![Layer 1 — Top Copper (F.Cu), white background, black silkscreen, existing review plot](docs/images/review-layers/pcb-01-F_Cu.png)

![v3 aluminum tray faceplate preview already in the repo](faceplate/jlccnc-aluminum-tray/bkm68-tray-faceplate-preview.png)
