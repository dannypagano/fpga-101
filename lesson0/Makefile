# make demo       run the worked example
# make exercise   test your warm-up circuit
# make solution   run the reference answer
# make clean      delete generated files
VFLAGS = --binary --timing --trace --timescale 1ns/1ps -Wno-fatal

.PHONY: demo exercise solution clean

demo:
	@mkdir -p build
	verilator --quiet-exit $(VFLAGS) --top-module tb_demo --Mdir build/demo rtl/demo.sv tb/tb_demo.sv
	./build/demo/Vtb_demo

exercise:
	@mkdir -p build
	verilator --quiet-exit $(VFLAGS) --top-module tb_warmup --Mdir build/exercise exercise/warmup.sv tb/tb_warmup.sv
	./build/exercise/Vtb_warmup

solution:
	@mkdir -p build
	verilator --quiet-exit $(VFLAGS) --top-module tb_warmup --Mdir build/solution solution/warmup.sv tb/tb_warmup.sv
	./build/solution/Vtb_warmup

clean:
	rm -rf build *.vcd
