# BKM-68X rear faceplate (Raspberry BKM68 step 4)

This is a new rear panel for the packed input BNCs, the rear-edge USB-C, and a panel-mount HDMI jack. The 2021 front-plate drawing was not found in `/workspace/bkm-68x-simple-upstream` or the project docs (rev C notes a shortened board for a PCB front). The outline, mounting holes and thickness below are **derived from the card edge and H1/H2**. The 2021 faceplate no longer matches this rear edge.

The board itself is not fab-ready. These drawings are a first cut of the panel, not a released manufacturing pack.

## Files

- `rear-faceplate.dxf` — 2D, millimetres, origin at the north end of the rear edge (board x=51.54, y=33.2). +Y follows board +Y (south). +X is plate width.
- `rear-faceplate.svg` — the same geometry, for viewing.
- `rear-faceplate.png` — preview.

## Outline, holes, thickness

- Plate length 233.5 mm = board Y 33.2 to 266.7.
- Plate width 22.0 mm, enough for the Delock 91194 flange (19.1 mm) with a little margin.
- Thickness 1.6 mm, assumed as a PCB-style panel. The 2021 thickness was not found.
- Mounting holes at the H1 / H2 Y positions, centred on the 22 mm width: board (59.14, 45.00) and (59.14, 255.016), plate Y 11.80 and 221.816, Ø 3.2 mm (M3 clearance). These line up with H1/H2 along the edge; they are not the Keystone 7794-X 1.9 mm card drills.

## Cutouts

- Four input BNC D-holes, pitch 17.0 mm, centres at board Y 60, 77, 94, 111 (plate Y 26.8, 43.8, 60.8, 77.8). Cut-out Ø 12.9 with a 5.06 mm flat (chord), flat toward the board, per BNC-Q9-75KWE notes in TBD-proposals.md. No output BNC holes.
- USB-C slot at board Y 136.00 (J25), 8.5 × 13.0 mm rounded-end slot, sized for an overmolded plug.
- HDMI type-A cutout next to USB-C, labelled HDMI. HDMI is digital only: there is no analog conversion, no HDMI copper, and no transmitter on the card. A panel-mount cable goes directly from the Pi 5 micro-HDMI (Type D) port to this Type A jack.
  - Cable (updated Dec 20, 2026): **Premier Cable PCM-0835**, micro-HDMI Type D male (Pi end) to HDMI-A female panel mount, 0.3 m, rectangular 2-ear flange, M3 screws and nuts supplied. Buy: [Premier Cable direct, 2-pack](https://www.premier-cable.store/products/micro-hdmi-to-hdmi-screw-panel-mount-cable) · [Amazon, 1-pack](https://www.amazon.com/dp/B0FKMQ3NQ5).
  - This plate now uses an **8.0 × 19.3 mm** rectangle (8.0 mm across the plate width, 19.3 mm along the length) centred on the 22 mm width at plate Y 131.05 (board Y 164.25), and two **Ø 3.5 mm** M3 screw holes at a **27.0 mm** pitch (plate Y 117.55 and 144.55; board Y 150.75 and 177.75). This matches the v3 aluminum tray faceplate HDMI geometry.
  - Previous geometry, now replaced: 16.8 × 22.3 mm rectangle with Ø 3.3 mm screws at 29.0 mm pitch, sized for Farsince FSP1003 (Delock 91194 cutout citation). FSP1003 has a factory MOQ of 200–500. Premier Cable PCM-D-0012 does not fit: its 25.8 × 31 mm D-series (XLR-style) flange is wider than the tray.
  - The current order file is the v3 aluminum tray in `jlccnc-aluminum-tray/`; this 2D drawing is kept in sync with its HDMI cutout.
- 3.5 mm stereo AUDIO jack (added Dec 20, 2026), labelled AUDIO. One Ø 6.5 mm round hole centred on the 22 mm width at plate (11.00, 170.00), i.e. plate Y 170.00 = board Y 203.20, in the open span between the HDMI south flange screw and the south Keystone bracket.
  - Part: **Adafruit 3319** panel-mount 3.5 mm stereo (TRS) extension cable, female panel socket to male plug, 330 mm (BOM `W7`). Adafruit specifies a ~0.25 in (6.35 mm) drill hole and panels up to 0.1 in (2.54 mm) thick, so the 1.6 mm plate is within range. Ø 6.5 mm gives 0.15 mm over that drill size. The threaded socket goes in from behind the plate and its panel nut tightens on the outside face. https://www.adafruit.com/product/3319
  - Source: the male plug of 3319 goes into the green headphone-out jack of **Plugable USB-AUDIO** (`W8`), a USB-A audio adapter plugged into a Pi 5 USB-A port. Nothing is added to the PCB.
  - Clearances on the plate: hole edge to the HDMI south screw hole (Ø 3.5 at plate Y 144.55) 20.45 mm; to the HDMI cutout south edge (plate Y 140.70) 26.05 mm; to SW2 (FORCE_VIDEO2, board Y 226.27–233.27, plate Y 193.07–200.07) 19.82 mm; to the south bracket screw hole (plate Y 221.816) 46.97 mm. The hole edge is 7.75 mm from each long edge of the 22 mm plate.
  - Behind the plate: only SW1/SW2 and the south Keystone bracket sit within 28 mm of the rear edge (x < 80) between board Y 176 and 258, and both are clear in Y as above. `J32` starts at board x ≈ 92.8, about 41 mm inboard of the rear edge (x = 51.54). Adafruit does not publish the jack body depth, so check it against a sample before release.
  - Naming: on the relocated board the south Keystone 7794 is designator `H1` (board Y 255.016) and the north one is `H2` (board Y 45.00). Earlier faceplate notes call the south screw H2.

## Labels

- Inputs: PR/R (RED), Y/G (GREEN), PB/B (BLUE), EXT. SYNC
- USB-C 5V/5A
- HDMI
- AUDIO

## Cable reach, both Pi 5 mounting styles

The Pi 5 micro-HDMI ports face **east** (away from the rear edge at x=51.54) in both the face-down and face-up card mounts. Face-down HDMI0 / HDMI1 land near card (160.50, 170.00) / (160.50, 183.40); face-up swaps them. A path around the north of the Pi to the jack at about (51.54, 164) is roughly 159 mm plus connector exits and bend radius, about 200–220 mm. A 0.2 m stock length is the tight minimum for both styles. **A 300 mm cable (such as the 0.3 m PCM-0835) is recommended** so there is a service loop in either orientation.

HDMI is digital only, with no analog conversion, and goes directly from the Pi 5 micro-HDMI (Type D) port to this faceplate jack. The card's own analog video path is still DPI to the ADV7123 and is separate.

## Audio cable reach

The Pi 5 USB-A ports are on its short edge opposite the SD card. Face-down (pin 1 at H3) that edge is at board Y ≈ 229.2 and faces south; face-up (pin 1 at H5) it is at board Y ≈ 124.2 and faces north. The Pi sits at board x ≈ 104.5–160.5. From the audio jack at board (51.54, 203.20), the straight-line distance to the middle of that USB edge is about 83 mm face-down and about 111 mm face-up. With the Plugable USB-AUDIO body (28.8 mm) on the port, the 330 mm W7 cable reaches in either orientation with a service loop.
