# 45 nm D Flip-Flop with Asynchronous Reset

A rising-edge D flip-flop in FreePDK45: 30 transistors, designed, laid out, and simulated after layout.

![Flip-flop layout](docs/layout.png)

![Flip-flop schematic](docs/schematic.png)

I made this for ESE 555 (VLSI) at Stony Brook University. A resized version is used in my [4 GHz adder](https://github.com/moqualqudah-gif/pipelined-adder).

## How it works

- **Two latches:** transmission gates feed a master latch and a slave latch on opposite clock phases. The circuit is based on the resettable flip-flop in Weste and Harris, *CMOS VLSI Design*.
- **Reset:** it drives a NAND gate in each latch, so Q clears without waiting for a clock edge.
- **Layout:** the blocks follow the signal path so local wires stay short. The clocks and reset cross the cell on metal 3. The cell is about 7.29 × 1.40 µm.

## Results

| Measurement | Result |
| --- | --- |
| Clock to Q, rising | 94.4 ps |
| Clock to Q, falling | 112.5 ps |
| DRC | 0 violations |
| LVS | Matches the schematic |

Clock to Q was simulated after layout in HSPICE at 1.1 V and 2 GHz, with a 5 fF load.

I also put two flip-flops in a test path with inverters and an XOR between them. In schematic, it worked up to 6.25 GHz and failed at 6.45 GHz, because the data reached the second flip-flop too late.

## Not tested

The two flip-flop path after layout. That limit would be lower once the wires are included.

## Files

- `docs/`: layout and schematic
- `sim/dff_timing.sp`: HSPICE test for clock to Q. It needs FreePDK45 and the extracted netlist, which are not included.

**Tools:** Cadence Virtuoso, Spectre, Calibre, HSPICE
