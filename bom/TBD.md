# Unresolved parts (MPN = TBD)

Generated Oct 14 2026 from bom/fields.json. None of these were guessed.

- C18 C26 (330uF/LOW_ESR, `Capacitor_SMD:CP_Elec_6.3x7.7`, no-Pi kit): low-ESR 330uF 6.3x7.7 not confirmed; general-purpose RVT1A331M0607 (C970699) / RST330UF10V027 (C4747980) are not low-ESR
- J1 (PR_R, `BNC-THT:BNC-THT`, no-Pi kit): custom BNC-THT footprint, no drawing matched
- J2 (Y_G, `BNC-THT:BNC-THT`, no-Pi kit): custom BNC-THT footprint, no drawing matched
- J3 (PB_B, `BNC-THT:BNC-THT`, no-Pi kit): custom BNC-THT footprint, no drawing matched
- J4 (EXT_SYNC, `BNC-THT:BNC-THT`, no-Pi kit): custom BNC-THT footprint, no drawing matched
- J13 (PR_R_OUT, `BNC-THT:BNC-THT`, no-Pi kit): custom BNC-THT footprint, no drawing matched
- J15 (Y_G_OUT, `BNC-THT:BNC-THT`, no-Pi kit): custom BNC-THT footprint, no drawing matched
- J16 (PB_B_OUT, `BNC-THT:BNC-THT`, no-Pi kit): custom BNC-THT footprint, no drawing matched
- J17 (EXT_SYNC_OUT, `BNC-THT:BNC-THT`, no-Pi kit): custom BNC-THT footprint, no drawing matched
- J32 (PI5_GPIO, `pi-additions:PinHeader_2x20_P2.54mm`, Pi addition): 2x20 2.54mm: male vs female, stack height, and the Pi mount / interconnect are **not decided**. J32 as drawn (odd column at x=106.689 west / outer, even at x=109.229 east / inner, pin 1 at y=152.48) is correct only for a straight 1:1 ribbon to a face-up Pi (40/40 pins match the intended map, including the intentional no-nets on pins 1, 2, 4 and 17). pincheck on `_lock_065a37a8`, verified 11 Nov 2026 America/New_York:
  - Face-down direct mount (rows swapped, same end): **6/40** correct. Pi 5V (pin 4) lands on J32.3 **DPI_VSYNC**; eight Pi GPIOs (GPIO3, 15, 27, 10, 7, 5, 13, 21) land on PI_GND.
  - Reversed ribbon, or face-up stacked (Pi pin n lands on J32 pin 41−n): **2/40** correct. Pi 5V (pin 2) lands on J32.39 **PI_GND**.
  - `variants/_lock_b7c2df3a` is the mirrored J32 for face-down (odd at x=109.229, even at x=106.689). The two layouts are mutually exclusive; this card still has the unmirrored footprint.
  - The unshrouded J32 cannot enforce a key, so a reversed ribbon is possible by accident.
  A standard keyed shroud does **not** fit and is not on the BOM. A real 40-position box header (On-Shore 302-S401, drawing 302-S, 11 Nov 2026 from https://www.on-shore.com/wp-content/uploads/302-S.pdf) is Dim A = 58.46 ± 0.20 mm long (A = 2.54×20 + 7.66) by 9.10 mm wide and 9.10 mm tall (insulation height). Centred on J32 (107.959, 176.612) the body spans y 147.38–205.84 (x 103.41–112.51) and overlaps the H3 and H5 2.7 mm holes (H3 at (108.0, 147.7), H5 at (108.0, 205.7); the body edges pass 0.32 mm and 0.14 mm from the hole centres, inside the 1.35 mm radius). Even a hypothetical 51 mm body (y 151.11–202.11) would clear an M2.5 hex standoff (5 mm across flats, 5.77 mm across corners) by only 0.52 mm at H3 and 0.70 mm at H5 — too tight to treat as a fit. If the interconnect is a ribbon, it needs another keying plan. Options for Mariel, none of them picked: a polarized or blocked-pin IDC, a mechanical stop, or a clear silk arrow at pin 1 (this lock adds a bold PIN1 label and a silk triangle at J32 pin 1; that is a visual aid, not a mechanical key).
- R93 (530, `Resistor_SMD:R_0805_2012Metric`, Pi addition): 530 ohm 0805: KOA RN73R2ATTD5300F25 (LCSC C2505237) exists but 0 stock; 536 ohm 0805W8F5360T5E stock 8
- SW1 SW2 (FORCE_VIDEO, `PTS645:PTS645`, no-Pi kit): PTS645 right-angle THT variant (VL series) not confirmed against footprint

Not TBD but worth checking before ordering:

- C14 C16 C61 FVH016ADA101M0654: 100uF 16V 6.3x5.4; same land as CP_Elec_6.3x5.3/5.4
- C24 C58 FVH016ADA101M0654: 100uF 16V 6.3x5.4; same land as CP_Elec_6.3x5.3/5.4
- C29 EEE-FT0J331AP: 6.3V on -5VA rail
- C65 0805CG221J500NT: LCSC stock low (268)
- D13 KT-0805G: colour not specified upstream; green chosen
- D14 KT-0805G: colour not specified upstream; green chosen
- H1 H2 7794: LCSC stock 0 at lookup
- J25 USB4105-GF-A: LCSC in-stock variant USB4105-GF-A-060 C3025063
- J29 PZ254V-11-02P: 1x2 2.54mm header fits the 1.0mm-drill pad pair
- J30 PZ254V-11-02P: 1x2 2.54mm header fits the 1.0mm-drill pad pair
- J31 PZ254V-11-02P: 1x2 2.54mm header fits the 1.0mm-drill pad pair
- U1 ADG1611BCPZ-REEL7: LCSC stock 0 at lookup
- U3 ISL59885ISZ: LCSC stock 1 at lookup
- U4 ADG734BRUZ-REEL: LCSC stock 91
- U9 KC2520Z50.0000C1KX00: 50 MHz 1.71-3.63 V CMOS; LCSC stock 0 at lookup
- U15 10M08SCE144C8G: speed/temp grade not stated upstream; C8G chosen
- U17 ISL4089IBZ: LCSC stock 0 at lookup
- U19 SN74LVC2G34DBVR: LCSC stock 1 at lookup
- U20 ADV7123KSTZ140: RoHS successor of KST140; LCSC stock 0 at lookup
- U23 74LVC1G02GW,125: LCSC lists only second-source 74LVC1G02GW (C41407550 TECH PUBLIC)

JLC CPL rotations are raw KiCad rotations; JLC often needs per-package rotation offsets. Check in their viewer.
The CPL also lists through-hole parts; drop them if JLC is only placing SMD.

Footprint problems found in this pass (BOM part numbers are fine; the land patterns are not):
- U20 ADV7123KSTZ140: `pi-additions:ADV7123_LQFP-48` is pin-mirrored against ADV7123 Rev. D Fig. 3. Swap to `Package_QFP:LQFP-48_7x7mm_P0.5mm` and route the whole U20 fan-out again.
- U22 AP2112K-3.3TRG1: `pi-additions:AP2112K_SOT25` is mirrored (VOUT on the NC pad) and its pads are rotated 90°. Swap to the stock SOT-23-5 land and route again.
