# fpga-101

Hands-on lessons for learning FPGA design in SystemVerilog, in small steps. Everything runs in simulation with free tools, so you don't need an FPGA board to start.

**Start by opening `docs/index.html` in a browser.** The lessons are there, with tables to fill in, waveforms to step through and a cheat sheet. This repository also holds the code you'll edit and run.

| Lesson | What you do | Status |
| --- | --- | --- |
| 0. How a circuit thinks | Learn the ideas in the browser. Nothing to install | Ready |
| [1. Your first circuit](lesson1/) | Run an LED blinker, break it, then write a pixel counter | Ready |
| [2. Video timing](lesson2/) | Build the signals that drive a display, then draw a 1080p picture | Ready |
| 3. Serial port | Send text from the FPGA to a computer | Planned |
| 4. Crossing between clocks | Move data safely between two clocks | Planned |
| 5. A 3×3 image filter | Build a streaming filter checked against Python | Planned |
| 6. On-screen text | Draw letters and numbers over the picture, and show a live sensor reading | Planned |
| 7. Bright and dark in one picture | Merge a high-gain and a low-gain reading of each pixel, then fit the result to an 8-bit display | Planned |

## Set up

Install [Verilator](https://formulae.brew.sh/formula/verilator), which runs the circuits, and [Surfer](https://formulae.brew.sh/formula/surfer), which draws their signals. On a Mac with [Homebrew](https://brew.sh):

```sh
brew install verilator surfer
git clone https://github.com/dannypagano/fpga-101.git ~/fpga-lessons
cd ~/fpga-lessons/lesson1
make start
```

`make start` copies the files you edit into `my/`. Git ignores that folder, so updating the lessons never touches your work.

## What's in each lesson folder

| Folder | What it holds |
| --- | --- |
| `my/` | Your copies. The only files you edit |
| `start/` | Teaching versions: plain numbers, and everything you need in one file |
| `tests/` | Test benches, which drive your circuit and check it |
| `answers/` | Finished teaching versions |
| `full/` | The same circuits with settings, as you'd write them for real use |

## Tested with

Verilator 5.020 on Ubuntu 24.04.

## License

[MIT](LICENSE)
