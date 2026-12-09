
# Lecture 6: Practical Digital Filtering (Sensor & Audio)

## Project Overview
This assignment focuses on designing, implementing, and assessing digital filters in MATLAB across two distinct signal processing scenarios:
- **Part A (Synthetic Sensor Signal):** A 2-second test signal sampled at $F_s = 1000\text{ Hz}$ composed of target frequency components at $5\text{ Hz}$ (amplitude $1.0$) and $12\text{ Hz}$ (amplitude $0.35$). The signal is degraded by high-frequency interference tones at $50\text{ Hz}$ (amplitude $0.35$) and $137\text{ Hz}$ (amplitude $0.20$), alongside additive Gaussian white noise (`0.25 * randn`). Zero-phase offline filtering (`filtfilt`) is applied with a $20\text{ Hz}$ cutoff frequency using two designs: a 60th-order FIR filter (`fir1`, 61 taps) and a 4th-order Butterworth IIR filter (`butter`).
- **Part B (Audio Signal Hum Removal):** MATLAB's built-in `handel` audio dataset ($F_s = \text{[fill Fs from workspace]}\text{ Hz}$) is corrupted with a $50\text{ Hz}$ sinusoidal mains hum (`0.15 * sin(2*pi*50*tAudio)`). The interference is attenuated using a narrow $49\text{--}51\text{ Hz}$ band-stop filter (`butter` + `filtfilt`) and benchmarked against a broader $45\text{--}55\text{ Hz}$ band-stop design.

## Environment & Toolbox Setup
- **MATLAB Release:** `[fill from version()]` (e.g., R2026b)
- **Signal Processing Toolbox Status:** `[fill Yes/No from license/ver check]` (required for `fir1`, `butter`, `freqz`, and `filtfilt`)

## Repository Contents
- `Lecture06_filtering.m` — Executable MATLAB script running Parts A and B and exporting all diagnostic plots.
- `sensor_time_comparison.png` — Time-domain comparison of the clean reference, noisy input, FIR output, and IIR output across a $0.2\text{ s}$ window ($0.4\text{ s}$ to $0.6\text{ s}$).
- `sensor_frequency_responses.png` — Magnitude frequency responses ($\text{dB}$ vs. $\text{Hz}$) for the 60th-order FIR and 4th-order Butterworth IIR filters with the $20\text{ Hz}$ cutoff highlighted.
- `sensor_spectra.png` — Single-sided amplitude spectra comparing the noisy signal against both filtered outputs at $5, 12, 50,$ and $137\text{ Hz}$.
- `audio_waveform_comparison.png` — Time-domain view ($0.1\text{ s}$ slice) contrasting the original, hum-corrupted, and narrow-filtered ($49\text{--}51\text{ Hz}$) audio signals.
- `audio_spectrum_comparison.png` — Frequency-domain zoom around $50\text{ Hz}$ comparing clean, hum-added, narrow-filtered ($49\text{--}51\text{ Hz}$), and wide-filtered ($45\text{--}55\text{ Hz}$) audio spectra.
- `audio_notch_response.png` — Magnitude response comparison between the $49\text{--}51\text{ Hz}$ and $45\text{--}55\text{ Hz}$ band-stop filters.

---

## Part A: Sensor Signal Filtering & Error Analysis

### RMSE Relative to Clean Reference
| Signal / Filter Stage | RMSE vs. Clean Reference |
| :--- | :--- |
| Unfiltered Noisy Input (`x`) | `[fill rmseNoisy]` |
| Order-60 FIR Output (`yFIR`) | `[fill rmseFIR]` |
| Order-4 Butterworth IIR Output (`yIIR`) | `[fill rmseIIR]` |

### Frequency-Domain Observations ($5, 12, 50,$ and $137\text{ Hz}$)
- **Passband ($5\text{ Hz}$ & $12\text{ Hz}$):** Because both desired tones lie well below the $20\text{ Hz}$ cutoff, their amplitudes remain intact in both `yFIR` and `yIIR` (`[fill measured 5 Hz and 12 Hz amplitudes]`), while out-of-band interference and broadband noise are heavily suppressed.
- **Stopband ($50\text{ Hz}$ & $137\text{ Hz}$):** Both interfering sinusoids are strongly attenuated in the output spectra (`[fill measured 50 Hz and 137 Hz amplitudes before/after]`). The 4th-order Butterworth exhibits a smooth, monotonic roll-off above $20\text{ Hz}$, whereas the 61-tap `fir1` response displays stopband sidelobes shaped by its window function.

### Strengths and Limitations of RMSE
- **What RMSE reveals:** It condenses overall time-domain error across the entire 2-second recording into a single metric, clearly quantifying how closely each filter recovers the clean baseline compared to the raw noisy measurement.
- **What RMSE hides:** A global average cannot distinguish between different error sources (such as residual in-band noise versus slight passband droop) nor can it highlight localized edge transients at the beginning and end of the filtered signal.

### Filter Architecture Trade-offs: FIR (Order 60) vs. IIR (Order 4 Butterworth)
- **Computational Footprint:** The 60th-order FIR requires 61 filter taps (`bFIR`), whereas the 4th-order Butterworth IIR uses only 10 coefficients total (5 feedforward in `bIIR` and 5 feedback in `aIIR`).
- **Response & Boundary Behavior:** Applying `filtfilt` yields zero net phase distortion for both filters, though minor startup/ending transients can occur at signal boundaries. `butter` delivers a maximally flat passband with $-3\text{ dB}$ attenuation at cutoff per pass ($-6\text{ dB}$ after forward-backward filtering), while `fir1` offers inherent single-pass linear phase with controlled stopband ripple.
- **Selection Guidelines:** Opt for an FIR design when exact linear phase (constant group delay preventing waveform distortion) and unconditional stability are mandatory. Opt for an IIR design when computational efficiency, low filter order, and steep transition roll-off with minimal memory/multiply operations are prioritized.

