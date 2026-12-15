# BKM-68X derivative card with Raspberry Pi 5 video (usbmove)

> **Status: NOT ready to manufacture.** See the status section below before using any of these files.

## What this board is

This is a modified version of **Martin Hejnfelt's BKM-68X alternative input board**, an open-hardware replacement input card for Sony BVM-A broadcast monitors. It keeps Hejnfelt's card outline, **230.4 x 233.5 mm** (checked on the board outline layer), and adds a way for a **Raspberry Pi 5** to send video to the monitor: the Pi's DPI (parallel display) output goes into the **ADV7123 video DAC, U20**, which turns it into the analogue video the card passes on to the monitor.

The current board file is `bkm-68x-simple.kicad_pcb`, lock **91ddb082** (sha256 `91ddb082bd26ffca425f3336412505af856e953244df213036b853a6796f3a76`).

## Main features (as found in the board file)

- **Pi 5 ribbon connector J32 (40-pin, 2x20).** On the board, J32 pins **1, 2 and 4 have no net**, and no track, via or copper pour touches them. The 5 V supply (PI_5V) is therefore **not** on J32 pins 2/4. The other J32 pins carry the DPI video signals and ground (PI_GND) only. Pin 1, which is the Pi's 3.3 V pin, is also left unconnected.
  - The Pi mount and the ribbon are **not decided yet** (see Status). J32 as drawn is only correct for a straight 1:1 ribbon to a **face-up** Pi.
- **Separate Pi power connector J34.** J34 is a 2-pin through-hole connector with the footprint `JST_VH_B2P-VH_1x02_P3.96mm_Vertical` (JST VH, 3.96 mm pitch). Pin 1 is PI_5V and pin 2 is PI_GND. It feeds the Pi through a separate 2-wire lead.
  - **5 A is the target, not a delivered figure.** With the planned 20 AWG lead, the calculation gives about **3.8 A typical / 1.7 A worst case** while keeping the Pi at 4.75 V or more (5.0 V into J25). An 18 AWG lead is an option under consideration; it has not been approved or added.
- **Power input J25 (USB-C).** J25 is a GCT USB4105 USB-C receptacle on the **rear (back) edge** of the card, the same edge as the four input BNCs. Its face is flush with that edge at x = 51.54. The **STUSB4500 (U24)** handles USB PD negotiation, and a load switch (Q2) with over-voltage protection sits after it.
- **HDMI is digital only.** HDMI goes through a panel-mount cable from the Pi 5 micro-HDMI port to the rear faceplate. There is **no HDMI copper on the board**; the board only has an "HDMI PANEL KEEPOUT" marking. The faceplate drawing is in `faceplate/`.
- **Output BNCs removed.** The four output (loop-through) BNCs **J13, J15, J16 and J17 are not on the board**. The four **input** BNCs **J1-J4** (PR/R, Y/G, PB/B, EXT. SYNC) are still there. See `OUTPUT-BNCS.md`.
- **Audio not fitted.** The audio parts **U21, J27 and J28 are not on the board**.

## Important: the schematic and netlist are out of date

The schematic sheets (`*.sch`) and the netlist (`bkm-68x-simple.net`) in this repository come from the earlier main project. **They were not updated for the usbmove board.** They still show:

- PI_5V on J32 pins 2 and 4 (netlist net `PI_5V` lists J32 pins 2 and 4),
- the output BNCs J13, J15, J16 and J17,
- the audio parts U21, J27 and J28,

and they do **not** contain J34.

**The board file is the current design.** Do not import or update the board from this netlist, because that would bring back the removed connections. Updating the schematic to match the board is still to be done.

## Status: NOT ready to manufacture

- This is the **current locked usbmove version**, sha256 `91ddb082bd26ffca425f3336412505af856e953244df213036b853a6796f3a76`. It is **not** the older commit **a2fe503d**, which is retired.
- Card Oversight passed this lock for **assembly labels** only. That is not manufacturing approval.
- **Open decisions (waiting for Mariel):**
  - Pi mount orientation: face-up with a ribbon, or face-down. J32 as drawn is only correct for a straight 1:1 ribbon to a face-up Pi.
  - Ribbon keying for J32, so the ribbon cannot be plugged in backwards or offset. A standard keyed shroud does not fit next to the Pi mounting holes.
  - Pi power lead: accept the calculated limit with the 20 AWG lead, or use an 18 AWG lead.
  - U20 substitute: LCSC C172724 (a proposal).
  - TBD part picks: U23, R93, C18/C26, J32 (also J1-J4, SW1/SW2).
  - Out-of-stock parts: U1, U17, U9, H1/H2.
- **Inherited issues still listed for review:** 77 DRC errors (pad too close: U15 67, U1 8, J25 2) and 83 shorts, all carried over from the base design.
- The gerbers in `bkm-68x-simple-gerbers-91ddb082.zip` match the lock, but they are included for review only, **not for ordering**.

## Files

| Path | What it is |
|---|---|
| `bkm-68x-simple.kicad_pcb` | Current board, lock 91ddb082 |
| `bkm-68x-simple.pro`, `*.sch` | KiCad 5.1 project and schematic sheets (schematic out of date, see above) |
| `bkm-68x-simple.net` | Old netlist (out of date, do not import) |
| `*.lib`, `*.dcm`, `sym-lib-table`, `fp-lib-table`, `*.pretty`, ... | Project symbol and footprint libraries |
| `bom/` | Parts lists: `BOM.csv`, `jlc-BOM.csv`, `jlc-CPL.csv`, notes and TBD proposals |
| `assembly/bkm-68x-simple-assembly-F.pdf` | Assembly drawing |
| `faceplate/` | Rear faceplate drawing (first draft) |
| `bkm-68x-simple-gerbers-91ddb082.zip` | Gerbers for lock 91ddb082, for review only |
| `WHAT-CHANGED.md` | Change history of the usbmove work |
| `OUTPUT-BNCS.md` | Note on the removed output BNCs |
| `LICENCE.txt` | CERN Open Hardware Licence v2 - Weakly Reciprocal |

## Tools

Use **KiCad 5.1.12**. The gerbers were plotted with KiCad 5.1.12.

## Credit and license

The original BKM-68X alternative input board is by **Martin Hejnfelt (2021)**, https://www.immerhax.com, source https://github.com/skumlos/bkm-68x-simple. Hejnfelt released it under the **CERN Open Hardware Licence version 2, Weakly Reciprocal (CERN-OHL-W)**; the license text is included as `LICENCE.txt`. This derivative keeps that license.

## Next steps

1. Loss verification on each connection and its use.
2. Human review of all connections for issues.
3. Post to electronics forums (e.g. EEVblog) for community verification.
4. First manufacturing run.
