# Raspberry BKM68: image set for presentation (manifest)

Board: Raspberry-Pi-BKM-X68, locked board file bkm-68x-simple.kicad_pcb (sha256 91ddb082..., unmodified). 3D: models assigned on a copy (work/bkm68-models-rotpos.kicad_pcb), exported with KiCad 5.1.12 kicad2step, rendered with Blender 4.2 Cycles. No Raspberry Pi model. Test pads, wire pads and NPTH holes are left bare, and the H1/H2 Keystone 7794 brackets have no model.
Schematics: **wired-schematic branch** (3edc724) plus the unpushed local commit 7e12506, which only adds the HDMI text note to pi-usb.sch. Plotted to PDF by KiCad 5.1.12 eeschema (schematics/eeschema-5.1.12-wired-7e12506.pdf), rasterised at 300 dpi. The dashed block boxes are drawn over the raster. The same boxes are also written into .sch copies in sch-boxed/; the originals are untouched.

**[STAND-IN]** marks an image that shows at least one stand-in 3D model (see model-assignments.csv).

## 3D renders
1. /workspace/bkm68-visuals/renders/01-hero-angled.png: **[STAND-IN]** Three-quarter view of the whole card: four BNC video inputs and the USB-C inlet on the rear edge, the two 100-pin monitor connectors on the opposite edge, the FPGA, and the empty Raspberry Pi 5 mount. Reviewer: stand-ins are J1-J4 (BNC), SW1/SW2 (PTS645), U15 (LQFP for EQFP-144), J32 (2x20 header, BOM part TBD) and U1 (too small to see). No Pi model. H1/H2 are bare. Updated 2026-12-16: this render shows the final layout, with the 40-pin Pi header J32 on the west side beside the Pi (board file j32-relocated/bkm-68x-j32moved.kicad_pcb).
2. /workspace/bkm68-visuals/renders/02-top.png: **[STAND-IN]** Straight-down orthographic top view with the silkscreen readable: Hejnfelt's video card plus the Pi 5 additions (RPI5 MOUNT 56x85 outline, J32, J34, USB-C PD section, HDMI PANEL KEEPOUT box). Reviewer: same stand-ins as image 1. Test points J5-J11/J19-J21, wire pads J29-J31 and H1-H6 are bare. Updated 2026-12-16: this render shows the final layout, with the 40-pin Pi header J32 on the west side beside the Pi (board file j32-relocated/bkm-68x-j32moved.kicad_pcb).
3. /workspace/bkm68-visuals/renders/03-rear-edge.png: **[STAND-IN]** Rear (faceplate) edge: BNC inputs J1-J4, the J25 USB-C power inlet, and the FORCE_VIDEO buttons SW1/SW2. The shaded rectangle next to the USB-C inlet is the HDMI PANEL KEEPOUT box (x 51.54-91.54 mm, y 146-182.5 mm). It is kept free of copper and tall parts because HDMI reaches the faceplate on a panel-mount cable and is not mounted on the card. Reviewer: J1-J4 and SW1/SW2 are stand-ins. The BNCs overhang the edge by design (per silk), and the BNC model's flange is wider than the silk outline.
4. /workspace/bkm68-visuals/renders/04-pi-mount-closeup.png: **[STAND-IN]** Close-up of the Pi 5 mount: the 40-pin J32 header, the J34 JST-VH 5 V output to the Pi, mounting holes H3-H6 inside the RPI5 MOUNT 56x85 outline, J26/J33 headers, and the HDMI keepout box at left. Reviewer: J32 uses a 2x20 male vertical header model because the BOM has not fixed the part (male/female, height). U15 at the right edge is a stand-in. No Pi is shown.

## Schematics (wired-schematic branch)

### Sheet 1/7 root (A4)
5. /workspace/bkm68-visuals/schematics/1-root/00-overview.png: Full sheet with dashed block boxes. Root sheet: how the seven sheets fit together.
6. /workspace/bkm68-visuals/schematics/1-root/01-root-a.png: The four sheets that make up Martin Hejnfelt's original BKM-68X alternative card (video, FPGA, monitor connectors, power). Reviewer: hierarchical sheet symbols only.
7. /workspace/bkm68-visuals/schematics/1-root/02-root-b.png: The two sheets added for the Raspberry Pi 5 version: Pi USB (video DAC) and the USB-C power section. Reviewer: sheet files pi-usb.sch and usbmove-power.sch.

