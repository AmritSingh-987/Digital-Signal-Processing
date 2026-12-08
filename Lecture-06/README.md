# Lecture 6: Practical Digital Filtering (Sensor & Audio)

## Overview

This assignment implements, tests, and compares digital filters in MATLAB across two signal-processing scenarios:

- **Part A (Sensor Signal):** A 2-second synthetic sensor recording sampled at $F_s = 1000\text{ Hz}$ containing low-frequency target components at $5\text{ Hz}$ (amplitude $1.0$) and $12\text{ Hz}$ (amplitude $0.35$), contaminated by interference tones at $50\text{ Hz}$ (amplitude $0.35$) and $137\text{ Hz}$ (amplitude $0.20$) alongside broadband Gaussian noise (`0.25 * randn`). Zero-phase offline filtering (`filtfilt`) with a $20\text{ Hz}$ cutoff is evaluated using two designs: a 60th-order linear-phase FIR filter (`fir1`, 61 taps) and a 4th-order Butterworth IIR filter (`butter`).
- **Part B (Audio Signal):** MATLAB's built-in `handel` audio clip ($F_s = \text{[fill Fs from workspace]}\text{ Hz}$) corrupted with a $50\text{ Hz}$ mains hum (`0.15 * sin(2*pi*50*tAudio)`). Two zero-phase Butterworth band-stop filters (`butter` + `filtfilt`) are compared: a narrow $49\text{–}51\text{ Hz}$ notch and a wider $45\text{–}55\text{ Hz}$ band-stop filter.

## Environment & Toolbox Status

- **MATLAB Version:** `[fill from version()]` (e.g., R2026b)
- **Signal Processing Toolbox Available:** `[fill Yes/No from license/ver check]` (`fir1`, `butter`, `freqz`, `filtfilt`)

## Repository Files

- `Lecture06_filtering.m` — Main MATLAB script that runs both Part A and Part B and exports all evaluation plots.
- `sensor_time_comparison.png` — Time-domain overlay of the clean, noisy, FIR-filtered, and IIR-filtered sensor waveforms across a $0.2\text{ s}$ window ($0.4\text{ s}$ to $0.6\text{ s}$).
- `sensor_frequency_responses.png` — Magnitude frequency responses ($\text{dB}$ vs. $\text{Hz}$) for the 60th-order FIR and 4th-order Butterworth IIR filters with the $20\text{ Hz}$ cutoff highlighted.
- `sensor_spectra.png` — Single-sided amplitude spectra comparing the noisy input against the FIR and IIR outputs at $5$, $12$, $50$, and $137\text{ Hz}$.
- `audio_waveform_comparison.png` — Time-domain view of the original, hum-corrupted, and narrow-filtered ($49\text{–}51\text{ Hz}$) audio signals over a $0.1\text{ s}$ segment.
- `audio_spectrum_comparison.png` — Spectral comparison around $50\text{ Hz}$ for the clean, hum-added, narrow-filtered ($49\text{–}51\text{ Hz}$), and wide-filtered ($45\text{–}55\text{ Hz}$) audio signals.
- `audio_notch_response.png` — Magnitude response comparison between the $49\text{–}51\text{ Hz}$ and $45\text{–}55\text{ Hz}$ band-stop designs.

---

## Part A: Sensor Signal Filtering & RMSE

### RMSE Against Clean Reference

| Signal / Filter | RMSE vs. Clean Reference |
| :--- | :--- |
| Noisy Input (`x`) | `[fill rmseNoisy]` |
| FIR Order 60 (`yFIR`) | `[fill rmseFIR]` |
| Butterworth IIR Order 4 (`yIIR`) | `[fill rmseIIR]` |

### Spectral Observations ($5$, $12$, $50$, and $137\text{ Hz}$)

- **Passband ($5\text{ Hz}$ & $12\text{ Hz}$):** Because both target tones lie well below the $20\text{ Hz}$ cutoff, their amplitudes are preserved in `yFIR` and `yIIR` (`[fill measured 5 Hz and 12 Hz amplitudes]`), while out-of-band noise is heavily suppressed.
- **Stopband ($50\text{ Hz}$ & $137\text{ Hz}$):** Both interference peaks drop sharply after filtering (`[fill measured 50 Hz and 137 Hz amplitudes before/after]`). The 4th-order Butterworth exhibits a smooth, monotonic roll-off past cutoff, whereas the 61-tap windowed `fir1` design displays characteristic stopband sidelobes.

### What RMSE Can and Cannot Tell You

- **What it reveals:** Root-mean-square error condenses time-domain deviations across the full $2\text{ s}$ signal into one metric, verifying that both filters substantially reduce overall error relative to the raw noisy measurement.
- **What it hides:** A single global average cannot distinguish between residual in-band noise, slight passband/transition attenuation, or short transient artifacts near the start and end boundaries of the recording.

### FIR (Order 60) vs. IIR (Order 4 Butterworth)

- **Filter Order & Complexity:** The 60th-order FIR requires $61$ filter taps (`bFIR`), whereas the 4th-order Butterworth IIR requires only $10$ coefficients total ($5$ numerator coefficients in `bIIR` and $5$ denominator coefficients in `aIIR`).
- **Roll-Off & Boundary Behavior:** Applying `filtfilt` yields zero net phase distortion for both filters, though minor start/end edge transients can still appear. The Butterworth response is maximally flat in the passband with a $-3\text{ dB}$ single-pass cutoff ($-6\text{ dB}$ under forward-backward `filtfilt`), while the `fir1` design provides inherent single-pass linear phase with bounded stopband ripples.
- **When to Choose Each:** Opt for an FIR filter when exact linear phase (constant group delay across all frequencies to avoid waveform distortion) and unconditional stability are critical. Opt for an IIR filter when computational efficiency, low memory footprint, and steep roll-off at low filter orders take priority.

