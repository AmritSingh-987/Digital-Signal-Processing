# Image Processing Fundamentals — Exercise Notes & Verification Guide

This document outlines conceptual explanations corresponding to the six in-class exercises. You can incorporate these notes into your MATLAB Live Script (`exercises.mlx`), provided you first verify all image-specific interpretations and numerical results against your actual generated figures and tables prior to submission.

---

## Exercise 1 — Pixels and Quantization

* **Image Inspection & Bit-Depth Reduction:** The script checks the dimensions and data class of `cameraman.tif`, then generates reduced-bit versions at 4-bit (16 intensity levels), 2-bit (4 levels), and 1-bit (2 levels).
* **Visual Impact of Quantization:** A 4-bit representation generally preserves overall subject structure and smooth grayscale transitions, whereas 1-bit thresholding discards subtle tonal variations while leaving the primary silhouette identifiable.
* **Subsampling vs. Antialiased Resizing:** Plain every-eighth-pixel subsampling does not filter out high spatial frequencies beforehand, leading to aliasing artifacts along sharp boundaries and fine textures. Resizing with antialiasing applies low-pass filtering first, yielding a cleaner downsampled image.
* **Verification Check:** Inspect your saved comparison figure to identify which fine visual details disappear first as bit depth and resolution decrease.

---

## Exercise 2 — Degrade an Image

* **Noise & Degradation Models:** Gaussian noise introduces additive random variations across pixel intensities, while salt-and-pepper noise randomly overwrites individual pixels with extreme black or white impulses rather than acting as a purely additive disturbance.
* **Illumination & Motion Effects:** The brightness gradient is applied multiplicatively (`image .* ramp`), whereas motion blur operates through spatial convolution with a directional motion kernel.
* **Impulse Noise Filtering:** Because extreme impulses skew local averages, a median filter typically outperforms a basic mean filter when cleaning sparse salt-and-pepper noise.
* **Verification Check:** Visually compare the degraded images and restoration outputs in your generated figure to confirm how each filter behaves.

---

## Exercise 3 — Contrast and Geometry

* **Gamma Correction:** For normalized pixel intensities in the range `[0, 1]`, setting $\gamma = 0.5$ (taking the square root) lifts midtone brightness, while $\gamma = 2$ compresses and darkens midtones.
* **Histogram & Intensity Mapping:** `imadjust` linearly stretches pixel values according to specified input/output limits, whereas `histeq` redistributes intensity levels globally to flatten the image histogram.
* **Patch Interpolation:** When upscaling the $40 \times 40$ crop, nearest-neighbor interpolation replicates adjacent samples and creates jagged, blocky steps, while bicubic interpolation computes weighted neighborhood averages for smoother transitions.
* **Verification Check:** Because the ideal contrast method balances detail preservation against unwanted artifacts, examine `03_contrast.png` carefully before selecting a preferred technique.

---

## Exercise 4 — Filter and Compare

* **Quantitative Filter Selection:** Review the measured values in `04_psnr_results.csv` to determine which filter achieves the highest PSNR separately for Gaussian noise and salt-and-pepper noise—do not rely solely on theoretical expectations.
* **Frequency-Domain Effects of Motion Blur:** Motion blur attenuates high spatial frequencies and modifies the 2D spectrum anisotropically. In the Fourier magnitude plot, high-frequency energy is reduced overall while distinct directional bands emerge.

---

## Exercise 5 — Edges

* **Effect of Canny $\sigma$:** Increasing the Gaussian smoothing parameter ($\sigma$) in the Canny detector reduces sensitivity to noise and fine surface textures, though it can also suppress genuine weak edges.
* **Pre-Smoothing & Edge Counts:** Compare the noisy Canny output with and without pre-smoothing using `05_edge_counts.csv`. The difference between the two pixel counts does not represent the exact number of false edges removed, as edges can shift position or newly appear and no manual ground-truth edge map exists.
* **Reporting Convention:** When citing the numerical change between runs, state it strictly as the **net difference in detected edge pixels**.

---

## Exercise 6 — Segment and Measure

* **Binarization & Morphological Cleanup:** Otsu's method computes an automatic global threshold from the intensity histogram. Subsequent morphological operations refine the mask: opening trims small foreground protrusions, `imfill(..., 'holes')` closes interior gaps, and `bwareaopen` removes connected foreground regions smaller than the chosen area cutoff.
* **Component Area Interpretation:** The largest measured connected component is recorded in `06_component_areas.csv`. However, if adjacent coins touch and merge into a single region, that largest area will not correspond to an individual coin.
* **Verification Check:** Inspect the labeled segmentation image to confirm whether coins are cleanly separated before identifying the largest single coin.

---

## AI Assistance Disclosure

ChatGPT was used to help organize the MATLAB source code and draft these preliminary conceptual notes. The student is responsible for executing the MATLAB script, verifying all generated plots and CSV tables, and writing accurate experiment-specific observations in the final submission.