### Sheet 2/7 Video (A4)
8. /workspace/bkm68-visuals/schematics/2-video/00-overview.png: Full sheet with dashed block boxes. Video sheet: input termination, amplifiers, sync handling and output switching.
9. /workspace/bkm68-visuals/schematics/2-video/01-video-inputs.png: The four BNC video inputs, each with a slide switch that turns 75-ohm termination on or off. Reviewer: J1-J4, SW3-SW6 with R1-R4 75R; clamp diodes D1-D8 are marked NM (not mounted).
10. /workspace/bkm68-visuals/schematics/2-video/02-video-ths7374.png: Input video amplifier that buffers the R, G, B and sync signals. Reviewer: U2 THS7374, AC-coupled inputs, outputs PR_R_AMP / Y_G_AMP / PB_B_AMP / EXT_SYNC_AMP.
11. /workspace/bkm68-visuals/schematics/2-video/03-video-sync-cond.png: Cleans up the sync signal: a filter switched between SD and HD, plus an inverter. Reviewer: R80/C54/C55 with Q1 MMBT3904 (ISL_SD_HD), U16 74LVC1G14 inverter; U1C (ADG1611 section) is drawn here but unused.
12. /workspace/bkm68-visuals/schematics/2-video/04-video-out-switches.png: Analog switches that connect or disconnect the video outputs to the monitor. Reviewer: U1A/U1B/U1D ADG1611 gated by /VIDEO_OE, 150R/75R networks R9-R14, test points J5-J7.
13. /workspace/bkm68-visuals/schematics/2-video/05-video-sync-sep.png: Pulls the sync timing out of the video signal. Reviewer: U3 ISL59885 sync separator, CSYNC/HSYNC/VSYNC_SEP outputs.
14. /workspace/bkm68-visuals/schematics/2-video/06-video-adg734.png: Switches that pick which signal is used for Y/G normalisation and which source provides sync. Reviewer: U4A/U4B ADG734.
15. /workspace/bkm68-visuals/schematics/2-video/07-video-sync-buffers.png: Buffers that drive the HSYNC/VSYNC lines to the monitor. Reviewer: U8 TC7WH125 enabled by /VIDEO_OE, series R71/R72, test points J8/J11.
16. /workspace/bkm68-visuals/schematics/2-video/08-video-isl4089.png: Normalises the green/luma signal level using the sync timing. Reviewer: U17 ISL4089, Y_G_AMP -> Y_G_NORM, HOLD driven by /CSYNC.

### Sheet 3/7 Connectors (A4)
17. /workspace/bkm68-visuals/schematics/3-connectors/00-overview.png: Full sheet with dashed block boxes. Connectors sheet: the two 100-pin monitor connectors and monitor JTAG.
18. /workspace/bkm68-visuals/schematics/3-connectors/01-conn-cn985.png: First of the two 100-pin connectors that plug into the BVM monitor; carries video and sync. Reviewer: CN985 TX24-100R-LT-H1E, rows A/B 1-50.
19. /workspace/bkm68-visuals/schematics/3-connectors/02-conn-cn986.png: Second 100-pin monitor connector: power rails, the 8-bit slot bus and JTAG. Reviewer: CN986, +/-15 V, +/-6 V, STBY_5V, AD0-AD7, slot control lines.
20. /workspace/bkm68-visuals/schematics/3-connectors/03-conn-j12.png: Small 5-pin JTAG header for the monitor-side JTAG lines. Reviewer: J12 JTAG_3.3/TDI/TDO/TMS/TCK.

### Sheet 4/7 Powersupply (A4)
21. /workspace/bkm68-visuals/schematics/4-powersupply/00-overview.png: Full sheet with dashed block boxes. Power-supply sheet: 3.3 V logic regulator, analog supplies and FPGA supply pins.
22. /workspace/bkm68-visuals/schematics/4-powersupply/01-pwr-3v3.png: 3.3 V regulator that runs the digital logic from the monitor's standby 5 V. Reviewer: U11 BA33BC0FP-E2, C19 10uF in, C18 330uF low-ESR out.
23. /workspace/bkm68-visuals/schematics/4-powersupply/02-pwr-j18.png: Two-pin header that exposes standby 5 V. Reviewer: J18 STBY_5V / GNDD.
24. /workspace/bkm68-visuals/schematics/4-powersupply/03-pwr-bulk.png: Bulk capacitors on the standby-5 V and 3.3 V rails. Reviewer: C23/C24 on STBY_5V, C58/C59 on +3.3V.
25. /workspace/bkm68-visuals/schematics/4-powersupply/04-pwr-analog.png: Analog supply section (outlined in the original sheet, not added here): filtering and the -5 V / +5 V analog regulators. Reviewer: U13 LM2990SX-5.0, U14 BA50BC0FP-E2, C14-C17, C25, C26, C28, C29, C56/C57/C61/C68/C70.
26. /workspace/bkm68-visuals/schematics/4-powersupply/05-pwr-fpga.png: Power pins of the FPGA and their decoupling capacitors. Reviewer: U15J 10M08SC VCCA/VCC_ONE, C30-C39 0.1uF.

