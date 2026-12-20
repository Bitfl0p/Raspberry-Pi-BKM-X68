# BKM-68X Rear Faceplate v3 — Bare 5052 Aluminum Four-Sided Bent Tray

Ready-to-order JLCCNC sheet-metal package for the `bkm-68x-j32moved.kicad_pcb` card in a **Sony BVM-A20** option slot.

## What Changed in v3 (All 3 Fit Mismatches Resolved)
1. **Slot width, flange depth, and thumbscrews locked to Martin Hejnfelt's BVM-A20 bracket (`bkm-68x-bracket-3.FCStd` & `bracket-2.FCStd`):**
   - Outer width updated from `22.0 mm` → **`24.80 mm`** (matches all three of Hejnfelt's BKM-68X/A20 brackets and cross-checks with Mariel's Dec 18 caliper measurement).
   - Outer length **`255.00 mm`** (matches Hejnfelt's brackets and Thingiverse #5419645 BVM-A20 blank panel).
   - Four-sided flange depth updated from `12.0 mm` → **`16.00 mm`** (matches `bkm-68x-bracket-3.FCStd` and Sony's tall-flange tray profile).
   - Thumbscrew holes updated from `244.0 mm` pitch (Ø 4.5 mm) → **`241.00 mm` pitch** (`Y = 7.00 / 248.00 mm`, `X = 12.40 mm`, **Ø 4.40 mm**), matching `bkm-68x-bracket-3.FCStd` with `2.30 mm` clearance to the end bend tangents.
2. **True PCB-referenced cutout X-heights (no more single shared centerline):**
   - PCB plane locked to Martin's assembly datum: **PCB bottom (`B.Cu`) = `X 4.90 mm`**, **PCB top (`F.Cu`) = `X 6.50 mm`** (`1.60 mm` board, `3.40 mm` clear of the `X = 1.50 mm` inner flange wall).
   - Every rear connector is placed at its verified official datasheet height above `PCB top = 6.50 mm`.
3. **`H1` / `H2` screw hole size resolved for Keystone 7794:**
   - Official Keystone Electronics spec (`keyelco.com/product_id/1112`) confirms **Keystone 7794 is M4** (not M3).
   - Faceplate `H1`/`H2` holes updated from `Ø 3.2 mm` → **`Ø 4.40 mm`** at **`X = 10.98 mm`** (matching `bkm-68x-bracket-3.FCStd`), so the locked PCB and BOM require zero changes.

## Verified Component & Cutout Table
Coordinate system: `X` across `24.80 mm` face (`0` = PCB-side outer edge, `12.40` = centerline, `24.80` = component-side outer edge); `Y` along `255.00 mm` length (`Y_tray = Y_pcb - 22.450`). Flat face between `R1.0` inside bend tangents is `X = [2.50, 22.30]`, `Y = [2.50, 252.50]`.

| Feature | Part / Source | Height Above PCB Top | Tray `X` (mm) | Tray `Y` (mm) | Cutout Size | Bend-Tangent Clearance |
|---|---|---|---|---|---|---|
| **Thumbscrews (×2)** | Sony M4 captive (`bracket-3.FCStd`) | N/A (face center) | `12.40` | `7.00`, `248.00` | **Ø 4.40 mm** | `2.30 mm` (Y) / `7.70 mm` (X) |
| **H2 / H1 Brackets** | Keystone `7794` (**M4**, `keyelco.com`) | `4.48 mm` (`bracket-3`) | `10.98` | `22.55`, `232.57` | **Ø 4.40 mm** | `6.28 mm` (X) |
| **J1–J4 BNCs** | Amphenol `031-71043-1` / TE alt | `8.60 mm` (Amphenol) / `8.25 mm` (TE) | `15.00` | `37.55`, `54.55`, `71.55`, `88.55` | **Ø 13.40 mm** | `0.60 mm` (X) / `1.60 mm` to inner wall |
| **J25 USB-C 5V/5A** | GCT `USB4105-GF-A-120` (`C5184243`) | **`1.73 mm`** (GCT drawing) | **`8.23`** | `113.55` | **7.50 × 13.00 mm** stadium slot | **`1.98 mm`** (X) — no flange notch needed |
| **W1 HDMI** | Farsince `FSP1003` (off-board) | Above PCB (`X ≥ 6.50`) | **`14.10`** | `141.80` (`130.65–152.95`) | **15.20 × 22.30 mm** rect | `0.60 mm` (X) / flush with PCB top `6.50 mm` |
| **W1 HDMI Screws** | 2 × M3 (`29.00 mm` pitch) | Above PCB | `14.10` | `127.30`, `156.30` | **Ø 3.30 mm** | `6.55 mm` (X) |
| **W7 3.5 mm Audio** | Adafruit `3319` (off-board) | `8.40 mm` above PCB | **`14.90`** | `180.75` | **Ø 6.50 mm** | `4.15 mm` (X) / `5.15 mm` above PCB |

## PCB-to-Faceplate Clearance Audit (Zero Collisions)
- **PCB solder side (`X = 4.90 mm`) vs PCB-side inner flange (`X = 1.50 mm`):** **`3.40 mm`** clearance (`1.90 mm` clear of bend tangent `3.00/2.50 mm`).
- **PCB ends (`Y = 10.75..244.25 mm`) vs short-end inner flanges (`Y = 1.50 / 253.50 mm`):** **`9.25 mm`** clearance at both ends (`8.25 mm` to bend tangents).
- **`J25` USB-C slot (`X = 4.48..11.98 mm`) vs PCB-side flange:** **`1.98 mm`** flat metal to bend tangent (`2.98 mm` to inner wall); clears GCT's `6.50 mm max` overmolded USB-C plug with `0.50 mm` per side.
- **`W1` HDMI cutout (`X = 6.50..21.70 mm`) vs PCB:** Bottom edge sits strictly at `PCB top = 6.50 mm` inside the board's copper-free `HDMI PANEL KEEPOUT` zone (`Y_tray = 124.05..159.55 mm`), zero PCB interference.
- **`SW1` / `SW2` tactile switches (`Y_tray = 217.67 / 207.32 mm`, `dX = 3.25 mm` from rear edge):** Clear of all cutouts and `> 26 mm` clear of `W7` Audio.
- **All rear-edge PCB parts within `18 mm` of rear edge:** Audited directly from `bkm-68x-j32moved.kicad_pcb` — zero collisions with the `16.0 mm` flanges.

## Files in This Folder
- `bkm68-tray-faceplate-5052al.step` — Formed 3D STEP solid for JLCCNC sheet-metal upload
- `bkm68-tray-faceplate-flat-and-labels.dxf` — Unfolded flat pattern (`OUTLINE`, `CUTOUTS`, `BEND_LINES`, `LABELS`)
- `JLCCNC-ORDER-SETTINGS.md` — Order settings & fastener spec
- `bkm68-tray-faceplate-preview.png` — Multi-view 3D render + elevation + scaled XZ cross-section audit
- `build_tray.py` — Reproducible CadQuery + ezdxf build script
- `bkm68-jlccnc-tray-package.zip` — Zipped upload package
