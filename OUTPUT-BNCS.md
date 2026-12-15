# Output BNCs J13, J15, J16 and J17 — what the BVM loses

Written before those four connectors were taken off the usbmove copy of _lock_a2fe503d. This is not a change to the main board.

Each of these is a passive loop-through, not a driven output. The centre pin goes only to pin 3 of the neighbouring termination switch, on a short 0.5 mm F.Cu run (15 segments in total, no vias, no buffers). U15, U2 and U1 are not on these nets.

| Ref | Silk / value | Signal net | Switch pin | What it looped |
|---|---|---|---|---|
| J13 | PR/R OUT | Net-(J13-Pad1) | SW3.3 | PR / R (red) from J1 |
| J15 | Y/G OUT | Net-(J15-Pad1) | SW4.3 | Y / G (green) from J2 |
| J16 | PB/B OUT | Net-(J16-Pad1) | SW5.3 | PB / B (blue) from J3 |
| J17 | EXT. SYNC OUT | Net-(J17-Pad1) | SW6.3 | External sync from J4 |

Without them, a BVM (or anything else) can no longer pick up a looped copy of those four analogue inputs from this card. The inputs themselves stay: J1–J4, SW3–SW6 (75 Ω terminate / passthrough) and R1–R4 (75 Ω) are kept, so the card still terminates and still feeds the monitor path. After the connectors come off, each switch pin 3 is left open, so "passthrough" no longer has a destination. The switches should be left in the 75 Ω (up) position.

Nothing else is exclusive to these outputs. The NM clamp diodes D1–D8 sit on the input nets and stay.
