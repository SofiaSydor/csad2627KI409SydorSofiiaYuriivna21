#!/bin/sh
# Симуляція SPI Master в GHDL + рендер осцилограм
set -e
cd "$(dirname "$0")/sim"
ghdl -a --std=08 ../src/spi_clk_gen.vhd ../src/spi_master_tx.vhd ../src/spi_master_rx.vhd ../src/spi_top.vhd ../tb/tb_spi.vhd
ghdl -e --std=08 tb_spi
ghdl -r --std=08 tb_spi --vcd=tb_spi.vcd
mkdir -p ../img
python3 plot_waves.py tb_spi.vcd ../img
