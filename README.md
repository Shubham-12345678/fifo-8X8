# 8x8 Synchronous FIFO with Producer & Consumer FSMs (Verilog)

RTL design and functional verification of an 8-byte (8x8) synchronous FIFO buffer integrated with a data producer (`mod_a_fifo_`) and an FSM-controlled consumer (`mod_b_fifo_`), simulated in **Xilinx Vivado**.

## Architecture & Modules
* **`top_fifo.v`**: Top-level structural wrapper connecting the producer, FIFO memory, and consumer modules.
* **`mod_a_fifo_.v`**: Producer interface that registers incoming 8-bit data (`data_top`) and asserts write enable (`wr_enb`).
* **`fifo_8_8.v`**: 8-location × 8-bit synchronous FIFO memory with separate read/write pointers (`rd_ptr`, `wr_ptr`) and `full` / `empty` status flags.
* **`mod_b_fifo_.v`**: 3-state FSM (`idle` -> `s1` -> `data_state`) controlling read enable (`rd_enb`) and sampling FIFO output data.
* **`top_fifo_tb.v`**: Self-contained testbench verifying reset behavior, sequential writes (`00`, `05`, `0a`, `32`), and read-back latency.

## Simulation Waveform
![Simulation Waveform](<images/waveform.png/Screenshot 2026-12-03 190953.png>)

## Design Hierarchy
![Design Hierarchy](<images/hierarchy.png/Screenshot 2026-12-03 190432.png>)


