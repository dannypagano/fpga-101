# make blinky     run the worked example
# make exercise   run your pixel counter
# make solution   run the reference answer
# make clean      delete generated files
VFLAGS = --binary --timing --trace --timescale 1ns/1ps -Wno-fatal

.PHONY: blinky exercise solution clean

blinky:
	@mkdir -p build
	verilator --quiet-exit $(VFLAGS) --top-module tb_blinky --Mdir build/blinky rtl/blinky.sv tb/tb_blinky.sv
	./build/blinky/Vtb_blinky

exercise:
	@mkdir -p build
	verilator --quiet-exit $(VFLAGS) --top-module tb_pixel_counter --Mdir build/exercise exercise/pixel_counter.sv tb/tb_pixel_counter.sv
	./build/exercise/Vtb_pixel_counter

solution:
	@mkdir -p build
	verilator --quiet-exit $(VFLAGS) --top-module tb_pixel_counter --Mdir build/solution solution/pixel_counter.sv tb/tb_pixel_counter.sv
	./build/solution/Vtb_pixel_counter

clean:
	rm -rf build *.vcd
