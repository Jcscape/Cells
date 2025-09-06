# Cell Flow Simulator

WebGPU-powered particle simulator for experimenting with life-like cellular
automata. Particles interact through a configurable force matrix and can be
randomly initialized or seeded using a Mandelbrot fractal pattern.

## Features

- Adjustable particle counts, interaction types and physical parameters
- Dynamic force table regeneration and per-type radius cycling
- Save and load full parameter presets
- Record simulations directly to WebM
- **Fractal initialization:** seed particles according to the Mandelbrot set
  for intricate starting conditions
- **Pause/Resume:** freeze the simulation to inspect emergent structures

## Running

Launch a local server and open the simulator in your browser:

```bash
./run.sh
```

This script starts a Python HTTP server and opens `index.html`. The process
continues running until you close the terminal.

To create a clickable desktop shortcut, run:

```bash
./install-desktop.sh
```

This generates `~/Desktop/Cells.desktop`. Double‑click it any time to start the
simulation with one click.

### Keyboard Shortcuts

- `1-8` load presets
- `Space` regenerate force matrix
- `X` rotate radii when ratio is non-zero
- Arrow keys move the universe
- `C` collapse/expand controls
- `F` initialize using the fractal pattern
- `P` pause or resume the simulation

## Development

This project is pure HTML/JS and has no build step. Open `index.html` in a
WebGPU-enabled browser to run the simulator.