### Sheet 5/7 FPGA (A3)
27. /workspace/bkm68-visuals/schematics/5-fpga/00-overview.png: Full sheet with dashed block boxes. FPGA sheet: the MAX 10 FPGA, slot-bus buffers, clock, JTAG and buttons.
28. /workspace/bkm68-visuals/schematics/5-fpga/01-fpga-ad-in.png: Input buffers for the monitor's 8-bit slot data bus into the FPGA. Reviewer: U5/U6 74LVC14, AD0-AD7 -> FPGA_ADIN0-7.
29. /workspace/bkm68-visuals/schematics/5-fpga/02-fpga-ad-out.png: Driver that lets the FPGA put data back onto the slot bus. Reviewer: U10 74LVC541, OE from FPGA_AD_OE, series 47R/22R.
30. /workspace/bkm68-visuals/schematics/5-fpga/03-fpga-force-video.png: Two push buttons to force the video output on. Reviewer: SW1/SW2 (FORCE_VIDEO, FORCE_VIDEO2) with 10K pull-ups R46/R77.
31. /workspace/bkm68-visuals/schematics/5-fpga/04-fpga-slot-ctrl.png: Buffers for the slot-bus control lines and the interrupt line back to the monitor. Reviewer: U7 74LVC14 (R/W, A_D, RESET, CLK_RW, SLOT_SI), U12 TC7SZ125 SLOT_IRQ driver.
32. /workspace/bkm68-visuals/schematics/5-fpga/05-fpga-sync-buf.png: Buffers the separated sync signals into the FPGA. Reviewer: U19 74LVC2G34, R42/R43 68R.
33. /workspace/bkm68-visuals/schematics/5-fpga/06-fpga-osc.png: 50 MHz clock for the FPGA. Reviewer: U9 KC2520Z50 oscillator, CLK_50MHz.
34. /workspace/bkm68-visuals/schematics/5-fpga/07-fpga-jtag.png: Programming header for the FPGA. Reviewer: J14 2x5 JTAG, TDI/TMS 10K pull-up, TCK 1K pull-down, C50-C53 10pF, D9-D12 NM.
35. /workspace/bkm68-visuals/schematics/5-fpga/08-fpga-leds.png: Two debug LEDs. Reviewer: D13/D14 with R82/R83 on DBG1/DBG2.
36. /workspace/bkm68-visuals/schematics/5-fpga/09-fpga-tps.png: Three test points. Reviewer: J19-J21 TP_NORM_Y_G, TP_RGB_COMP_X, TP_HD_SD_X.
37. /workspace/bkm68-visuals/schematics/5-fpga/10-fpga-decoupling.png: Decoupling capacitors for the FPGA's 3.3 V supply. Reviewer: C40-C49, C60.
38. /workspace/bkm68-visuals/schematics/5-fpga/11-fpga-bank8.png: FPGA configuration pull-ups and the sync outputs. Reviewer: U15I bank 8, R44/R45/R73 10K, R78/R79 22R on VSYNC_OUT/HSYNC_OUT.

