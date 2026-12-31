# LESSON 2
#   make start     create the files you edit, in my/
#   make timing    test my/video_timing.sv
#   make picture   draw a real 1080p picture from my/pattern.sv
#   make answers   run the finished versions
#   make full      check the full 1080p timing
#   make clean     delete generated files (never my/)
#
# Build messages are hidden, except mistakes and three warnings worth seeing:
# IMPLICIT (a signal you never created), LATCH (memory you didn't mean to make)
# and WIDTHTRUNC (a value with more bits than the signal can hold).

SHELL = /bin/bash
.PHONY: start timing picture answers full clean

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
	@for f in video_timing.sv pattern.sv; do if [ -e my/$$f ]; then echo "Already there: $(CURDIR)/my/$$f"; else cp start/$$f my/$$f; echo "Created: $(CURDIR)/my/$$f"; fi; done

my/%.sv:
	@echo "Run 'make start' first. It creates my/$*.sv for you to edit."; exit 1

timing: my/video_timing.sv
	$(call run,test_video_timing,my/video_timing.sv tests/test_video_timing.sv)

picture: my/pattern.sv
	$(call run,draw_picture,my/pattern.sv full/video_timing.sv tests/draw_picture.sv)

answers:
	$(call run,test_video_timing,answers/video_timing.sv tests/test_video_timing.sv)
	$(call run,draw_picture,answers/pattern.sv full/video_timing.sv tests/draw_picture.sv)

full:
	$(call run,test_full,full/video_timing.sv tests/test_full.sv)

clean:
	rm -rf build *.vcd *.bmp
