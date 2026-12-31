# LESSON 1
#   make start     create the files you edit, in my/
#   make blinky    test my/blinky.sv
#   make pixel     test my/pixel_counter.sv
#   make answers   run the finished versions
#   make full      run the full versions, with settings
#   make clean     delete generated files (never my/)
#
# Build messages are hidden, except mistakes and three warnings worth seeing:
# IMPLICIT (a signal you never created), LATCH (memory you didn't mean to make)
# and WIDTHTRUNC (a value with more bits than the signal can hold).

SHELL = /bin/bash
.PHONY: start blinky pixel answers full clean

# run,NAME,FILES: build a test, run it, and hide the simulator's closing line
define run
@mkdir -p build
@verilator --binary --timing --trace --timescale 1ns/1ns -Wno-fatal --top-module $(1) --Mdir build/$(@)_$(1) $(2) > build/$(@)_$(1).log 2>&1 || (grep -A 6 '%Error' build/$(@)_$(1).log | head -30; exit 1)
@grep -A 2 -E '%Warning-(IMPLICIT|LATCH|WIDTHTRUNC)' build/$(@)_$(1).log || true
@./build/$(@)_$(1)/V$(1) | grep -v 'Verilog $$finish'
endef

# Copy the starter files into my/, but never replace your work.
start:
	@mkdir -p my
	@for f in blinky.sv pixel_counter.sv; do if [ -e my/$$f ]; then echo "Already there: $(CURDIR)/my/$$f"; else cp start/$$f my/$$f; echo "Created: $(CURDIR)/my/$$f"; fi; done

my/%.sv:
	@echo "Run 'make start' first. It creates my/$*.sv for you to edit."; exit 1

blinky: my/blinky.sv
	$(call run,test_blinky,my/blinky.sv tests/test_blinky.sv)

pixel: my/pixel_counter.sv
	$(call run,test_pixel_counter,my/pixel_counter.sv tests/test_pixel_counter.sv)

answers:
	$(call run,test_blinky,start/blinky.sv tests/test_blinky.sv)
	$(call run,test_pixel_counter,answers/pixel_counter.sv tests/test_pixel_counter.sv)

full:
	$(call run,test_full,full/blinky.sv full/pixel_counter.sv tests/test_full.sv)

clean:
	rm -rf build *.vcd *.bmp
