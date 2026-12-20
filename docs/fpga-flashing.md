# Flashing the FPGA (`U15`) through `J14`

The MAX 10 FPGA **`U15` (`10M08SCE144C8G`)** comes blank from assembly. Until it is programmed with
Martin Hejnfelt's firmware, the BVM-A does not recognise the card. Firmware: [`../firmware/BKM-68X-SIMPLE.pof`](../firmware/BKM-68X-SIMPLE.pof)
(source and checksums in [`../firmware/README.md`](../firmware/README.md)).

## 1. `J14` pinout (checked on `fpga.sch` and `j32-relocated/bkm-68x-j32moved.kicad_pcb`)

`J14` is an unshrouded 2x5, 2.54 mm header (XFCN `PZ254V-12-10P`) with the standard Intel/Altera USB-Blaster 10-pin layout.

| Pin | Net | Goes to | Pin | Net |
|---|---|---|---|---|
| 1 | `/FPGA/TCK` | `U15.18` (1K pull-down `R76`) | 2 | `GND` |
| 3 | `/FPGA/TDO` | `U15.20` | 4 | `+3V3` (target reference voltage for the Blaster) |
| 5 | `/FPGA/TMS` | `U15.16` (10K pull-up `R75`) | 6 | not connected |
| 7 | not connected | | 8 | not connected |
| 9 | `/FPGA/TDI` | `U15.19` (10K pull-up `R74`) | 10 | `GND` |

**Orientation:** `J14` sits on the top side, rotated 45 degrees, just above-left of `U15`. **Pin 1 (square pad, TCK) is the
bottom end of the header**, nearest `C51`/`R88`. Odd pins 1-3-5-7-9 run up the lower-right row toward the "JTAG" label;
even pins 2-4-6-8-10 run up the upper-left row.

![J14 pin numbers](images/22-j14-jtag-pinout.png)

Plug the Blaster in so its **pin 1 (red stripe on the ribbon)** goes to `J14` pin 1. Do not use `J12`: it is a 1x5 header
that only goes to the backplane connector `CN986` (A47-A49/B47-B48) and is not wired to `U15`.

## 2. Hardware

- Terasic USB Blaster `P0302`, or any Intel/Altera USB-Blaster (or compatible) with a 10-pin 2.54 mm plug.
- **Quartus Prime Programmer**, free. It comes with Quartus Prime Lite, or install the standalone "Quartus Prime Programmer and Tools". Martin's build used 18.1 Lite; any recent Lite version can program a MAX 10.

## 3. Powering the board while flashing

`U15` runs from **`+3V3`**, made by **`U11` (`BA33BC0FP`)** from **`STBY_5V`**. `STBY_5V` comes from the backplane
`CN986` pins A33/A34/B33/B34, or from the **`J18`** header (pin 1 `STBY_5V`, pin 2 `GND`). Martin's revision history calls
`J18` the "STBY_5V pinheader for easier outside-monitor-programming of FPGA".

The USB-C / Pi power (`PI_5V`, `VBUS_PD`) does **not** feed `+3V3`, so plugging in USB-C does not power the FPGA.
The USB-Blaster does not power the board either; its pin 4 only senses `+3V3`.

Pick one:
- **Bench (preferred):** with the card out of the monitor, feed a current-limited bench supply of **5 V** into `J18`
  (pin 1 = 5 V, pin 2 = GND). Check that `+3V3` is present at `J14` pin 4.
- **In the monitor:** seat the card in a BVM-A option slot with the monitor on, so the backplane supplies `STBY_5V`.

Never feed more than 5 V into `J18`, and never connect the Blaster to a powered board with the cable reversed.

## 4. Program the `.pof` (stays after power-off)

1. With everything unpowered, connect the USB-Blaster to `J14` (pin 1 to pin 1) and to the PC.
2. Power the board as in section 3.
3. Open Quartus Prime Programmer. Click **Hardware Setup** and choose **USB-Blaster**. Mode: **JTAG**.
4. Click **Auto Detect**. It should find **`10M08SCE144`**. If nothing is found, check power, the pin-1 orientation and the cable.
5. Select the device, click **Add File** (or **Change File**) and pick `firmware/BKM-68X-SIMPLE.pof`.
   (Martin's `BKM-68X-SIMPLE.cdf` can be opened instead, but re-pick the `.pof` because it stores his own folder path.)
6. Tick **Program/Configure** and **Verify**. Leave the MAX 10 flash options at their defaults, which program the
   configuration flash (CFM). The user flash (UFM) is unused by this design (fit report: UFM blocks 0/1).
7. Click **Start** and wait for **100% (Successful)** with verify passed.
8. Power off, unplug the Blaster, then power on again.

Use the `.pof`, not the `.sof`. A `.sof` loads only the SRAM and is lost when power goes off.

## 5. Check it worked

- With no video signal, **`D13` (DEBUG1, `led1`)** should blink its heartbeat. The firmware sets `led1 = heartbeat` when no
  signal is present (`firmware/source/top.v`).
- In the BVM-A, the card should show up as a BKM-68X type input in its slot.
- Optional: in the Programmer, use **Verify** again after the power cycle.
