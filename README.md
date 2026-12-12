# DNA accelerator — ECEN 626 final project

Standalone SKY130 RTL-to-GDSII implementation; Caravel integration is proposed only. Primary run: FINAL_UTIL35; comparison: FINAL_UTIL50. Original RTL checkout: `f662cb533f8e8821eee41904f9549e33a960d779` from https://github.com/Dragon1864/tt_um_DNA_Accel. Preserve upstream attribution and licensing. Final submission commit: obtain with `git rev-parse HEAD` after committing this package; the original RTL hash is not the submission hash.

## Reproduction
Use LibreLane 3.0.4, Yosys 0.62, OpenROAD dcf36133a369abc8f3c5e5738cd4d82e4903c0e0, sky130A / sky130_fd_sc_hd, PDK revision 8afc8346a57fe1ab7934ba5a6056ea8b43078e71. In the configured NanoHUB/Nix environment run `bash scripts/run.sh`. Both configurations use 20 ns and AREA 0. Original resolved configs contain environment-specific paths for provenance; use the source configs to reproduce. Reproduction script has not been executed here.

## Verification
Original testbench and Makefile are in test/. Install its requirements and use `(cd test && make)` with Icarus Verilog and cocotb. Functional simulation results were not supplied. The inherited gate-level test configuration targets IHP, not SKY130; do not use it for this implementation without adaptation. Both runs report zero Magic DRC, LVS, routing DRC, setup/hold and routing antenna violations; slew/fanout violations remain, 15 noncritical disconnected pins are reported, KLayout DRC/XOR disabled. Not tapeout-ready. See docs and reports. Final artifacts and metrics are in results/. No PDK is included.

## Proposed Caravel mapping
External GPIO SPI SCK to clk, CS_N to ui_in[0], MOSI to ui_in[1], MISO from uo_out[0]. Reset from inverted wb_rst_i with suitable reset handling. No Wishbone slave implemented; tie acknowledgement low and read data zero if unused. Optional logic analyzer monitoring; wrapper not implemented or verified.
