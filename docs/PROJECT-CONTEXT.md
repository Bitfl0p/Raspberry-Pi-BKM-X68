# Project context — Raspberry Pi BKM-68X (Sony BVM-A20 card)

This file is the standing project brief for humans and future Grok Build threads. It records owner rules, locked hardware decisions, budgets, sourcing, platform tradeoffs, and open items.

**Sources.** Standing owner rules, locked decisions, Dec 21, 2026 budgets, Pi 5 / MiSTer comparison, and several open items come from the Dec 23, 2026 Grok Build handoff brief. Current board, BOM, faceplate, and quote facts come from this repository as inspected on Dec 23, 2026 (`main` at `758d5f4`). Where the handoff and the repo disagree, both are recorded in [Handoff vs repo discrepancies](#handoff-vs-repo-discrepancies). Do not silently pick one.

**Status of the hardware.** The Pi 5 derivative is a prototype. It has not been built, powered, or slide-fitted in a BVM-A20. Unfinished derivative features (Pi 5 bring-up, USB, USB-C, HDMI, audio/Ethernet rear panel) are not done.

---

## 1. Owner and standing rules

- **Owner:** Mariel Vasconcelos (Oviedo/Orlando, FL; `America/New_York`).
- **Designer credit in this repo:** Bitfl0p, derived from Martin Hejnfelt’s BKM-68X (2021). License: CERN-OHL-W v2 (`LICENCE.txt`). Upstream: https://github.com/skumlos/bkm-68x-simple and https://www.immerhax.com.
- **Core goal (handoff):** A finished, working-on-the-first-build derivative of Martin Hejnfelt’s open-source **BKM-68X** input card for the **Sony BVM-A20F1U**, keeping the exact **230.4 × 233.5 mm** card outline, adding an onboard face-up **Raspberry Pi 5** mount and rear connectors, while still functioning as Hejnfelt’s analog RGB/YPbPr BKM-68X video card.
- **Never present the untouched 2021 Hejnfelt plots as the deliverable.**
- **Kit vs Pi version:**
  - The sellable no-Pi kit is Hejnfelt’s card without a Raspberry Pi. The handoff prices that kit under the $299 assembled card. That $299 figure is from the handoff; it is not restated in the current repo docs.
  - The Pi 5, USB jacks, USB-C inlet, HDMI converter, and audio/Ethernet rear-panel integration are the derivative build. Never misrepresent unfinished features as done.
- **GitHub workflow:**
  - Deliver board and substantive repo updates via a **branch + Pull Request** that explains each issue and solution.
  - Do not push directly to `main` unless Mariel explicitly directs a push to `main`.
  - Every GitHub push/PR **must include relevant images** and a **plain-English note of what changed and why**.
  - `WHAT-CHANGED.md` is **append-only**. Never truncate, rewrite, or alter earlier entries.
- **Board / manufacturing file lock.** Never overwrite these files unless Mariel Vasconcelos explicitly approves the edit:
  - `bkm-68x-simple.kicad_pcb`
  - `j32-relocated/bkm-68x-j32moved.kicad_pcb`
  - `bom/jlc-BOM.csv`
  - `bom/jlc-CPL.csv`
- **Copper-render standard (Dec 21, 2026, commit `758d5f4`):** PCB copper renders use the white-background style with crisp black silkscreen labels and bold Layer 1–4 headers: Red = F.Cu, Gold = In1.Cu GND, Green = In2.Cu Power/Signal, Blue = B.Cu. Reference images: `docs/images/review-layers/pcb-01-F_Cu.png` through `pcb-04-B_Cu.png`.
- **Communication:** Surface pending items, held local files, and open blockers up front. Session updates are one condensed report: (1) short recap, (2) presentable items and status, (3) open questions.

Cursor agents working in this repo should also follow `.cursor/rules/bkm-68x-project.mdc`.

---

## 2. Locked hardware and design decisions (chronological)

These decisions are locked unless Mariel changes them.

1. **Raspberry Pi 5 (no Compute Module).** Keep the standard Raspberry Pi 5, not CM5.
2. **J32 relocated to the west side (Dec 16, 2026).** `J32` (40-pin DPI header) sits on the west side beside the **face-up Raspberry Pi 5**. That is the final layout. Current board file: `j32-relocated/bkm-68x-j32moved.kicad_pcb`.
3. **4-layer PCB + onboard 5 V 5 A buck + zero DRC errors (Dec 18, 2026).**
   - Derivative board upgraded from 2 layers to 4 layers (`F.Cu`, `In1.Cu` GND, `In2.Cu` Power/Signal, `B.Cu`) for DPI signal integrity.
   - Onboard buck so a standard USB-C PD charger can power the Pi 5.
   - All 77 inherited DRC errors cleared. Current report: `j32-relocated/bkm-68x-j32moved-drc.rpt` (0 DRC errors, 0 unconnected pads, KiCad 5.1.12).
   - Repo wording for the buck: `U26` `SCT2450STER`, **5.1 V / 5 A**, 3.8–36 V input. README power path: rear USB-C `J25` → `U24` `STUSB4500` → `Q2` load switch with 22.3 V OVP → buck → `J34` → 18 AWG lead to the Pi 5. Factory-default `STUSB4500` NVM caps at 20 W and must be programmed through `J33` before 5 A Pi 5 use. The buck stays off on a 5 V-only charger.
4. **Analog audio path — no PCB redesign (Dec 17, 2026).**
   - Pi 5 cannot carry standard hardware I2S or PWM audio over the 40-pin DPI header.
   - Onboard USB audio DAC PCB redesign was dropped.
   - Chosen path: off-the-shelf USB-to-3.5 mm audio adapter on the Pi 5 plus a panel-mount 3.5 mm extension to the rear faceplate. PCB stays untouched.
   - Repo parts (Dec 20, 2026): `W8` Plugable USB-AUDIO on a Pi 5 USB-A port; `W7` Adafruit 3319 panel-mount 3.5 mm TRS extension.
5. **Rear faceplate and mechanical fit (Dec 20, 2026).**
   - Connector cutouts do not share one centerline. Mechanical verification is the project’s job, not something to leave to Mariel.
   - Handoff asked to verify **Premier Cable PCM-D-0012** HDMI plug flange and mounting screws against a **15.2 × 22.3 mm** cutout and **29 mm** screw pitch, plus H1/H2 screw-hole sizing, slot width, and thumbscrews. The repo later recorded a different HDMI cable and cutout; see [discrepancies](#handoff-vs-repo-discrepancies).
   - **Thumbscrews:** Mariel likes how original Sony BVM input/output board captive thumbscrews work. Handoff: final captive thumbscrew selection still needed. Repo v3 tray notes: Ø 4.40 mm holes at 241.00 mm pitch, matching Hejnfelt’s `bkm-68x-bracket-3.FCStd`; order settings say reuse original Sony BVM-A20 M4 captive thumbscrews or M4 × 10 mm knurled thumbscrews.
   - **Next-revision Ethernet jack (approved Dec 20, 2026, for the next rev after v3):** Add a low-profile female **RJ45** to the rear tray faceplate, cabled to the Pi 5 Ethernet port, so the Pi can talk to the BVM-A20 rear LAN port (**TCP 53484**, BKM-15R protocol) for EmulationStation per-game input switching, menus, and picture settings. Current v3 tray files do not include this jack.
   - **Cost-saving faceplate option (handoff):** matte-black **1.6 mm FR-4 PCB** faceplate from JLCPCB (~$2–$5 for 5 plates, $0 extra shipping with a PCB order) vs CNC aluminum (~$30–$40). FR-4 also helps Pi 5 Bluetooth 5.0 leave the BVM-A20 steel chassis. The repo’s current order package is the v3 bare 5052 aluminum tray, not an FR-4 plate.
   - **Optional USB-A cutout (handoff):** a panel-mount USB-A cutout fits in the ~46 mm gap below the audio jack if desired. Not present on the current v3 tray drawings.
6. **Visual render standard (Dec 21, 2026, `758d5f4`).** Four copper-layer review plots use the white-background style described above.

Other repo facts that belong with the locked layout (from README / current board docs, not new decisions):

- Outline 230.4 × 233.5 mm. Monitor: Sony BVM-A series (BVM-A20F1U), rear option slot, backplane `CN985`/`CN986`.
- Pi 5 video: DPI Mode 5 (RGB666, GPIO 0–21) through ribbon `W6` (Assmann `H3CCH-4006M`) to shrouded `J32`, then `U20` `ADV7123`.
- Input BNCs `J1`–`J4` kept. Output loop-through BNCs `J13`, `J15`–`J17` removed (`OUTPUT-BNCS.md`).
- HDMI is off-board: panel-mount cable from Pi 5 micro-HDMI to the rear faceplate. No HDMI copper on the card.
- FPGA `U15` MAX 10 `10M08SCE144C8G`, flashed through `J14` with Hejnfelt firmware (`docs/fpga-flashing.md`, `firmware/`).
- Stack height in README: Pi 5 stack 24.10 mm; BVM-A20 slot measured 25.74 mm. Physical slide-in is still untested.
- Archived 2-layer reference: `bkm-68x-simple.kicad_pcb` (lock `91ddb082`). Do not order `bkm-68x-simple-gerbers-91ddb082.zip`.
- KiCad version for this project: **5.1.12**.

---

## 3. Budgets, sourcing, and platform tradeoffs

Figures below are copied from the handoff (live Dec 21, 2026) or from repo docs. They are not new quotes.

### JLCPCB and assembly (handoff, Dec 21, 2026)

- **5-card assembly budget (no Pis):** **~$1,835–$1,875** total (~$367–$375/card; −$210 without external BNCs).
- **Why not hand-solder the 3 spare bare PCBs:** 234 SMT parts on a 4-layer heat-sinking board, including `U15` (144-pin 0.5 mm EQFP FPGA with belly pad), `U24` (4×4 mm QFN-24), `U1` (4×4 mm LFCSP-16), `U20` (48-pin LQFP), `J25` (USB-C). Needs stencil + hot-air/reflow + microscope and saves only **$128.38 net** across 5 boards (~$25–$40/board after stencil/shipping).
- **2-board bring-up cost trims:** defer BNCs (−$42), CNC faceplate (−$30–$40), and rear-panel cables/audio (−$35–$40), or use an FR-4 faceplate (~$2–$5).

### JLCPCB quote recorded in this repo (Dec 19, 2026)

- README and `WHAT-CHANGED.md`: 5 bare 4-layer PCBs + 2 Economic PCBA = **$518.87** before shipping and coupons ($498.87 with the $20 PCBA coupon). JLCPCB minimums: 5 bare PCBs, 2 assembled boards. Image: `docs/images/21-jlcpcb-updated-quote-2026-12-19.png`.
- `bom/jlc-BOM.csv`: 72 LCSC rows; `J25` = `C5184243`; `U20` = `C172724`.
- `U1` (`ADG1611BCPZ`) and `U17` (`ISL4089IBZ`) via JLCPCB Global Sourcing; `U3` (`ISL59885ISZ`) is obsolete and hand-soldered from a broker.
- Check JLCPCB placement preview for rotations, especially `U24` and `U25`, pin 1 north-west.

The Dec 19 repo quote (5 bare + 2 assembled) and the Dec 21 handoff 5-card assembly budget are different scopes. Both are kept; see discrepancies.

### Raspberry Pi 5 US retail (handoff, live Dec 21, 2026, after 2026 LPDDR4 DRAM price hikes)

| RAM | Price | Stock notes from the handoff |
|---|---|---|
| 1 GB | **$45.00** | In stock at CanaKit and PiShop.us |
| 2 GB | **$77.50** | In stock at CanaKit; listed at PiShop.us and Newark; out of stock at Adafruit/SparkFun/Micro Center; used eBay kits $80–$120+ |
| 4 GB | **$110.00** | In stock at SparkFun and CanaKit; Adafruit $130 OOS |
| 8 GB | **$175.00** list | Micro Center $174.99 in-store; SparkFun $180; Adafruit $200 in stock |
| 16 GB | **$385.00** | — |

These Pi 5 prices are not in the current repo docs.

### Raspberry Pi 6 (handoff)

CEO Eben Upton confirmed (May 2026 Reddit AMA) **no release before early 2028**, similar form factor, no NPU or built-in M.2.

### BVM-A20 emulation ceiling: Pi 5 vs MiSTer FPGA (handoff)

- **Pi 5 (4 GB $110 / 2 GB $77.50):** Drop-in fit for the existing BKM-68X PCB; built-in Wi-Fi + Bluetooth 5.0; 240p/480i/480p RGB from 8-bit/16-bit/arcade through PS1/N64/PSP/most Saturn, plus full-speed Dreamcast and NAOMI at native 480p (mixed GC/Wii/PS2).
- **MiSTer Pi ($150–$190 batch preorder at Retro Remake) / original DE10-Nano ($225–$236 bare, $315–$475 full):** Cycle-accurate FPGA through PS1/Saturn/N64 and native analog RGB. No full-speed Dreamcast/PSP/GC/PS2. **Does not fit the current BKM-68X PCB** (wrong footprint and stack height; would need a full PCB redesign).

Pi 5 software in the README is **planned**, not shipped: Raspberry Pi OS 64-bit Lite with ES-DE and RetroArch CRT SwitchRes, `dtoverlay=vc4-kms-dpi-generic`, `dtparam=vsync-invert` with `U23` XOR `74LVC1G86GW` (`C19829656`). Menus at 480p, games at 240p.

---

## 4. Open items and pending decisions

From the handoff, updated with later repo facts where they exist:

1. **Mechanical / faceplate verification and next rev**
   - Handoff: final confirmation of Premier Cable **PCM-D-0012** flange and screw pitch vs the faceplate cutout. Repo (Dec 20, 2026, after the v3 tray was added): HDMI cable switched to **PCM-0835**; PCM-D-0012 recorded as not fitting the 24.80 mm tray. Physical sample check of PCM-0835 against the v3 cutout is still a bring-up task if Mariel wants it.
   - Handoff: final captive thumbscrew selection matching original Sony BVM input-board feel. Repo v3 notes already specify Sony M4 captive / M4 knurled thumbscrews and Ø 4.40 mm holes; physical confirmation on a real BVM-A20 is still open.
   - Next-rev aluminum/FR-4 rear tray adding the low-profile female RJ45 for BVM-A20 LAN control (TCP 53484). Not on the current v3 order files.
2. **Visuals and community showcase (`CCFA-16`, handoff):** Organize the BKM-68X visuals folder and finalize Discord/community showcase posts. Latest 4-layer copper renders and the angled Pi 5 / board renders are already in `docs/images/` and `visuals/`.
3. **First prototype order and bring-up:** Decide 2-board minimum bring-up (FR-4 faceplate / deferred BNCs) vs full 5-board JLCPCB order.
4. **README open items still listed in this repo:** physical slide-in test fit in a Sony BVM-A20; first prototype build, FPGA flashing, and power-up; independent design review.
5. **Bring-up essentials from README (not done until hardware exists):** flash `U15` through `J14`; program `U24` NVM through `J33` for a ≥30 W PD contract; ribbon `W6` Pin 1 alignment; Pi vs BNC input exclusivity on `U20`.

---

## 5. What this repo currently contains

Inspected on `main` at `758d5f4` (Dec 21, 2026 copper-render update). Default branch: `main`.

| Path | What it is |
|---|---|
| `README.md` | Prototype status, board overview, specs, manufacturing files, bring-up essentials |
| `WHAT-CHANGED.md` | Append-only change history |
| `j32-relocated/` | **Current board:** `bkm-68x-j32moved.kicad_pcb`, DRC report, 4-layer Gerber zip |
| `bkm-68x-simple.kicad_pcb` | Archived 2-layer reference (lock `91ddb082`) |
| `*.sch`, `bkm-68x-simple.pro`, `bkm-68x-simple.net` | KiCad 5.1 schematics and netlist; `usbmove-power.sch` is the USB-C PD and buck path |
| `bom/` | `jlc-BOM.csv`, `jlc-CPL.csv`, full `BOM.csv` (Kit column includes `no-Pi kit` and `Pi addition`), notes |
| `faceplate/` | 2D rear-faceplate drawings plus v3 JLCCNC 5052 aluminum tray package and preview |
| `firmware/` | Hejnfelt FPGA firmware, Quartus project, Verilog source |
| `docs/fpga-flashing.md` | `J14` pinout and flashing steps |
| `docs/images/` | Renders, quote screenshot, DRC screenshot, review-layer copper plots |
| `visuals/` | Render and schematic picture index |
| `LICENCE.txt` | CERN-OHL-W v2 |

Current faceplate order package: `faceplate/jlccnc-aluminum-tray/` — bare 5052-H32 aluminum four-sided tray, 24.80 × 255.00 × 16.00 mm, HDMI cutout sized for PCM-0835, 3.5 mm AUDIO hole, no RJ45.

This onboarding change adds `docs/PROJECT-CONTEXT.md` and `.cursor/rules/bkm-68x-project.mdc`. It does not change PCB, schematic, Gerber, BOM, CPL, or faceplate CAD files.

---

## 6. Handoff vs repo discrepancies

Recorded so later work does not silently pick one source.

1. **HDMI cable and cutout.** Handoff (open item): verify Premier Cable **PCM-D-0012** against a **15.2 × 22.3 mm** cutout and **29 mm** screw pitch. Repo after Dec 20, 2026 (`faceplate/README.md`, `faceplate/jlccnc-aluminum-tray/README.md`, `bom/BOM.csv` `W1`, `WHAT-CHANGED.md`): cable is **Premier Cable PCM-0835**; cutout **8.00 × 19.30 mm**; M3 holes **Ø 3.50 mm at 27.00 mm pitch**. Repo states PCM-D-0012 has a 25.8 × 31 mm D-series flange wider than the 24.80 mm tray, and that the earlier 15.20 × 22.30 mm / 29.00 mm geometry was for Farsince FSP1003.
2. **JLCPCB totals.** Handoff: 5-card assembly **~$1,835–$1,875**. Repo: Dec 19 live quote **$518.87** for 5 bare PCBs + 2 Economic PCBA, before shipping and coupons. Different order scopes; neither figure was re-quoted for this onboarding PR.
3. **Buck output name.** Handoff: “5V 5A” / “9V/12V-to-5V 5A buck”. Repo: **5.1 V / 5 A** (`SCT2450STER`).
4. **Thumbscrews.** Handoff: final captive thumbscrew selection still needed. Repo v3 order settings: reuse Sony BVM-A20 M4 captive thumbscrews (or M4 × 10 mm knurled), Ø 4.40 mm holes at 241.00 mm pitch.
5. **Faceplate material in the repo vs handoff cost option.** Handoff lists FR-4 as a cost-saving option. Repo’s ready-to-order package is the v3 aluminum tray. The older 2D `faceplate/rear-faceplate.*` drawings assume a 1.6 mm PCB-style panel.
6. **Handoff-only research.** Pi 5 US prices, Pi 6 timing, MiSTer comparison, $299 assembled-card kit ceiling, 5-card $1,835–$1,875 budget, $128.38 hand-solder savings, and `CCFA-16` are in the handoff and were not found in the current repo docs.
7. **Stale HDMI cable name inside the repo.** `visuals/README.md` still names Farsince FSP1003 as BOM `W1`. Current `bom/BOM.csv` and faceplate docs name PCM-0835.
8. **USB jacks on the derivative.** Handoff lists USB jacks among unfinished derivative features. Current faceplate drawings have USB-C and optional USB-A is only a handoff note; there is no USB-A cutout on the v3 tray.

---

## 7. How to use this file

- Treat section 1 as standing rules.
- Treat section 2 as locked unless Mariel changes a decision.
- Treat section 3 prices as dated snapshots (repo Dec 19, 2026 quote; handoff Dec 21, 2026 research). Re-check live prices before ordering.
- Treat section 4 as the open list. Do not mark Pi 5, USB, USB-C, HDMI, audio, or Ethernet rear-panel work as done until it is built and verified.
- For copper review images, use the white-background Layer 1–4 plots in `docs/images/review-layers/`. Do not substitute untouched 2021 Hejnfelt plots as the deliverable.
