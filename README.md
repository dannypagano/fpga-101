# fpga-101

Hands-on lessons for learning FPGA design in SystemVerilog. Everything runs in simulation with free tools, so you don't need an FPGA board to start.

| Lesson | What you build | Status |
| --- | --- | --- |
| [1. Your first circuit](lesson1/) | An LED blinker and a pixel counter | Ready |
| 2. Video timing | 1080p timing and a test pattern saved as an image | Planned |
| 3. Serial port | Text sent from the FPGA to a computer | Planned |
| 4. Crossing between clocks | Safe data transfer between two clocks | Planned |
| 5. A 3×3 image filter | A streaming filter checked against Python | Planned |

## Start here

Install [Verilator](https://formulae.brew.sh/formula/verilator), which runs the circuits, and [Surfer](https://formulae.brew.sh/formula/surfer), which draws their signals. On a Mac with [Homebrew](https://brew.sh):

```sh
brew install verilator surfer
```

Then run the first example:

```sh
git clone https://github.com/dannypagano/fpga-101.git
cd fpga-101/lesson1
make blinky
```

You should see `PASS: blinky`.

## Interactive version

Open `docs/index.html` in a browser for the full lesson, with waveforms you can step through and an editor that saves your work in that browser.

## Tested with

Verilator 5.020 on Ubuntu 24.04. Newer versions and macOS haven't been tested yet.

## License

[MIT](LICENSE)
