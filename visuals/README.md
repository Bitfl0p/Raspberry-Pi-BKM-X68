# Raspberry Pi BKM 68X: pictures of the card and its schematics

## What this is

Raspberry Pi BKM 68X is a circuit board that lets a Raspberry Pi 5 send video to a Sony PVM/BVM CRT monitor. It is derived from Martin Hejnfelt's BKM-68X alternative input card (2021), which plugs into the monitor's option slot. It keeps Hejnfelt's card outline of 230.4 x 233.5 mm. Like his design, it is released under the CERN Open Hardware Licence version 2, Weakly Reciprocal (CERN-OHL-W). The license text is in [`../LICENCE.txt`](../LICENCE.txt), and the project files are at https://github.com/Bitfl0p/Raspberry-Pi-BKM-X68.

This folder holds 3D pictures of the card and pictures of every schematic sheet, so you can look at the design without installing KiCad.

## Things to know before you look

- **The board is not manufacture-ready.** It is for review only. Some parts and design choices are still open (see the [project README](../README.md)).
- **Some 3D models are stand-ins.** Where the real part is not fixed yet, or no matching model was available, a similar-looking model is shown instead. These are the BNC inputs J1-J4, the buttons SW1/SW2, the FPGA U15, the analog switch U1 and the Pi header J32. The two board-edge brackets H1/H2 have no model at all. [`model-assignments.csv`](model-assignments.csv) lists every part and its model.
- **No Raspberry Pi is shown in the renders.** The Pi mount area is empty.
- **HDMI is off-board.** HDMI stays digital. The Pi 5's micro-HDMI port connects through a 300 mm panel-mount cable (Farsince FSP1003, BOM item W1) to an HDMI Type A jack on the rear faceplate. There is no HDMI copper or circuitry on the card. The board only has a marked area labelled "HDMI PANEL KEEPOUT".
- **The board silkscreen still shows the old text.** The printed text on the card reads "BKM-68X Alternative / (SKM-69X) / (2021) Martin Hejnfelt / www.immerhax.com". The schematic title blocks have been renamed to "Raspberry Pi BKM 68X", but the board file is locked, so the silkscreen and the board title block have not been changed yet.
- **Where the schematic pictures come from.** All schematic pictures were made from the `wired-schematic` branch, where the Pi sheets are drawn with wires so they are easier to read. The same pictures are used on both branches. They were plotted with KiCad 5.1.12. The dashed blue boxes and their labels were added on top of the plots to group each part of the circuit. Some file and sheet names still say "usbmove", which was the project's earlier working name.
- [`manifest.md`](manifest.md) is the detailed image list, with reviewer notes for each picture.

## Updated Dec 19, 2026: fresh renders of the current 4-layer board

These renders were made from the current board file [`../j32-relocated/bkm-68x-j32moved.kicad_pcb`](../j32-relocated/bkm-68x-j32moved.kicad_pcb) (4 layers, shrouded `J32` on the west side beside the face-up Pi 5, onboard 5.1 V / 5 A buck converter, current silkscreen title). They replace the older angled, top and Pi 5 renders.

- [Angled view](renders/01-hero-angled.png): the whole card from an angle, with `J32` beside the Pi mount and the buck converter near the USB-C power section.
- [Top view](renders/02-top.png): straight from above, printed labels readable.
- [Bottom view](renders/03-bottom.png): the bottom side, seen from below. All parts are on the top side.
- [Top view with numbered callouts](renders/23-top-annotated-callouts.png): `J1`-`J4`, `J25`, `U24`, `J33`, the buck converter, `J34`, `J32`, the Pi 5 mount, `U20`, `U23`, `J14`, `CN985`/`CN986`, and the 230.4 x 233.5 mm outline.
- [Pi 5 mounted, angled view](renders/05-pi5-mounted-angled.png): the Raspberry Pi 5 face-up on 5 mm standoffs, with the ribbon from `J32` beside it.

The older pictures further down this page (rear edge, Pi mount close-up, side views, slot insertion, before/after) are kept for reference and may show an earlier state of the board. The same fresh renders are in [`../docs/images/`](../docs/images/).

