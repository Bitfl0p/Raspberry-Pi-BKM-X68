# Proposals for the 14 TBD parts (NOT applied)

Written Oct 14 2026. Stock figures come from the JLCPCB parts search on that date (raw output: bom/lookup/r_tbd.txt). Nothing here has been written into the board, the schematic or BOM.csv. Each line says how well the fit is actually confirmed.

## C18, C26: 330 µF low-ESR, footprint CP_Elec_6.3x7.7
- **Pick:** DMBJ JBLM2331M6R3C070RTM, 330 µF 6.3 V conductive polymer, SMD D6.3×L7 mm, 35 mΩ / 3.5 A at 100 kHz.
  - LCSC C19270697, stock 256.
  - Link: https://jlcpcb.com/partdetail/C19270697
- **Fit:** the D6.3 polymer can uses the same 6.3 mm base-plate land as CP_Elec_6.3x7.7. Only the height differs (7.0 vs 7.7 mm).
- **Check:** the rail voltage of C18/C26. 6.3 V is fine only on rails of 5 V or less.
- **If a 10 V rating is needed:** RYRVE10V330UF6*7 (C48970861, 2760 stock). It is a standard aluminium part, not low-ESR.

## J1–J4, J13, J15–J17: BNC on the custom BNC-THT footprint
- **Footprint measured from bnc-tht.pretty:**
  - signal pad at (5.08, 0), drill 0.9
  - ground pad at (5.08, 2.54)
  - two mounting holes, drill 2.0, at (0, ±5.08)
  - So: signal and ground 2.54 mm apart, pegs 10.16 mm apart, 5.08 mm behind the pins. This is the classic 0.100"/0.400" right-angle BNC pattern (Amphenol 31-5431 family).
- **Pick, 75 Ω video:** HanElectricity BNC-Q9-75KWE, right-angle board BNC.
  - LCSC C49352231, stock 74, short of 8 pcs × spares only if more than 9 boards.
  - Link: https://jlcpcb.com/partdetail/C49352231
- **Fit:** NOT confirmed. I could not get the vendor drawing; the Amphenol 031-5431 drawing PDF did not download. Check its pin and peg pitch against 2.54 / 10.16 before ordering.
- **Fallback with the known 0.4" peg pattern:** Amphenol 031-5431 (50 Ω). It is not 75 Ω, and it is not stocked at JLC.

## J32: Pi 5 40-pin
- **Pick for the face-down stack:** BOOMELE 2.54-2*20P female header, 8.5 mm.
  - **Warning:** face-down requires the mirrored J32 (`variants/_lock_b7c2df3a`). The current Raspberry BKM68 J32 (odd column west / outer) is not that layout; a face-down mate on this card would put Pi 5V on DPI_VSYNC (6/40 pins correct). The two J32 layouts are mutually exclusive. The mount is not decided; this pick is only a header suggestion for if face-down (and the mirrored footprint) is chosen.
  - LCSC C5124634, stock 9319.
  - Link: https://jlcpcb.com/partdetail/C5124634
- **Fit:** standard 2×20 2.54 mm pattern, matches the footprint.
- **Blocker:** see audit/pinfix/J32-ORIENTATION.md. With the Pi face-down, the current footprint swaps the odd and even rows. Decide the mounting style before ordering.

## R93: 530 Ω 0805 (ADV7123 RSET)
- **Pick:** Vishay PAT0805E5300BST1, 530 Ω 0.1 % 25 ppm thin film, 0805.
  - LCSC C1725859, stock 0 at JLC.
  - Link: https://jlcpcb.com/partdetail/C1725859
- **Fit:** exact value and land.
- **Alternatives:**
  - KOA RN73R2ATTD5300F25 (C2505237), also 0 stock.
  - Stocked off-value 536 Ω 0805W8F5360T5E. This LOWERS full-scale current by about 1.1 % (the earlier note said "raises", which was wrong). See the calculation below.
- **Recommendation:** order the exact value from Digi-Key/Mouser and hand-place it, or accept 536 Ω.

## SW1, SW2: PTS645 right-angle
- **Footprint measured (PTS645.pretty):** pins 1/2 at ±2.25, drill 1.0; S pegs at (±3.5, −2.55), drill 1.3.
- **C&K PTS645 "V vertical THT" layout:** 4.5 ±0.05 pin pitch with 2×Ø1.0 holes, and 2×Ø1.3 pegs at 7.0 pitch, 2.55 ±0.1 offset. This matches.
- **Pick:** C&K PTS645VL58-2 LFS (5.85 mm length).
  - LCSC C221892, stock 0 at JLC.
  - Link: https://www.ckswitches.com/media/1462/pts645.pdf
- **Choosing the length:** pick it to reach the panel. Other lengths are VL31, VL39 and VL83.

## Verification pass (Oct 14 2026, afternoon)

Nothing below has been written into BOM.csv or jlc-BOM.csv. Mariel approves those.

### C18, C26 rail voltage (checked on the board, _lock_a2fe503d)
- C18 sits on +3V3 (pin 1 +3V3, pin 2 GND). The 6.3 V polymer pick runs at about 52 % of its rating. OK.
- C26 sits on +5VA (pin 1 +5VA, pin 2 GND). At 5.0 V that is 79 % of 6.3 V, and at 5.25 V (5 V + 5 %) it is 83 %. That is inside the usual polymer derating (up to about 80–90 % below 10 V), but it leaves little margin.
- Suggestion: C18 keeps the 6.3 V pick. For C26, Mariel should choose between the 6.3 V polymer and a 10 V low-ESR part. The 10 V alternative listed above is a standard aluminium part, not low-ESR.

### BNC fit: HanElectricity BNC-Q9-75KWE vs bnc-tht.pretty
- Vendor drawing downloaded from LCSC: bom/lookup/BNC-Q9-75KWE.pdf.
- Drawing: mounting pegs 10.0 mm apart (footprint 10.16), signal-to-ground pin spacing 2.6 mm (footprint 2.54), pin size 0.7 ±0.1 (footprint drill 0.9), panel cut-out Ø12.9 D-hole with a 5.06 flat.
- The 0.16 mm peg error and the 0.06 mm pin error should be absorbed by the 2.0 mm and 0.9 mm drills. I could not read the peg diameter or the exact pin-row-to-peg distance off the drawing (footprint 5.08 mm), so the fit is still NOT confirmed. Check a sample before ordering.

### R93 (ADV7123 RSET) from the datasheet equation
- The ADV7123 datasheet (audit/pinfix/adv7123.txt, eq. 2): IOR, IOB (mA) = 7989.6 × VREF / RSET. With SYNC asserted, IOG = 11,445 × VREF / RSET. VREF = 1.235 V.
- RSET 530 Ω: 18.62 mA, which is 0.698 V into a 37.5 Ω doubly terminated load. This is the datasheet's own example value (Table 9).
- RSET 536 Ω: 18.41 mA, which is 0.690 V into 37.5 Ω. That is 1.12 % below the 530 Ω value (530/536 − 1 = −1.12 %).
- The ideal value for exactly 0.700 V (18.667 mA) is 528.6 Ω. Against that, 530 Ω is −0.26 % and 536 Ω is −1.38 %.
- The DAC's own gain error is ±5 % FSR, and VREF tolerance adds to it. The 1.1 % shift from 536 Ω is well inside that spread.
- Recommendation: 530 Ω 0.1 % if it can be sourced, otherwise 536 Ω 1 %. The image will be about 1.1 % dimmer, which is not visible next to the ±5 % gain spread and can be trimmed in the video path.
