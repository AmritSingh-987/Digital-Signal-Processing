# Image Processing Fundamentals — Individual Assignment (Option C)

## 1. Selected Topic & Investigation Question
**Option C — Comparative Edge Detection Analysis:**  
How do **Sobel edge detection with prior Gaussian smoothing**, **Canny ($\sigma = 1$)**, and **Canny ($\sigma = 3$)** behave on both clean and Gaussian-noise-corrupted versions of MATLAB's standard `cameraman.tif` image?

---

## 2. Dataset, Experimental Setup & Reproducibility
* **Source Image:** Built-in MATLAB Image Processing Toolbox grayscale test image `cameraman.tif` (not redistributed in this repository).
* **Synthetic Noise Model:** Additive white Gaussian noise with zero mean and variance `0.01` applied using a fixed random seed for repeatability:

      rng(42);
      In = imnoise(I, 'gaussian', 0, 0.01);

* **Evaluated Edge Detectors:**
  * **Sobel (with $\sigma = 1$ Gaussian pre-smoothing):** `edge(imgaussfilt(image, 1), 'Sobel')`
  * **Canny ($\sigma = 1$):** `edge(image, 'Canny', [], 1)`
  * **Canny ($\sigma = 3$):** `edge(image, 'Canny', [], 3)`
* **Thresholding & Quantification:** All six binary edge maps rely on MATLAB's automatic default thresholds, and total detected edge density is measured via non-zero pixel count (`count = nnz(edgeMap)`).
* **Reference Execution Environment:** MATLAB `26.2.0.3468271 (R2026b) Update 2` with the **Image Processing Toolbox** enabled (`license('test', 'image_toolbox')` returned `1`).

---

## 3. Verified Edge-Pixel Counts & Visual Evidence
The counts reported below were transcribed directly from the executed MATLAB output in `analysis.pdf` (page 2). The accompanying `results/edge_pixel_counts.csv` stores this verified transcription rather than claiming external re-execution of the revised script.

### Edge-Pixel Count Comparison

| Detector Configuration | Clean Edge Pixels | Noisy Edge Pixels | Difference (Noisy − Clean) |
| :--- | :---: | :---: | :---: |
| **Sobel (pre-smoothed, $\sigma = 1$)** | 2,099 | 2,026 | −73 |
| **Canny ($\sigma = 1$)** | 7,816 | 18,112 | +10,296 |
| **Canny ($\sigma = 3$)** | 2,780 | 3,184 | +404 |

<p align="center">
  <img src="results/six_edge_maps_reference.png" width="90%" alt="Reference Crop of Six Edge Maps" />
  <br />
  <em>Figure 1: Cropped reference visual from the original MATLAB output (<code>results/six_edge_maps_reference.png</code>). Full-resolution figures (<code>six_edge_maps.png</code> and regional zoom views) are generated automatically when the script is rerun.</em>
</p>

---

## 4. Results Interpretation, Regional Zoom & Limitations

### Detector Behavior & Zoomed Region (`rows 80:160`, `columns 100:180`)
* **Canny ($\sigma = 1$):** When Gaussian noise is introduced, fine-scale smoothing allows many short spurious edges to appear across both textured regions and relatively uniform background areas around the photographer and camera—explaining the jump from `7,816` to `18,112` edge pixels (`+10,296`). In the cropped region (`rows 80:160`, `columns 100:180`), noise creates dense, fragmented edge segments around intricate camera parts.
* **Canny ($\sigma = 3$):** Increasing the Gaussian scale to $\sigma = 3$ strongly suppresses noise-induced detections (`3,184` noisy edge pixels, only `+404` above the clean image) while retaining the main contours of the cameraman, camera body, and tripod. Within the zoomed camera region, $\sigma = 3$ yields smoother, cleaner boundaries at the cost of attenuating or omitting finer structural details visible at $\sigma = 1$.
* **Sobel with Gaussian Pre-Smoothing ($\sigma = 1$):** Yields the lowest overall edge counts (`2,099` clean vs. `2,026` noisy, a difference of `−73`) and extracts a relatively uncluttered primary outline. However, a lower noisy pixel count does not indicate higher accuracy, as faint genuine boundaries can be missed.

### Method Selection & Limitations
* **Practical Trade-Off:** On this image, **Canny ($\sigma = 3$)** is the better choice when continuous, noise-resistant object silhouettes matter more than fine surface texture, whereas **Canny ($\sigma = 1$)** is better suited for clean images where small structural details must be preserved.
* **Study Limitations:** Total edge-pixel counts (`nnz`) cannot distinguish genuine object boundaries from noise-driven false positives; no manually labeled ground-truth edge map exists to compute precision or recall; and MATLAB's automatic threshold selection can also influence relative detector sensitivity.

---

## 5. Repository Files & Execution Workflow
1. Open the `Image-Processing-Fundamentals-Option-C` directory as your **Current Folder** in MATLAB Online (or desktop MATLAB).
2. Open `analysis.m` and select **Save As > Live Script** to save it as `analysis.mlx` (do not simply rename the file extension).
3. Click **Run All** in the Live Editor so that output files are written directly to `pwd/results/` rather than a temporary Live Editor cache directory.
4. Verify the regenerated six-panel figure (`six_edge_maps.png`), the regional comparison plot, and `results/edge_pixel_counts.csv`, comparing the new counts against the verified table above.
5. Save the executed `analysis.mlx` and use **Export > PDF** to produce an updated `analysis.pdf` for final submission.
6. Commit `analysis.mlx`, `analysis.pdf`, `README.md`, `results/`, and optionally `analysis.m` as standard files inside your existing DSP repository (avoid creating a nested Git repository).

---

## 6. AI Assistance Disclosure
ChatGPT assisted with organizing and refining the MATLAB code, transcribing the observed MATLAB outputs, and drafting the explanatory documentation. All numerical edge counts listed above come directly from the executed MATLAB PDF rather than simulated estimates, and no AI or deep-learning method is used for edge detection itself. Any regenerated figures and CSV files produced after running the updated script must be verified directly by the student.