## 3D renders of the card

1. [Three-quarter view](renders/01-hero-angled.png): the whole card seen from an angle. You can see the four BNC video inputs and the USB-C power inlet on the rear edge, the two large connectors that plug into the monitor on the opposite edge, and the empty space where the Raspberry Pi 5 would sit. Updated 2026-12-16: this render shows the final layout, with the 40-pin Pi header J32 on the west side beside the Pi (board file j32-relocated/bkm-68x-j32moved.kicad_pcb).
2. [Top view](renders/02-top.png): the card seen straight from above, with the printed labels readable. It shows Hejnfelt's video card plus the added Pi 5 parts: the Pi mount outline, the Pi header, the Pi power connector, the USB-C power section and the HDMI PANEL KEEPOUT box. Updated 2026-12-16: this render shows the final layout, with the 40-pin Pi header J32 on the west side beside the Pi (board file j32-relocated/bkm-68x-j32moved.kicad_pcb).
3. [Rear edge](renders/03-rear-edge.png): the edge that faces the back of the monitor, with the four BNC inputs, the two "force video" buttons and the USB-C power inlet. The shaded box next to the USB-C inlet is the HDMI PANEL KEEPOUT area, kept clear because HDMI goes to the faceplate by cable.
4. [Pi mount close-up](renders/04-pi-mount-closeup.png): a close look at where the Raspberry Pi 5 goes. It shows the 40-pin header that carries the Pi's video, the 5 V power connector for the Pi, and the four mounting holes, with the HDMI keepout box at the left.

## Schematic sheets

Each sheet has a full-sheet overview, followed by close-ups of its main parts.

### Sheet 1/7: root
[Overview](schematics/1-root/00-overview.png): the top-level sheet, which shows how the seven sheets fit together as links to the other sheets.
- [Original card sheets](schematics/1-root/01-root-a.png): links to the four sheets that make up Hejnfelt's original card (video, connectors, power supply and FPGA).
- [Raspberry Pi sheets](schematics/1-root/02-root-b.png): links to the two sheets added for the Raspberry Pi 5 version (Pi USB and the USB-C power section).
- Labelled versions with a large sheet number, file name and short description inside each link (the overview also marks the blank title-block fields "Company: (blank)", "Date: (blank)" and "(blank)" next to Rev): [overview](schematics/1-root/00-overview-labelled.png), [original card sheets](schematics/1-root/01-root-a-labelled.png), [Raspberry Pi sheets](schematics/1-root/02-root-b-labelled.png).

### Sheet 2/7: Video
[Overview](schematics/2-video/00-overview.png): Hejnfelt's video path, from the BNC inputs through the amplifiers and sync handling to the output switches.
- [Video inputs](schematics/2-video/01-video-inputs.png): the four BNC inputs, each with a switch that turns 75-ohm termination on or off.
- [Video amplifier](schematics/2-video/02-video-ths7374.png): the amplifier that buffers the incoming video and sync signals.
- [Sync conditioning](schematics/2-video/03-video-sync-cond.png): a filter and an inverter that clean up the sync signal.
- [Output switches](schematics/2-video/04-video-out-switches.png): switches that connect or disconnect the video outputs going to the monitor.
- [Sync separator](schematics/2-video/05-video-sync-sep.png): pulls the horizontal and vertical sync timing out of the video signal.
- [Signal select switches](schematics/2-video/06-video-adg734.png): switches that choose which signal is used for level normalisation and where sync comes from.
- [Sync buffers](schematics/2-video/07-video-sync-buffers.png): buffers that drive the sync lines to the monitor.
- [Level normaliser](schematics/2-video/08-video-isl4089.png): sets the green/luma signal level using the sync timing.

- Labelled overview: [overview labelled](schematics/2-video/00-overview-labelled.png). It marks the blank title-block fields: "Company: (blank)", "Date: (blank)" and "(blank)" next to Rev.
### Sheet 3/7: Connectors
[Overview](schematics/3-connectors/00-overview.png): the two 100-pin connectors that plug the card into the monitor.
- [First monitor connector](schematics/3-connectors/01-conn-cn985.png): carries video and sync to the monitor.
- [Second monitor connector](schematics/3-connectors/02-conn-cn986.png): carries the power rails, the monitor's data bus and the programming (JTAG) lines.
- [Monitor JTAG header](schematics/3-connectors/03-conn-j12.png): a small header for the monitor-side programming lines.

