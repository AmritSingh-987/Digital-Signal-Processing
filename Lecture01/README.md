# Lecture 01: Signal Visualization with MATLAB

## Course
Digital Signal Processing

## Overview
This assignment covers generating and visualizing discrete-time sine wave signals in MATLAB, analyzing the effects of frequency, amplitude, and additive random noise.

---

## Task 2: Compare Different Frequencies

1. **Which signal changes fastest?**  
   The **10 Hz** sine wave changes fastest.

2. **Which signal has the lowest frequency?**  
   The **2 Hz** sine wave has the lowest frequency.

3. **How can you see the difference in the plots?**  
   Over the 1-second window, the 2 Hz plot completes **2 full cycles**, the 5 Hz plot completes **5 full cycles**, and the 10 Hz plot completes **10 full cycles**. Higher frequency compresses the wave peaks closer together in time (shorter period).

![Frequency Comparison](frequency_comparison.png)

---

## Task 3: Compare Different Amplitudes

1. **Which signal has the largest amplitude?**  
   The sine wave with **amplitude 2** has the largest peak magnitude, oscillating between **+2** and **-2**.

2. **Does changing amplitude change frequency?**  
   **No.** Scaling the amplitude only changes the vertical peak height of the wave, while the number of cycles per second (frequency) and period remain identical.

3. **Give one real-world example where amplitude is important.**  
   **Audio signals:** Higher signal amplitude corresponds to greater sound pressure (louder audio), provided the signal stays below the speaker or amplifier clipping threshold.

![Amplitude Comparison](amplitude_comparison.png)

---

## Task 4: Add Noise

1. **What changed after adding noise?**  
   High-frequency, jagged fluctuations appeared across the smooth waveform, increasing peak-to-peak variation and distorting the clean curve.

2. **Can you still recognize the original signal?**  
   **Yes.** Despite the random fluctuations, the underlying periodic 5 Hz rise-and-fall pattern and approximate amplitude envelope remain clearly visible.

3. **Give one real-world source of signal noise.**  
   **Johnson–Nyquist thermal noise**, caused by the random thermal agitation of electrons inside resistors and sensor front-end circuits.

![Clean vs Noisy Signal](clean_vs_noisy_signal.png)

---

## Task 6: Responsible AI Use

* **AI Tool Used:** Google Gemini
* **Prompt:** Requested a starter MATLAB script for sine wave generation, frequency and amplitude comparison subplots, Gaussian noise addition, and PNG figure export.
* **What AI Suggested:** A script structure utilizing `sin(2*pi*f*t)`, `subplot`, `randn` for noise generation, and `saveas` to export the three figures.
* **Did the code work immediately?** No.
* **What was modified:** Used the generated structure as a baseline and adjusted the signal parameters (`duration = 1` s, frequencies of `2`, `5`, and `10` Hz, amplitudes of `0.5`, `1`, and `2`), added a reproducible random seed for noise, and formatted the subplot labels to match the assignment specifications.
* **How the result was verified:** Inspected each figure window directly in MATLAB and reviewed all three exported image files (`frequency_comparison.png`, `amplitude_comparison.png`, and `clean_vs_noisy_signal.png`) to verify accurate cycle counts, y-axis bounds ($\pm 0.5$, $\pm 1$, $\pm 2$), axis labels, titles, and grid lines.
