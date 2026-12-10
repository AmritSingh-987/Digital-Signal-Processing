# Lab 7: Image Denoising — Classical Spatial Filters vs. Pretrained DnCNN

## Objective
This laboratory exercise evaluates grayscale image denoising under additive white Gaussian noise (AWGN). By retaining the clean ground-truth image, reconstructed outputs can be benchmarked quantitatively using **Mean-Square Error (MSE)**, **Peak Signal-to-Noise Ratio (PSNR)**, and **Structural Similarity Index (SSIM)**. The experiment compares four classical spatial and adaptive filters—including a `5 × 5` adaptive Wiener filter—against a pretrained **DnCNN** deep-learning model when supported by the MATLAB environment.

---

## Dataset & Experimental Setup
* **Test Image (`camera_image.png`):** A grayscale sample image sourced from `scikit-image`, bundled directly in the project directory so the script runs reliably without depending on MATLAB's built-in `cameraman.tif` path. The image is converted to double-precision floating-point format prior to processing.
* **Noise Configuration:** Synthetic Gaussian noise is injected with a standard deviation of $\sigma = 0.04$ (variance $\sigma^2 = 0.0016$) using a fixed random seed (`7`). Applying an identical noisy input across every method guarantees a controlled, apples-to-apples numerical comparison.

---

## Denoising Methods Evaluated

1. **Mean Filtering (`3 × 3`)**  
   Replaces each pixel with the arithmetic average of its `3 × 3` neighborhood. While it attenuates random pixel fluctuations, uniform averaging tends to blur sharp edges and fine textures.

2. **Median Filtering (`3 × 3`)**  
   Assigns each pixel the median value of its surrounding `3 × 3` window. Although nonlinear median filtering excels at removing impulsive (salt-and-pepper) noise, its effectiveness on Gaussian noise is assessed strictly through empirical metrics rather than assumption.

3. **Gaussian Blur**  
   Smooths the image using a weighted neighborhood average where weights decay with spatial distance from the center pixel. This suppresses high-frequency noise components but can soften fine structural boundaries.

4. **Adaptive Wiener Filtering (`5 × 5`)**  
   Estimates local neighborhood mean and variance within a `5 × 5` window to adaptively scale smoothing strength—applying heavier noise suppression in uniform, low-variance regions while preserving edges and detail in high-variance areas.

5. **Pretrained DnCNN**  
   A convolutional neural network trained specifically for image denoising, loaded in MATLAB via `denoisingNetwork` and executed using `denoiseImage`. This stage requires the corresponding MathWorks toolbox and pretrained network support package. If unavailable, the script logs the exact diagnostic message and omits any fabricated output or placeholder metrics.

---

## Image Quality Evaluation
Every denoised output is benchmarked against the same noise-free reference image using three objective metrics saved to `results/quality_metrics.csv`:

* **MSE (Mean-Square Error):** Average squared intensity difference between the reconstructed and original pixels (*lower is better*).
* **PSNR (Peak Signal-to-Noise Ratio):** Logarithmic decibel ratio derived from peak pixel intensity and reconstruction error (*higher is better*).
* **SSIM (Structural Similarity Index):** Perceptual metric capturing local luminance, contrast, and structural alignment, where `1.0` denotes an exact match (*higher is better*).

Final method rankings are determined from the measured CSV values rather than visual smoothness alone, since overly smoothed reconstructions often sacrifice meaningful image detail.

---

## Results & Experiment-Specific Findings
Adding Gaussian noise introduces fine, spatially random grain across the image. Local smoothing filters reduce this variance to differing degrees at the risk of blurring fine features, whereas the adaptive Wiener filter modulates smoothing based on local structure. While DnCNN is designed to retain sharp textures during denoising, its actual advantage must be verified directly from the generated comparison plots and recorded metrics.

* **Best Measured Method:** *[Check `results/quality_metrics.csv` — identify the method achieving the lowest MSE and highest PSNR/SSIM, or discuss the metric trade-off if they disagree]*
* **DnCNN Execution Status:** *[Check `results/run_summary.txt` — note whether DnCNN ran successfully or if pretrained model support files need to be installed]*

---

## Limitations & Potential Improvements

### Limitations
* Evaluating a single test image with one synthetic Gaussian noise realization ($\sigma = 0.04$, seed `7`) does not prove that a single filter dominates across all image types, textures, or noise distributions.
* Performance varies with noise variance, kernel sizing, local image content, and neural network training conditions.

### Suggested Improvements
* Benchmark all methods across a diverse suite of test images containing varied textures and edge densities.
* Sweep multiple noise levels ($\sigma$) and random seeds to assess statistical consistency.
* Measure execution time per method alongside image quality metrics, and inspect zoomed-in detail crops at identical intensity scales.

---

## Running the Project
1. Place `camera_image.png` in the same folder as `Lab7_traditional_vs_dncnn.m`.
2. Open `Lab7_traditional_vs_dncnn.m` in MATLAB and click **Run** (requires **Image Processing Toolbox** for classical filtering; **Deep Learning Toolbox** and pretrained network support for DnCNN).
3. Inspect the saved visual comparisons, `results/quality_metrics.csv`, and `results/run_summary.txt` in the `results/` subfolder before finalizing your repository notes.

---

## Conclusion
Classical spatial filters offer straightforward, interpretable noise suppression but routinely trade fine edge detail for smoothness. Adaptive Wiener filtering improves upon uniform smoothing by tailoring its response to local image variance, while learned models such as DnCNN require identical test inputs and reference metrics for a fair comparison. Ultimately, selecting an effective denoising method requires pairing visual inspection with objective quantitative measurements.