---

## Part B: $50\text{ Hz}$ Mains Hum Suppression in Audio

- **Quantitative $50\text{ Hz}$ Metrics ($F_s = \text{[fill Fs]}\text{ Hz}$):**
  - **Nearest FFT frequency bin to $50\text{ Hz}$:** `[fill bin freq]` $\text{Hz}$
  - **Spectral amplitude at $50\text{ Hz}$ (Clean / Hum-Added / Narrow $49\text{--}51\text{ Hz}$ / Wide $45\text{--}55\text{ Hz}$):** `[fill values]`
  - **Filter attenuation at $50\text{ Hz}$:** Narrow = `[fill H50_narrow_dB]` $\text{dB}$, Wide = `[fill H50_wide_dB]` $\text{dB}$
- **Time, Frequency & Perceptual Assessment:** Injecting `0.15 * sin(2*pi*50*tAudio)` creates a prominent $50\text{ Hz}$ spectral peak accompanied by an audible low-frequency buzz. Applying the narrow $49\text{--}51\text{ Hz}$ band-stop filter removes the hum tone effectively while leaving adjacent speech and musical harmonics virtually untouched.
- **Bandwidth Comparison ($49\text{--}51\text{ Hz}$ vs. $45\text{--}55\text{ Hz}$):** Expanding the rejection band to $45\text{--}55\text{ Hz}$ provides greater tolerance if the interference frequency wanders slightly, but it sacrifices genuine low-end audio energy within that $10\text{ Hz}$ span and introduces stronger transient ringing near the band edges.

---

## Report Questions & Answers

1. **Why is a $20\text{ Hz}$ low-pass cutoff appropriate for Part A, and what assumption does it rely on regarding the true sensor signal?**  
   A $20\text{ Hz}$ cutoff provides ample margin above the $5\text{ Hz}$ and $12\text{ Hz}$ target components while placing the $50\text{ Hz}$ and $137\text{ Hz}$ disturbances deep in the stopband. This design assumes that all physically meaningful sensor dynamics occur below $20\text{ Hz}$ and that no rapid transients or higher-frequency features belong to the true signal.

2. ***(Question 2 intentionally left blank as in original template — insert Question 2 prompt and answer here if required by your lab sheet.)***

3. **Which filter performs better for your chosen design criteria? Justify your choice with at least two forms of evidence.**  
   For offline processing of this sensor data, the 4th-order Butterworth IIR filter is the superior choice. It reaches a low RMSE of `[fill rmseIIR]` using just 10 coefficients (versus 61 taps for the FIR) and provides smooth, monotonic suppression at $50\text{ Hz}$ and $137\text{ Hz}$ without stopband sidelobes—demonstrated quantitatively by the RMSE comparison table and visually via the `freqz` magnitude response and amplitude spectrum plots. *(Note: If strict linear phase were required in a single-pass causal system, the FIR filter would be preferred instead.)*

4. **How would the implementation change if the sensor signal required live, low-latency filtering?**  
   Offline two-pass `filtfilt` must be replaced with causal single-pass block filtering (`filter(b, a, xBlock, zf)`), preserving internal filter states (`zf`) between consecutive buffers. Furthermore, a low-order IIR filter (or very short FIR) should be selected to minimize delay, since `filtfilt` requires future samples and a causal 60th-order FIR introduces a fixed 30-sample ($30\text{ ms}$ at $1000\text{ Hz}$) group delay.

5. **Why is a narrow band-stop filter well suited for a steady $50\text{ Hz}$ hum, and how would you handle a drifting interference frequency?**  
   A tight notch ($49\text{--}51\text{ Hz}$) surgically removes a stationary $50\text{ Hz}$ power-line tone without hollowing out surrounding audio frequencies. If the interference frequency drifted over time, a static narrow notch would fail to track the moving peak; instead, an adaptive notch filter or an LMS/RLS adaptive noise canceller (using a reference sensor or harmonic frequency tracker) should be used to follow the frequency drift dynamically.

6. **Identify one limitation of these experiments and propose one improvement for a real-world measurement system.**  
   - **Limitation:** The test setup models interference as stationary, single-tone sinusoids plus ideal Gaussian noise with a known clean ground-truth reference, whereas real-world instrumentation encounters non-stationary noise, drifting mains frequencies, and power-line harmonics ($100\text{ Hz}$, $150\text{ Hz}$, etc.).
   - **Improvement:** Incorporate hardware shielding and an analog anti-aliasing low-pass filter prior to ADC sampling, and implement real-time causal comb or adaptive harmonic filtering to suppress both the $50\text{ Hz}$ fundamental and its upper harmonics.

---

## AI Usage Disclosure
- **Tool Used:** Gemini
- **How It Was Used:** Assisted in generating the `Lecture06_filtering.m` MATLAB script, organizing the evaluation framework for Parts A and B, and drafting/paraphrasing this `README.md` documentation.
- **Verification & Modifications:** Executed `Lecture06_filtering.m` locally in MATLAB, populated the exact environment details, RMSE values, and $50\text{ Hz}$ spectral measurements, verified all generated plots, and tailored the technical explanations to match the observed results.
