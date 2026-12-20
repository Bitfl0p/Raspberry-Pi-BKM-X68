# JLCCNC Order Settings — BKM-68X Rear Faceplate v3 (Bare 5052 Aluminum Four-Sided Tray)

| Setting | Value |
|---|---|
| Process | Sheet metal: laser cut + **4 × 90° bends** (four-sided bent tray) |
| Material | **5052-H32 aluminum, 1.50 mm** |
| Finish | **None / bare** (no anodizing, no powder coat). Optional light deburr |
| Quantity | 1 (plus spares as desired) |
| 3D upload (primary) | `bkm68-tray-faceplate-5052al.step` (24.80 × 255.00 × 16.00 mm, 1 valid solid) |
| Flat pattern DXF | `bkm68-tray-faceplate-flat-and-labels.dxf`, layers `OUTLINE` + `CUTOUTS` |
| Bend lines | Same DXF, layer `BEND_LINES` (4 × 90° bends, all flanges toward monitor interior) |
| Port labels | Same DXF, layer `LABELS` — **dark laser marking only (DO NOT CUT)**. If JLCCNC cannot laser-mark bare aluminum, omit the `LABELS` layer from cutting and mark after receipt. |
| Bend radius | Inside radius **R1.0 mm** (outside R2.5 mm), standard for 1.5 mm 5052-H32 aluminum |
| Corners | Open corner bend reliefs (2.0 mm gap), already in `OUTLINE`. Leave corners **open (no welding)**. |

## Flat-Pattern Geometry (K = 0.42)
- Developed blank: **287.12 mm × 56.92 mm**
- Bend allowance per 90° bend: **2.560 mm**
- Straight flange leg beyond outside bend radius: **13.50 mm** (total flange depth **16.00 mm**)
- Long-edge bend lines: **14.78 mm** from each long edge of the blank (span **246.00 mm**)
- Short-end bend lines: **14.78 mm** from each end of the blank (span **15.80 mm**)
- If JLCCNC unfolds the STEP using their own press-brake K-factor, let their unfolded flat pattern govern.

## Recommended Fasteners (No PCB/BOM Changes Required)
| Location | Hardware | Notes |
|---|---|---|
| **H1 / H2** (Keystone 7794, M4) | **2 × M4 × 6 mm** (or M4 × 8 mm) pan-head or low-profile socket-head machine screws | Keystone 7794 is verified **M4** threaded (`keyelco.com/product_id/1112`). Remove the factory-installed screw or reuse it through the faceplate's **Ø 4.40 mm** clearance holes. |
| **Chassis thumbscrews** (×2) | Reuse original Sony BVM-A20 **M4 captive thumbscrews** (or M4 × 10 mm knurled thumbscrews) | **Ø 4.40 mm** holes at **241.00 mm pitch** (`Y = 7.00 / 248.00 mm`, `X = 12.40 mm`), matching Martin Hejnfelt's `bkm-68x-bracket-3.FCStd`. |
| **W1 HDMI** (Premier Cable `PCM-0835`) | **2 × M3** screws + **M3 nuts** (supplied with `PCM-0835`; spares in `bom/BOM.csv`) | **Ø 3.50 mm** holes at **27.00 mm pitch** (`Y = 128.30 / 155.30 mm`, `X = 14.10 mm`). HDMI opening **8.00 × 19.30 mm** (`X × Y`) at `X = 14.10`, `Y = 141.80 mm`. Buy: [Premier Cable 2-pack](https://www.premier-cable.store/products/micro-hdmi-to-hdmi-screw-panel-mount-cable) · [Amazon 1-pack](https://www.amazon.com/dp/B0FKMQ3NQ5). Do **not** use `PCM-D-0012` (25.8 × 31 mm D-series flange, wider than the tray). |
| **W7 Audio** (`Adafruit 3319`) | Included panel nut on threaded bushing | **Ø 6.50 mm** hole at `(X = 14.90, Y = 180.75 mm)`. |
