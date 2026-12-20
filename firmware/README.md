# FPGA firmware for U15 (Intel MAX 10 `10M08SCE144C8G`)

Martin Hejnfelt's original firmware for the BKM-68X alternative card. `U15` is unchanged
from his design in this Raspberry Pi derivative, so his firmware is the one to flash.
Downloaded 2026-12-19. Nothing was modified.

## Where it came from

| Item | Source |
|---|---|
| Board (hardware) | https://github.com/skumlos/bkm-68x-simple, `main` @ `dbc207002330eeac9fb85f35e8f53513ae858566` (2021-08-30). Its README says: "The FPGA is expected to be programmed with the HDL from https://github.com/skumlos/bkm-68x-fpga". The board repo itself has no `.pof`/`.sof`. |
| Quartus project + built files | https://github.com/skumlos/bkm-68x-quartus, `main` @ `9943ecc4c8e67a2fe02a998678ec54b88a11953a` (2022-06-16, "Update README"; built with Quartus Prime 18.1 Lite, fit "Successful - Tue Jun 14 18:47:22 2022") |
| Verilog source (HDL v1.3) | https://github.com/skumlos/bkm-68x-fpga, `main` @ `2ff58b0f1d7a6e380e61bd1ef56845030a9d46e3` (2022-06-14, "Bump to version 1.3"). This is the exact commit pinned as the `hdl` submodule of `bkm-68x-quartus`. |

Direct file URLs:
- `.pof`: https://github.com/skumlos/bkm-68x-quartus/blob/9943ecc4c8e67a2fe02a998678ec54b88a11953a/output_files/BKM-68X-SIMPLE.pof
- `.sof`: https://github.com/skumlos/bkm-68x-quartus/blob/9943ecc4c8e67a2fe02a998678ec54b88a11953a/output_files/BKM-68X-SIMPLE.sof
- `.cdf`: https://github.com/skumlos/bkm-68x-quartus/blob/9943ecc4c8e67a2fe02a998678ec54b88a11953a/output_files/BKM-68X-SIMPLE.cdf

## Files

| File | What it is |
|---|---|
| `BKM-68X-SIMPLE.pof` | Programming file for the MAX 10 internal flash. **Use this one.** It stays after power-off. |
| `BKM-68X-SIMPLE.sof` | SRAM image for JTAG. Lost at power-off. Only for quick tests. |
| `BKM-68X-SIMPLE.cdf` | Martin's Programmer chain file (JTAG, `10M08SCE144`, `.pof`). It stores his own path `/home/martin/BKM-68X/10M08SCE/output_files/`, so re-pick the `.pof` if the Programmer cannot find it. |
| `source/` | Verilog v1.3 (`top.v`, `monitor_interface2.v`, `video_format_detector.v`, `polarity_detector.v`, ...) + `BKM-68X.sdc` + GPL-2.0 `LICENSE.txt` |
| `quartus-project/` | `.qpf`, `.qsf` (pin assignments), project README, `.pin` report |
| `LICENCE-CERN-OHL-W-hardware.txt` | Hardware licence of `bkm-68x-simple` |

Flashing steps: [`../docs/fpga-flashing.md`](../docs/fpga-flashing.md).

## SHA256

```
8e74fd0f573e1471cd620be1627e5fe5325677f68d823d3c5e12fc9824d5d33b  BKM-68X-SIMPLE.pof
0adbeb2c2d794abde054e0df8e6a8db55d7fae0c2169a681c8c4846875a64104  BKM-68X-SIMPLE.sof
c150c9ac48a58c5cbdb28b71e7d27589bfbf5c6b045b698884b20cad9aabaae4  BKM-68X-SIMPLE.cdf
```

## Licence and credit

- Verilog: GNU General Public License v2 (`source/LICENSE.txt`), (2021) Martin Hejnfelt, martin@hejnfelt.com.
- Hardware: CERN Open Hardware Licence v2, Weakly Reciprocal (CERN-OHL-W).
- Keep Martin's credit when redistributing.