- Labelled overview: [overview labelled](schematics/3-connectors/00-overview-labelled.png). It marks the blank title-block fields: "Company: (blank)", "Date: (blank)" and "(blank)" next to Rev.
### Sheet 4/7: Powersupply
[Overview](schematics/4-powersupply/00-overview.png): the card's own power supplies, fed from the monitor.
- [3.3 V regulator](schematics/4-powersupply/01-pwr-3v3.png): makes the 3.3 V supply for the digital logic.
- [Standby 5 V header](schematics/4-powersupply/02-pwr-j18.png): a two-pin header that exposes the monitor's standby 5 V.
- [Bulk capacitors](schematics/4-powersupply/03-pwr-bulk.png): large capacitors that smooth the 5 V and 3.3 V supplies.
- [Analog supplies](schematics/4-powersupply/04-pwr-analog.png): filtering and the +5 V and -5 V supplies for the analog video circuits.
- [FPGA power pins](schematics/4-powersupply/05-pwr-fpga.png): the FPGA's power pins and their small capacitors.

- Labelled overview: [overview labelled](schematics/4-powersupply/00-overview-labelled.png). It marks the blank title-block fields: "Company: (blank)", "Date: (blank)" and "(blank)" next to Rev.
### Sheet 5/7: FPGA
[Overview](schematics/5-fpga/00-overview.png): the FPGA chip that talks to the monitor, with its buffers, clock, programming header and buttons.
- [Data bus input buffers](schematics/5-fpga/01-fpga-ad-in.png): bring the monitor's data bus into the FPGA.
- [Data bus output driver](schematics/5-fpga/02-fpga-ad-out.png): lets the FPGA send data back to the monitor.
- [Force video buttons](schematics/5-fpga/03-fpga-force-video.png): two push buttons that force the video output on.
- [Control line buffers](schematics/5-fpga/04-fpga-slot-ctrl.png): buffers for the monitor's control lines and the interrupt line.
- [Sync buffers](schematics/5-fpga/05-fpga-sync-buf.png): pass the separated sync signals to the FPGA.
- [Clock](schematics/5-fpga/06-fpga-osc.png): the 50 MHz clock for the FPGA.
- [FPGA programming header](schematics/5-fpga/07-fpga-jtag.png): the header used to program the FPGA.
- [Debug LEDs](schematics/5-fpga/08-fpga-leds.png): two small LEDs for debugging.
- [Test points](schematics/5-fpga/09-fpga-tps.png): three test points for checking signals.
- [Decoupling capacitors](schematics/5-fpga/10-fpga-decoupling.png): small capacitors on the FPGA's 3.3 V supply.
- [Configuration and sync outputs](schematics/5-fpga/11-fpga-bank8.png): FPGA setup resistors and the sync outputs.

- Labelled overview: [overview labelled](schematics/5-fpga/00-overview-labelled.png). It marks the blank title-block fields: "Company: (blank)", "Date: (blank)" and "(blank)" next to Rev.
### Sheet 6/7: Pi USB
[Overview](schematics/6-pi-usb/00-overview.png): the Raspberry Pi 5 additions. The Pi's digital video comes in on its 40-pin header and a video DAC chip turns it into analog video for the card.
- [HDMI note](schematics/6-pi-usb/01-piusb-hdmi-note.png): the note on this sheet explaining that HDMI is off-board: Pi 5 micro-HDMI, then the 300 mm panel cable (W1, Farsince FSP1003), then an HDMI Type A jack on the rear faceplate.
- [Pi 5 header](schematics/6-pi-usb/02-piusb-j32.png): the 40-pin header where the Pi's digital RGB video comes in.
- [Video DAC](schematics/6-pi-usb/03-piusb-adv7123.png): the chip that turns the Pi's digital colour signals into analog red, green and blue.
- [DAC decoupling](schematics/6-pi-usb/04-piusb-dac-decoupling.png): small capacitors on the DAC's power supply.
- [DAC outputs](schematics/6-pi-usb/05-piusb-rgb-out.png): the DAC's outputs, wired into the card's existing video inputs.
- [Sync combiner](schematics/6-pi-usb/06-piusb-csync.png): combines the Pi's horizontal and vertical sync into one signal.
- [DAC power supply](schematics/6-pi-usb/07-piusb-dac-ldo.png): a small 3.3 V regulator for the DAC.
- [Ground link](schematics/6-pi-usb/08-piusb-r97.png): a zero-ohm link joining the card ground to the Pi ground.
- [Pi mounting holes](schematics/6-pi-usb/09-piusb-holes.png): the four mounting holes for the Raspberry Pi 5.

