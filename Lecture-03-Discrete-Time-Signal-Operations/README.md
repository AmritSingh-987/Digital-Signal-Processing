# Lecture 03 Assignment: Discrete-Time Signal Operations and Convolution

## Course
Digital Signal Processing

## Overview
This MATLAB exercise explores core discrete-time signal processing operations using a $101$-sample sine wave ($n = 0 \dots 100$) corrupted with additive random noise. Using a fixed random seed (`rng(1)`) for reproducibility, the script performs amplitude scaling, sample delay, and linear convolution with $5$-point and $15$-point moving-average filters to evaluate the trade-off between noise reduction and signal preservation.

## How to Run
1. Open MATLAB and set your **Current Folder** to `Lecture03`.
2. Run the script in the Command Window:
   ```matlab
   Lecture03_convolution
   ```
3. The script displays the waveform comparisons and automatically exports three figures into the folder: `signal_operations.png`, `noise_filtering.png`, and `filter_comparison.png`.

## Figures

### Task 1: Amplitude Scaling
![Task 1: Amplitude Scaling](signal_operations.png)

### Task 3: Five-Point Moving-Average Filter
![Task 3: Five-Point Moving-Average Filter](noise_filtering.png)

### Task 4: Filter Comparison (5-Point vs. 15-Point)
![Task 4: Filter Comparison](filter_comparison.png)

---

## Questions & Observations

### 1. Which operation changed the signal amplitude?
**Amplitude scaling** changed the vertical magnitude. Multiplying each sample by $2$ (`scaled = 2 * measured`) doubled both the positive peaks and negative troughs of the noisy signal—as shown by the red curve reaching twice the vertical range of the gray curve in `signal_operations.png`—without altering the frequency or sample indices. In contrast, shifting the signal and applying normalized moving-average filters (`ones(1, N)/N`) do not amplify the signal.

### 2. How did the five-sample delay change the signal?
Prepending five leading zeros (`delayed = [zeros(1, 5), measured]`) shifted the entire waveform $5$ positions to the right along the sample axis and increased the vector length from $101$ to $106$ samples. The signal starts at zero for $n = 0 \dots 4$ and reproduces the exact original values and shape starting at $n = 5$. In practical systems, this type of delay models propagation time, ADC conversion, buffering, or communication latency.

### 3. What does the impulse response $h[n]$ represent?
The impulse response $h[n]$ characterizes the output of a linear time-invariant (LTI) system when excited by a single unit impulse $\delta[n]$, defining the filter weights applied across neighboring samples:

$$
h[n] = \frac{1}{M}, \quad 0 \le n < M
$$

and $0$ elsewhere. For the $5$-point filter, each of the five active weights equals $\frac{1}{5}$; for the $15$-point filter, each of the fifteen active weights equals $\frac{1}{15}$, giving equal contribution to every sample inside the averaging window.

### 4. How did convolution change the noisy signal?
Applying `conv(measured, h5, 'same')` replaced each sample with a local weighted average of its neighbors while preserving the $101$-sample output length. Because zero-mean random noise fluctuates rapidly from sample to sample, local averaging cancels out sharp spikes, allowing the filtered red curve in `noise_filtering.png` to track the underlying clean blue sine wave much more smoothly (aside from minor boundary effects near the ends caused by implicit zero padding).

### 5. What differences did you observe between the 5-point and 15-point filters?
In `filter_comparison.png`, the **$5$-point filter** stays much closer to the true peaks and valleys of the clean sine wave while leaving minor residual ripples. The **$15$-point filter** yields a noticeably smoother line with minimal high-frequency jitter, but its peaks and troughs are visibly flattened because it averages across a much wider section of the wave.

### 6. Which filter removed more noise?
The **$15$-point moving-average filter** suppressed more sample-to-sample noise variation because averaging over $15$ consecutive points provides stronger low-pass smoothing than averaging over $5$. However, a smoother curve does not automatically mean better overall fidelity to the original clean waveform.

### 7. Did the longer filter remove or distort useful signal information?
**Yes.** Because the underlying sine wave ($\sin(0.1\pi n)$) completes one full cycle every $20$ samples, a $15$-point window spans three-quarters of a period. Averaging values from opposing phases of the cycle attenuates the true sinusoidal amplitude and introduces noticeable boundary distortion near the start and end of the signal.

### 8. Which filter would you recommend for this signal? Explain your decision.
The **$5$-point moving-average filter** is recommended for this signal. It removes most of the jagged noise spikes without severely flattening the sinusoidal peaks like the $15$-point filter does—providing a better balance between noise suppression and waveform preservation (which is also confirmed numerically by a lower Mean Squared Error against the clean reference signal).

### 9. Give one real engineering application for moving-average filtering.
Moving-average filtering is widely used in **sensor telemetry and embedded systems**—such as smoothing noisy temperature, accelerometer, or biomedical readings—to stabilize displayed values or prevent jitter before feeding measurements into a control loop, while keeping the window short enough to respond promptly to real changes.

---

## Key MATLAB Commands Used
* `rng(1)` — Locks the random number generator seed so noise results are reproducible.
* `randn(size(n))` — Generates zero-mean Gaussian random noise matching the sample index vector.
* `zeros(1, delay)` — Creates leading zero samples to implement a discrete-time delay.
* `ones(1, N) / N` — Defines normalized equal weights for an $N$-point moving-average impulse response.
* `conv(x, h, 'same')` — Performs discrete convolution while keeping the output length identical to `x`.
* `saveas(gcf, 'filename.png')` — Exports the active MATLAB figure window as a PNG image.

## AI Usage
* **Tools used:** Gemini and ChatGPT (OpenAI).
* **How they were used:** Assisted in drafting the MATLAB script (`Lecture03_convolution.m`), structuring figure formatting, and refining explanations for scaling, delay, impulse response, and convolution.
* **Verification & edits:** Executed `Lecture03_convolution.m` in MATLAB, verified the MSE output and formulas, inspected `signal_operations.png`, `noise_filtering.png`, and `filter_comparison.png`, and combined and paraphrased the final observations to reflect the generated plots.

## Folder Structure
```text
Lecture03/
├── Lecture03_convolution.m
├── README.md
├── signal_operations.png
├── noise_filtering.png
└── filter_comparison.png
```
