# Discrete-Time Filter Design via Pole-Zero Placement – MATLAB

MATLAB implementation of five discrete-time digital filters designed using pole-zero placement, covering low-pass, high-pass, bandpass, and multiband (comb) topologies. Each filter is analyzed through pole-zero plots, magnitude/phase response, group delay, and impulse response. Filter 3 includes automated passband ripple optimization via parameter sweep.

---

## Filters

| File | Type | Order | Key Feature |
|---|---|---|---|
| `filter1_first_order_lpf.m` | Low-Pass | 1st | Two pole configurations (±0.6), normalized magnitude |
| `filter2_third_order_lpf.m` | Low-Pass | 3rd | Complex conjugate poles, passband ripple < 1 dB |
| `filter3_fifth_order_lpf_optimized.m` | Low-Pass | 5th | Automated pole sweep optimization — reduces ripple below 0.5 dB |
| `filter4a_highpass.m` | High-Pass | 5th | LP→HP transformation via π-rotation of poles/zeros |
| `filter4b_bandpass.m` | Bandpass | 10th | LP→BP transformation via π/2 rotation with conjugate mirroring |
| `filter5_comb.m` | Comb (Multiband) | High | Pole-zero expansion with decimation factor L=8 |

---

## Analysis Plots (per filter)

Each script generates 6 subplots:
1. Pole-Zero Plot
2. Normalized Magnitude Response (dB)
3. Passband Zoom / Zoomed Magnitude
4. Phase Response (unwrapped)
5. Group Delay
6. Impulse Response

Filter 3 generates two figure sets — before and after optimization.

---

## Key Techniques

- **Pole-zero placement** using `poly()` on manually defined complex pole/zero sets
- **Frequency response** via `freqz()` with 1024-point resolution
- **Passband ripple minimization** in Filter 3: automated sweep over real pole values (−0.99 to 0.99), selects best configuration with ripple < 0.5 dB
- **LP→HP transformation**: negate all poles and zeros (multiply by −1) to rotate by π
- **LP→BP transformation**: rotate poles/zeros by π/2, include conjugates to enforce real coefficients
- **Comb filter synthesis**: expand each pole/zero into L replicas uniformly distributed around the unit circle

---

## Requirements

- MATLAB R2018b or later
- Signal Processing Toolbox (for `freqz`, `grpdelay`, `impz`, `zplane`)

---

## How to Run

Open any `.m` file in MATLAB and run it directly. Each script is self-contained with no external dependencies.

```matlab
% Example
run('filters/filter3_fifth_order_lpf_optimized.m')
```

---

## Project Structure

```
dsp-filter-design/
├── filters/
│   ├── filter1_first_order_lpf.m
│   ├── filter2_third_order_lpf.m
│   ├── filter3_fifth_order_lpf_optimized.m
│   ├── filter4a_highpass.m
│   ├── filter4b_bandpass.m
│   └── filter5_comb.m
├── docs/
│   └── project_report.pdf
└── README.md
```

---

## Author

Manar Saber Abdelrahim  
Communication Systems Engineering — Ain Shams University & University of East London  
manarsaber372@gmail.com
