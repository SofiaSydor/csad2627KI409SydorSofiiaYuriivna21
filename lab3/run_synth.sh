#!/bin/sh
# Синтез для Lattice iCE40 HX8K: GHDL -> Yosys -> nextpnr
set -e
cd "$(dirname "$0")/synth"
S=../src
ghdl --synth --std=08 --out=verilog $S/spi_clk_gen.vhd $S/spi_master_tx.vhd $S/spi_master_rx.vhd $S/spi_top.vhd -e spi_top > spi_top_netlist.v
yosys -p "read_verilog spi_top_netlist.v; synth_ice40 -top spi_top -json spi_top.json; stat" | tee yosys.log
nextpnr-ice40 --hx8k --package ct256 --json spi_top.json --freq 32 --seed 3 --pcf-allow-unconstrained --asc spi_top.asc 2>&1 | tee nextpnr.log