- Labelled overview: [overview labelled](schematics/6-pi-usb/00-overview-labelled.png). It marks the blank company field in the title block as "Company: (blank)".
### Sheet 7/7: Raspberry BKM68 power
[Overview](schematics/7-raspberry-bkm68-power/00-overview.png): the power section that feeds the Pi from USB-C.
- [USB-C power inlet](schematics/7-raspberry-bkm68-power/01-pwr5-j25.png): the USB-C socket where power comes in.
- [USB Power Delivery controller](schematics/7-raspberry-bkm68-power/02-pwr5-stusb4500.png): negotiates 5 V power with the USB-C charger.
- [Programming header](schematics/7-raspberry-bkm68-power/03-pwr5-j33.png): a header for setting up the power delivery controller.
- [Load switch](schematics/7-raspberry-bkm68-power/04-pwr5-q2.png): a transistor switch that connects USB-C power through to the Pi.
- [Over-voltage protection](schematics/7-raspberry-bkm68-power/05-pwr5-ovp.png): turns the switch off if the input voltage is too high.
- [Pi power connector](schematics/7-raspberry-bkm68-power/06-pwr5-j34.png): the 2-pin connector that sends 5 V to the Raspberry Pi 5.

- Labelled overview: [overview labelled](schematics/7-raspberry-bkm68-power/00-overview-labelled.png). It marks the blank company field in the title block as "Company: (blank)".

## Raspberry Pi 5 mounted on the card

5. [Pi 5 mounted, angled view](renders/05-pi5-mounted-angled.png): the card seen from an angle with a Raspberry Pi 5 sitting face-up on standoffs over the Pi mount. Illustrative; standoff height not chosen (12 mm placeholder). Updated 2026-12-16: this render shows the final layout, with the 40-pin Pi header J32 on the west side beside the Pi (board file j32-relocated/bkm-68x-j32moved.kicad_pcb). A ribbon cable runs from J32 up to the Pi.
6. [Pi 5 mounted, side view](renders/06-pi5-mounted-side.png): the same setup seen from the side, showing the gap between the card and the Pi. Illustrative; standoff height not chosen (12 mm placeholder).
7. [Pi 5 mounted, side view with dimensions](renders/06-pi5-mounted-side-dims.png): the side view with the standoff height and the height of the Pi's top above the card marked. Illustrative; standoff height not chosen (12 mm placeholder).

## Will it fit in the Sony BVM-A20 option slot?

- [Back of the A20 monitor](fit/01-a20-rear.png): Sony's drawing of the monitor's back, with the three option slots marked. FIT: NOT VERIFIED; no measured A20 slot width.
- [Slot close-up](fit/02-a20-slot-closeup.png): a closer look at the slots and at Sony's picture of a card sliding in. FIT: NOT VERIFIED; no measured A20 slot width.
- [Slide-in diagram](fit/03-slide-in-diagram.png): the card with the Pi 5 sliding into a slot, and a side sketch of how far the Pi sticks out. FIT: NOT VERIFIED; no measured A20 slot width.
- [Fit visuals guide](fit/README.md): a plain-language and a reviewer note for each of the three fit images. FIT: NOT VERIFIED; no measured A20 slot width.
- [Fit visuals sources](fit/SOURCES.md): where each reference picture and number came from, and which numbers are estimates. FIT: NOT VERIFIED; no measured A20 slot width.
