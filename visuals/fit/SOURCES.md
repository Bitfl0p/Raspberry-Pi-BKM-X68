# Fit visuals: sources

All files are in /workspace/bkm68-visuals/fit/. Reference material is in fit/refs/.

## Reference files

| File in fit/refs/ | What it is | Source |
|---|---|---|
| BVM-A20F1U_Operation_Manual_archive.pdf | Sony BVM-A20F1U/A20F1M/A20F1A Operation Manual | https://archive.org/download/sony-pdf-repository-76f255925c3b/BVM-A20F1UA20F1MA20F1A.pdf |
| ref_om_p80_rear_panel-080.png | Page of that manual, "Rear Panel of Monitor" (printed p.12) | same |
| ref_om_p78_install400-078.png | Page of that manual, "Installing a Decoder Adaptor" (printed p.10) | same |
| BVM-A_brochure.pdf | Sony BVM-A Series brochure ("Three input board slots are available on all models.") | https://archive.org/download/sony_BVM-A_series/BVM-A_series.pdf |
| BVMA20F1UMA_SM.pdf | Sony BVM-A20F1U service manual (searched for slot dimensions; none found) | https://archive.org/download/sony-bvm-a-20-f-1-u-service-manual/Sony_BVM-A20F1U_ServiceManual.pdf (archive.org item https://archive.org/details/manual_BVMA20F1UMA_SM_SONY_EN) |
| BKM-68X_OperationManual.pdf, BKM68X_OM_retrorgb.pdf | Sony BKM-61D/62HS/68X Operation Manual (the two files are identical) | https://www.retrorgb.com/assets/monitormanual/Sony_BKM-68x_OperationManual_rev2.pdf |
| immerhax_20210312.jpg | Photo of the rear of a BVM-A with slot covers labelled SLOT No. 1-9, INPUT OPTION 1/2/3 | Hejnfelt's project site https://www.immerhax.com (exact image URL not recorded) |
| crtdb_1..5.jpg | Photos of BVM-A20F1U, front and side (not used in the three images) | https://crtdatabase.com/crts/sony/sony-bvm-a20f1u |
| ref_raspberry-pi-5-mechanical-drawing.pdf | Raspberry Pi 5 mechanical drawing (85 x 56 mm, mounting holes) | Raspberry Pi Ltd drawing RP-008347-DS-1 (copy at /workspace/a20-rear-model/) |
| ref_pi5_mounted_angled_render.png, ref_pi5_mounted_side_render.png | Renders of the card with the Pi 5 face-up on standoffs, ribbon to J32, made by the parallel render worker from the official Raspberry Pi 5 STEP model | copies of /workspace/bkm68-visuals/work/pi5/t_ang.png and t_side.png |
| ref_card_02-top_render.png | Top render of the bare card | copy of /workspace/bkm68-visuals/renders/02-top.png |

## Numbers used

| Number | Value | Status |
|---|---|---|
| Card outline | 230.4 x 233.5 mm | Read from the board file /workspace/bkm68-visual-audit/main/bkm-68x-simple.kicad_pcb. 230.4 mm is the depth into the monitor (CN985/CN986 at board x about 269, BNC inputs at x about 59); 233.5 mm is the height. |
| Board thickness | 1.6 mm | Read from the same board file, "(thickness 1.6)". |
| Pi mount holes | H3 (108, 147.7), H4 (157, 147.7), H5 (108, 205.7), H6 (157, 205.7) | Read from the same board file. |
| Pi 5 board | 85 x 56 mm | Raspberry Pi 5 mechanical drawing. |
| Pi 5 height | about 21 mm tall at the USB stack, about 16 mm above its own PCB | Given in the task brief. |
| Sony max card envelope | 25 mm. Sony lists "Maximum external dimensions (w/h/d) 25 x 256 x 248 mm" for the BKM-62HS/68X adaptors | SOURCED, NOT MEASURED. Sony BKM-61D/62HS/68X Operation Manual, specifications. This is the adaptor module's own outside size. It is not a measured slot gap, and Sony does not say the slot is 25 mm wide. |
| Standoff height | not decided | - |
| Room above card, estimates | face-up on 11 mm standoffs about 28.5 mm; face-up on 5 mm standoffs about 23 mm; face-down about 18-19 mm (needs redesign) | ESTIMATES supplied in the task brief. Not measured. |
| Slot gap / inside width / neighbouring-card spacing | unknown | Sony never published it. Nobody has measured Mariel's A20. Not drawn to any value. |

## Search result
The A20 operation manual, service manual and brochure were searched for slot pitch, slot width, slot gap and spacing between slots. No slot dimension was found.

