# Victory 8GB VRAM & Low-Latency Optimizer

Custom batch launcher and memory redirection config designed to eliminate `E_OUTOFMEMORY (0x8007000E)` crashes and stabilize frametimes on **8 GB VRAM** GPUs (tested on RTX 5060 Ti 8GB + Ryzen 5 7500F + 16GB DDR5).

## Features
- **VRAM Pool Capping:** Forces `VICTORY_TEXTURE_ROOM_PERCENT` (55–65%) to prevent PCIe shared memory overflow.
- **NVMe Memory Redirection:** Routes `physical_pages_dir` and shader cache directly to fast NVMe storage (`VICTORY_FILE_BACKED_PAGES=1`).
- **CPU Thread Balancing:** Tunes `VICTORY_PIPELINE_WORKERS=6` and boosts process priority (`High`) to minimize shader compilation stutters.
- **Standalone Shader Warmup:** Run `Turbo.cmd -warm` to pre-compile pipelines without loading 3D buffers into VRAM.

## Usage
1. Place `Turbo.cmd` and `victory.toml` inside your runner directory.
2. Edit paths inside `victory.toml` to match your local drive.
3. Run `Turbo.cmd -warm` once for 3–5 minutes to build the pipeline library (`Ctrl+C` to stop safely).
4. Launch `Turbo.cmd` normally to play.