### Sheet 6/7 Pi USB (A2)
39. /workspace/bkm68-visuals/schematics/6-pi-usb/00-overview.png: Full sheet with dashed block boxes. Pi USB sheet (Pi 5 addition): Pi 5 DPI header, ADV7123 video DAC, sync combiner, and the HDMI off-board note.
40. /workspace/bkm68-visuals/schematics/6-pi-usb/01-piusb-hdmi-note.png: HDMI is not on this card: the Pi 5's micro-HDMI goes through a 300 mm panel-mount cable to a jack on the rear faceplate. Reviewer: text note only, no HDMI copper; references the rear-edge HDMI PANEL KEEPOUT box (x 51.54-91.54, y 146-182.5).
41. /workspace/bkm68-visuals/schematics/6-pi-usb/02-piusb-j32.png: The Raspberry Pi 5's 40-pin header: the Pi sends its digital RGB video (DPI) out on these pins. Reviewer: J32, DPI_R/G/B, PCLK, DE, HSYNC/VSYNC, PI_GND.
42. /workspace/bkm68-visuals/schematics/6-pi-usb/03-piusb-adv7123.png: Video DAC that turns the Pi's digital colour signal into analog R, G, B. Reviewer: U20 ADV7123, DPI_R/G/B inputs, RSET/COMP/VREF parts.
43. /workspace/bkm68-visuals/schematics/6-pi-usb/04-piusb-dac-decoupling.png: Supply decoupling for the video DAC. Reviewer: C94-C97, C99 (0.1uF / 0.01uF).
44. /workspace/bkm68-visuals/schematics/6-pi-usb/05-piusb-rgb-out.png: The DAC outputs, terminated in 75 ohms, wired into the card's existing R/G/B video inputs. Reviewer: R94-R96 75R, wire pads J29-J31 -> PR_R_IN / Y_G_IN / PB_B_IN.
45. /workspace/bkm68-visuals/schematics/6-pi-usb/06-piusb-csync.png: Combines the Pi's horizontal and vertical sync into one composite-sync signal. Reviewer: U23 74LVC1G02 NOR, DPI_HSYNC + DPI_VSYNC -> DPI_SYNC.
46. /workspace/bkm68-visuals/schematics/6-pi-usb/07-piusb-dac-ldo.png: 3.3 V supply for the DAC, taken from the Pi's 5 V pins. Reviewer: J26 (Pi GPIO pins 2/4/6) -> U22 AP2112K-3.3, C100/C101 1uF -> DAC_3V3.
47. /workspace/bkm68-visuals/schematics/6-pi-usb/08-piusb-r97.png: Zero-ohm link joining the card ground to the Pi ground. Reviewer: R97 0R, GND - PI_GND.
48. /workspace/bkm68-visuals/schematics/6-pi-usb/09-piusb-holes.png: The four mounting holes for the Raspberry Pi 5. Reviewer: H3-H6, 2.7 mm NPTH.

### Sheet 7/7 Raspberry BKM68 power (A3)
49. /workspace/bkm68-visuals/schematics/7-raspberry-bkm68-power/00-overview.png: Full sheet with dashed block boxes. Raspberry BKM68 power sheet (Pi 5 addition): USB-C PD inlet, load switch, over-voltage clamp, 5 V out to the Pi.
50. /workspace/bkm68-visuals/schematics/7-raspberry-bkm68-power/01-pwr5-j25.png: USB-C power inlet for the Pi section. Reviewer: J25 GCT USB4105, CC1/CC2 to U24.
51. /workspace/bkm68-visuals/schematics/7-raspberry-bkm68-power/02-pwr5-stusb4500.png: USB Power Delivery controller that asks the charger for 5 V at the required current. Reviewer: U24 STUSB4500QTR, C104/C105, I2C pull-ups R101/R102, also R98-R100 and R104.
52. /workspace/bkm68-visuals/schematics/7-raspberry-bkm68-power/03-pwr5-j33.png: Header for programming the USB-PD controller over I2C. Reviewer: J33 PD_I2C (GND, 3V3, SCL, SDA).
53. /workspace/bkm68-visuals/schematics/7-raspberry-bkm68-power/04-pwr5-q2.png: P-MOSFET switch that connects USB-C power through to the Pi. Reviewer: Q2 AO4407C, J25_VBUS -> PI_5V.
54. /workspace/bkm68-visuals/schematics/7-raspberry-bkm68-power/05-pwr5-ovp.png: Over-voltage protection that turns the switch off if the input voltage is too high. Reviewer: U25 TLV431 + Q4 MMBT3906 acting on Q2's gate, R105-R110, D15, D16.
55. /workspace/bkm68-visuals/schematics/7-raspberry-bkm68-power/06-pwr5-j34.png: 2-pin 5 V power connector for the Pi 5. Reviewer: J34 JST B2P-VH, PI_5V / PI_GND.

## HDMI note
56. /workspace/bkm68-visuals/schematics/6-pi-usb/01-piusb-hdmi-note.png: The HDMI note as plotted on the Pi USB sheet: HDMI is off-board. The Pi 5 micro-HDMI goes through a 300 mm panel-mount cable (BOM W1, Farsince FSP1003) to an HDMI Type A jack on the rear faceplate, and the card carries no HDMI copper. Reviewer: the note is in local commit 7e12506 on top of wired-schematic 3edc724 (not pushed). The keepout box it cites appears in renders 2-4.
