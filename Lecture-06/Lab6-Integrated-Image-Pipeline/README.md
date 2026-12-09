# Practical 2D Digital Signal Processing: Image Denoising, Enhancement & Fourier Filtering

## Objective
This project integrates spatial denoising, intensity contrast enhancement, structural edge extraction, and two-dimensional Fourier-domain filtering into a single reproducible digital signal processing (DSP) pipeline in MATLAB. The workflow is demonstrated on `sample_image.jpg`, a photograph depicting a coffee cup and surrounding objects.

---

## Input Data & Problem Statement
The primary goal is to make underlying image structures easier to inspect visually while suppressing isolated pixel fluctuations and examining how spatial and spectral smoothing affect fine image details.

* **Image Source:** The bundled `sample_image.jpg` is a standard test image rather than an original photograph taken by the student, sourced from the `coffee` sample dataset distributed with `scikit-image`.
* **Custom Testing:** To evaluate the pipeline on a personal photograph, replace `sample_image.jpg` in the project directory with another JPEG file using the exact same filename.

---

## Processing Pipeline

1. **Grayscale Conversion & Normalization**  
   The RGB input image is converted into a single luminance channel via `rgb2gray` and cast to double-precision floating-point values scaled between `0` and `1` using `im2double`. Representing the image as a normalized 2D array simplifies subsequent numerical signal operations.

2. **Median Filtering**  
   A `3 × 3` sliding-window median filter replaces each pixel with the median intensity of its immediate neighborhood. Unlike linear averaging, this nonlinear order-statistic filter suppresses isolated impulse noise while preserving sharp intensity transitions. On clean photographs without heavy impulse noise, the visual change remains subtle.

3. **Contrast Enhancement**  
   `imadjust` linearly stretches pixel intensities from the `[0.2, 0.8]` interval to span the full `[0, 1]` dynamic range, saturating values outside those limits. This improves mid-tone visibility, though clipping extreme highlights and shadows can discard subtle tonal variations.

4. **Canny Edge Detection**  
   The Canny edge detector locates prominent spatial intensity transitions through Gaussian smoothing, gradient magnitude and direction estimation, non-maximum suppression, and hysteresis thresholding. The resulting binary edge map outlines structural contours rather than performing semantic object identification.

5. **Frequency-Domain Low-Pass Filtering**  
   The contrast-enhanced image is mapped into the 2D spatial-frequency domain using `fft2`, and `fftshift` relocates the zero-frequency (DC) component to the center of the spectrum. A circular ideal low-pass mask of radius `60` retains low spatial frequencies while eliminating higher-frequency components. Reconstructing the image via the inverse FFT yields a smoothed output; however, the abrupt spectral cutoff can introduce ringing artifacts near high-contrast boundaries. Final pixel values are clipped to `[0, 1]` for valid grayscale rendering.

---

## DSP Perspective Across Stages
* **2D Discrete Signal:** A grayscale image represents a two-dimensional discrete signal of spatial sample amplitudes.
* **Nonlinear Neighborhood Filtering:** Median filtering acts as a nonlinear local operator that rejects outlier samples without blurring sharp step edges.
* **Amplitude Remapping:** Contrast stretching applies a point-wise transformation to redistribute sample amplitudes across the available dynamic range.
* **High-Frequency Structural Response:** Edge detection isolates rapid spatial intensity gradients, which correspond to higher spatial-frequency content.
* **Spectral Transfer Function:** Fourier-domain filtering shapes the frequency content of the image by multiplying its 2D spectrum with a frequency-selective transfer mask.

---

## Discussion: Limitations & Potential Improvements

### Current Limitations
While each stage demonstrates a distinct DSP concept, applying this sequence does not universally improve every image:
* **Detail Loss:** Median filtering can erode fine textures or thin structures.
* **Dynamic Range Clipping:** Fixed-threshold contrast stretching (`[0.2, 0.8]`) can compress bright and dark regions.
* **Threshold Sensitivity:** Canny edge detection quality depends heavily on gradient threshold selection.
* **Ringing Artifacts:** An ideal circular low-pass filter introduces spatial ringing (Gibbs phenomenon) around sharp edges due to its sharp frequency transition.
* **Lack of Ground Truth:** Because `sample_image.jpg` has neither an uncorrupted reference image nor manually annotated ground-truth edges, visual inspection alone cannot establish objective gains in image quality or edge-detection accuracy.

### Proposed Improvements
* Evaluate multiple median filter kernel sizes (e.g., `3 × 3`, `5 × 5`, `7 × 7`) to examine the trade-off between noise suppression and detail retention.
* Replace global linear contrast stretching with adaptive techniques (such as CLAHE) to enhance local contrast without clipping highlights or shadows.
* Substitute the hard circular cutoff with a smooth Gaussian low-pass filter to attenuate high spatial frequencies without inducing ringing.
* Benchmark the pipeline on synthetic or reference datasets with known ground truths so objective metrics (such as PSNR, SSIM, and edge precision/recall) can be computed.

---

## Reproducibility & Execution
1. Open MATLAB (with the **Image Processing Toolbox** installed) and navigate to the repository folder containing `Lab6_image_pipeline.m` and `sample_image.jpg`.
2. Run `Lab6_image_pipeline.m`. The script automatically loads `sample_image.jpg` from its local directory and exports the spatial comparison, histogram, and frequency-domain figures to the same folder.
3. Inspect all generated figures to verify that the written observations align with the output plots before submitting the repository link.