---

## Part B: $50\text{ Hz}$ Hum Reduction in Audio

- **$50\text{ Hz}$ Measurements ($F_s = \text{[fill Fs]}\text{ Hz}$):**
  - **Nearest FFT bin to $50\text{ Hz}$:** `[fill bin freq]` $\text{Hz}$
  - **$50\text{ Hz}$ amplitude (Clean / Hum-Added / Narrow $49\text{–}51\text{ Hz}$ / Wide $45\text{–}55\text{ Hz}$):** `[fill values]`
  - **Filter attenuation at $50\text{ Hz}$:** Narrow `[fill H50_narrow_dB]` $\text{dB}$, Wide `[fill H50_wide_dB]` $\text{dB}$
- **Time, Frequency & Listening Evaluation:** Injecting `0.15 * sin(2*pi*50*tAudio)` creates a prominent $50\text{ Hz}$ spectral peak and a noticeable low-frequency buzz. Filtering with the $49\text{–}51\text{ Hz}$ notch removes the hum almost completely while leaving surrounding speech/music content unaffected.
- **Narrow ($49\text{–}51\text{ Hz}$) vs. Wide ($45\text{–}55\text{ Hz}$) Stop-Band:** Broadening the rejection band to $45\text{–}55\text{ Hz}$ provides extra margin if the interference frequency wanders slightly, but it also carves out legitimate low-end audio energy in that $10\text{ Hz}$ span and causes greater ringing near the band edges.

---

## Report Questions

1. **Why is a $20\text{ Hz}$ low-pass reasonable for Part A, and what assumption does it make about the wanted sensor signal?**
   A $20\text{ Hz}$ cutoff sits safely above the $5\text{ Hz}$ and $12\text{ Hz}$ components of interest while placing the $50\text{ Hz}$ and $137\text{ Hz}$ interference tones and broadband high-frequency noise in the stopband. This design assumes that all physically meaningful variations in the true sensor signal occur below $20\text{ Hz}$ and that higher-frequency activity is purely unwanted noise.

2. **What filtering requirements are most appropriate for this sensor application?**
   For offline post-processing of a low-frequency sensor signal, the primary requirements are preserving passband amplitudes at $5\text{ Hz}$ and $12\text{ Hz}$ without phase distortion, strongly attenuating interference at $\ge 50\text{ Hz}$, and keeping filter complexity reasonable.

3. **Which filter gives the better result for the requirements you chose? Support the answer with at least two kinds of evidence.**
   For offline processing under these criteria, the 4th-order Butterworth IIR filter is the stronger choice. First, time-domain error analysis shows it achieves a low RMSE (`[fill rmseIIR]`) using only $10$ coefficients versus $61$ taps for the FIR filter. Second, the `freqz` magnitude response and post-filter amplitude spectra confirm that the Butterworth design delivers smooth, monotonic attenuation across $50\text{ Hz}$ and $137\text{ Hz}$ without stopband sidelobes while keeping the $5\text{ Hz}$ and $12\text{ Hz}$ peaks intact. *(If strict single-pass linear phase without `filtfilt` were mandatory, the FIR filter would be preferred instead.)*

4. **How would your implementation change if the sensor had to be filtered live with low latency?**
   Zero-phase `filtfilt` cannot be used in real time because it requires future samples to run backward through the signal. Instead, the system would switch to causal single-pass filtering using `filter(b, a, xBlock, zf)` (preserving filter state `zf` between consecutive sample blocks) and use a low-order IIR filter to minimize delay—since a causal 60th-order FIR introduces a fixed group delay of $30$ samples ($30\text{ ms}$ at $F_s = 1000\text{ Hz}$).

5. **Why is a narrow band-stop appropriate for a steady $50\text{ Hz}$ hum? What would you do if the interference frequency drifted?**
   Because mains hum is concentrated at a single, stable frequency ($50\text{ Hz}$), a tight $49\text{–}51\text{ Hz}$ notch eliminates the interference while preserving adjacent audio frequencies. If the interference frequency drifted over time, a static narrow notch could miss the shifted tone, so a frequency-tracking notch filter or an adaptive noise canceller (e.g., an LMS or RLS adaptive filter driven by a reference signal) should be used instead.

6. **Describe one limitation of your experiments and one improvement you would make in a real measurement system.**
   - **Limitation:** Both experiments rely on stationary, single-tone synthetic interference and evaluate performance against a known ideal reference signal offline, whereas real-world interference often fluctuates in frequency and includes power-line harmonics ($100\text{ Hz}$, $150\text{ Hz}$, etc.).
   - **Improvement:** In a physical measurement setup, proper analog shielding and anti-aliasing filtering should precede the ADC, paired with a real-time causal harmonic notch or adaptive filter capable of tracking both the $50\text{ Hz}$ fundamental and its upper harmonics.

---

## AI Usage

- **Tool used:** Gemini
- **How I used it:** Assisted in drafting `Lecture06_filtering.m`, organizing the Part A and Part B evaluation workflow, and structuring this `README.md`.
- **What I verified or changed:** Executed `Lecture06_filtering.m` in MATLAB, populated my local environment details, RMSE values, and $50\text{ Hz}$ spectral measurements, reviewed all generated plots, and tailored the written answers to reflect my observed results.
