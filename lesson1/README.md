# Lesson 1: your first circuit

You'll run an LED blinker, break it on purpose, then write a pixel counter. The full explanation is in the interactive version, [`docs/index.html`](../docs/index.html).

| Command | What it does |
| --- | --- |
| `make blinky` | Runs the worked example |
| `make exercise` | Tests your pixel counter |
| `make solution` | Runs the reference answer |
| `make clean` | Deletes generated files |

1. Read `rtl/blinky.sv` and run `make blinky`. View the signals with `surfer blinky.vcd`.
2. Change `HALF_PERIOD - 1` to `HALF_PERIOD - 2`, predict what fails, and run it again. Then change it back.
3. Finish the two TODOs in `exercise/pixel_counter.sv` and run `make exercise`. It fails until you do.

Stuck? The answer is in `solution/pixel_counter.sv`.
