# Fit visuals: Sony BVM-A20 option slot and the BKM-68X card with Pi 5

Image-only visuals. No project files were changed. All three images are illustrative where they show the slot size: Sony never published the slot gap, and nobody has measured Mariel's A20.

## 01-a20-rear.png
- Layman: This is the back of the Sony A20 monitor, drawn by Sony. The three red boxes are the input option slots. The BKM-68X card, or this Pi version, slides into one of them from the back.
- Reviewer: Sony operation manual rear-panel drawing (printed p.12), with the three adaptor positions outlined. Slot count is from Sony's BVM-A brochure. The drawing is not to a published slot size.

## 02-a20-slot-closeup.png
- Layman: A closer look at the slots. It shows the slot covers, where the card goes in under the positioning mark, and Sony's picture of the card sliding in. Sony does not give the slot size, so it has to be measured on the real monitor.
- Reviewer: Crops from Sony operation manual p.12 (covers) and p.10 (insertion step 2 and positioning-mark inset). Notes that Sony's 25 x 256 x 248 mm (w/h/d) is the BKM-68X adaptor's maximum external size, not the slot gap (sourced, not measured).

## 03-slide-in-diagram.png
- Layman: Two pictures in one. Part A shows the card sliding into a slot from the back, with a Raspberry Pi 5 sitting face-up on standoffs and joined by a ribbon cable. Part B shows how far the Pi sticks out from the card. Nobody knows yet how much room the slot gives, so the verdict is "FIT: NOT VERIFIED".
- Reviewer: Part A uses Sony's insertion drawing, a real rear photo (immerhax.com) with INPUT OPTION 1-3 marked, and renders of the card with the official Pi 5 model face-up on standoffs at H3-H6, ribbon to J32. The standoff height in the renders is a placeholder. Part B is a cross-section sketch: Pi 5 about 21 mm tall at the USB stack, about 16 mm above its own PCB, plus standoff height. Estimates: face-up on 11 mm standoffs about 28.5 mm, on 5 mm about 23 mm, face-down about 18-19 mm (needs redesign). "Sony max card envelope: 25 mm (sourced, not a measured slot gap)". Available room: "UNMEASURED: needs a measurement on Mariel's A20". The next card / chassis line is a placeholder, not a slot size. Verdict box: "FIT: NOT VERIFIED", with the one measurement needed: the inside width of an empty option slot with the cover removed, side wall to side wall, checked all the way back to the connector.

Sources: see SOURCES.md. Scripts: make01.py, make02.py, make03.py.

