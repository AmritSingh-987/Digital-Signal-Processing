# Individual Assignment: Image Processing Fundamentals (Option C)

## 1. Selected Option & Research Question
**Option C — Edge Detector Comparison:**  
How do **Sobel filtering with prior Gaussian smoothing**, **Canny ($\sigma = 1$)**, and **Canny ($\sigma = 3$)** respond to clean and Gaussian-noise-corrupted versions of MATLAB's standard `cameraman.tif` test image?

---

## 2. Dataset, Methodology & Reproducibility
* **Test Image:** Built-in MATLAB Image Processing Toolbox grayscale sample `cameraman.tif` (not redistributed in this repository).
* **Noise Injection:** Reproducible additive white Gaussian noise with zero mean and variance `0.01`:
  ```matlab
  rng(42);
  In = imnoise(I, 'gaussian', 0, 0.01);
