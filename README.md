# Discrete-Time Signal Processing — Sampling, Multirate Systems & Interpolation

A comprehensive MATLAB implementation and frequency-domain analysis of core **Discrete-Time Signal Processing (DTSP)** concepts, including vectorized DTFT computation, multirate downsampling/upsampling, 1D signal reconstruction, bandpass sampling, FFT spectral leakage, and 2D image interpolation.

## Project Modules & Key Results

### 1. Vectorized DTFT Computation (`DTFT.m`, `Question1.m`)
* Implemented a loop-free, matrix-based `DTFT` function over $[-2\pi, 2\pi]$ (1,000 frequency points).
* Analyzed magnitude and phase spectra (symmetry, $2\pi$-periodicity, and phase wrapping) across four discrete-time sequences: finite complex exponentials, two-sided decaying complex sequences $(0.8j)^{|n|}$, right-sided polynomial-exponential sequences, and causal damped sinusoids.

### 2. Multirate Compressor & Expander Blocks (`compressor.m`, `expander.m`, `Question2.m`, `Question2_part2.m`)
* **Compressor (Downsampling):** Evaluated $y[n] = x[Mn]$ for $M \in \{2, 6, 12\}$ on a sampled continuous-time signal ($F_s = 10\text{ Hz}$), illustrating frequency-axis expansion, $1/M$ amplitude scaling, and severe aliasing at $M = 12$.
* **Expander (Upsampling):** Evaluated zero-insertion upsampling for $L \in \{2, 4\}$, demonstrating frequency-axis compression, spectral imaging, and preserved peak amplitude.

### 3. 1D Signal Interpolation & Reconstruction (`interpolate.m`, `cubicSpline.m`, `Question3.m`)
* Implemented three interpolation modes for $L$-expanded signals: **Ideal** (windowed sinc), **Linear** (triangular/Bartlett), and a custom **Cubic Spline** solver with *not-a-knot* boundary conditions (verified against MATLAB's built-in `spline` with a maximum absolute error of $\sim 10^{-15}$).
* Evaluated downsampling ($M=2$) followed by upsampling ($L=2$) reconstruction RMSE across sampling rates $f_s \in \{15, 21, 33, 45\}\text{ Hz}$:

| Sampling Frequency $f_s$ (Hz) | Ideal RMSE | Linear RMSE | Cubic Spline RMSE |
| :---: | :---: | :---: | :---: |
| 15 | **0.0944** | 0.1803 | 0.1092 |
| 21 | 0.1086 | 0.0966 | **0.0224** |
| 33 | 0.0721 | 0.0406 | **0.0019** |
| 45 | 0.0568 | 0.0221 | **0.0004** |

### 4. Bandpass Sampling
* Derived alias-free sub-Nyquist sampling intervals $\left(\frac{2f_H}{k} \le f_s \le \frac{2f_L}{k-1}\right)$ for two bandpass signals:
  * Triangular passband $[9, 11]\text{ Hz}$ ($f_{\text{Nyquist}} = 22\text{ Hz}$).
  * Trapezoidal passband $[14.25, 15.75]\text{ Hz}$ ($f_{\text{Nyquist}} = 31.5\text{ Hz}$).
* Verified alias-free vs. aliased spectra via DTFT simulations at above-Nyquist rates ($25\text{ Hz}, 35\text{ Hz}$) and sub-Nyquist rates ($7, 8, 10, 12\text{ Hz}$).

### 5. FFT Spectral Leakage
* Analyzed 256-point FFTs at $f_s = 250\text{ MHz}$ ($\Delta f = \frac{250}{256}\text{ MHz}$), comparing integer bin multiples ($k = 51, 80$ — zero leakage against the $-250\text{ dB}$ noise floor) against non-integer bin frequencies ($k = 51.5, -30.5$ — energy dispersion across the band).

### 6. 2D Image Interpolation (Bilinear vs. Bicubic)
* Implemented custom **Bilinear** ($2\times2$ neighborhood) and **Bicubic** ($4\times4$ cubic kernel) resizing on a grayscale image (`Flower.jpg`, $615\times410$) for downscaling $(0.8, 0.3)$ and upscaling $(1.1, 1.8)$.
* Evaluated $0.8\times$ downscaling followed by $1.25\times$ reconstruction:

| Method | RMSE | PSNR (dB) | SSIM |
| :--- | :---: | :---: | :---: |
| **Bilinear** | 2.6847 | 39.5420 | 0.9895 |
| **Bicubic** | **1.9249** | **42.4322** | **0.9928** |


## Tools
* **MATLAB**
```[cite: 306, 307, 311, 314, 316, 320, 321, 323, 325, 327, 330, 331, 332, 333, 334, 335, 336, 337, 338, 339]

