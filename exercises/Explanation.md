# In-Class Exercises — Image Processing Fundamentals

This folder contains six MATLAB in-class exercises covering core image processing concepts (separate from the take-home rice mini-project). The scripts use built-in sample images from MATLAB's Image Processing Toolbox (`cameraman.tif`, `pout.tif`, and `coins.png`); do not upload those source images to the repository.

---

## Repository Contents

* **`exercises.m`** — Complete MATLAB source code organized into six sections that automatically generate all comparison plots and summary CSV tables.
* **`THINK_ABOUT_ANSWERS.md`** — Preliminary conceptual notes for the reflection prompts; cross-check image-specific observations against your actual rendered outputs before submission.
* **`EXPLANATIONS_DRAFT_NOT_EXECUTED.pdf`** — Conceptual explanation draft only. **This is not the required executed `exercises.pdf`** and does not substitute for the Live Script report containing actual MATLAB outputs.
* **`results/`** — Output folder initialized with a placeholder `.txt` file (*"MATLAB will generate the exercise figures and CSV tables here when exercises.mlx is run."*). Running the script populates this directory with all PNG figures and CSV tables.
* **`exercises.mlx` & `exercises.pdf`** — Executed MATLAB Live Script and exported PDF report (not included in this unexecuted starter package; must be generated after running the code).

---

## How to Run & Reproduce (MATLAB Online)

1. **Set the Working Directory:** Open MATLAB Online and set `exercises/` as your Current Folder.
2. **Convert to Live Script:** Open `exercises.m` and use **Save As → Live Script** to save it as `exercises.mlx` (do not simply rename the file extension).
3. **Run the Full Script:** Ensure the **Image Processing Toolbox** is installed, then execute the entire Live Script so all figures and tables are saved into `results/`.
4. **Verify & Add Reflection Notes:** Inspect every plotted comparison and numeric table. Add 1–2 sentences for each *Think about* prompt directly into `exercises.mlx`, drawing on `THINK_ABOUT_ANSWERS.md` and your actual measured outputs.
5. **Save & Export PDF:** Save `exercises.mlx` with all outputs visible, then select **Export → PDF** to generate `exercises.pdf`. Review the PDF to confirm all six exercises and measured results appear properly.
6. **Commit to GitHub:** Place the `exercises/` directory inside your existing `Digital-Signal-Processing` repository as a standard folder (confirm there is no nested `.git` directory inside `exercises/`), then commit and push.

---

## Overview of the Six Exercises

1. **Pixels and Quantization (`cameraman.tif`)**
   * Inspects image dimensions and data class, then generates 4-bit (16-level), 2-bit (4-level), and 1-bit (2-level) quantized versions.
   * Compares naive every-eighth-pixel subsampling (which introduces aliasing along edges and fine textures) against antialiased resizing.
   * *Verification:* Check the saved comparison figure to see which fine details disappear first.

2. **Image Degradations**
   * Models additive Gaussian noise, non-additive salt-and-pepper impulse noise, multiplicative brightness shading (`image .* ramp`), and spatial convolution with a motion-blur kernel.
   * Evaluates median filtering versus mean filtering on sparse salt-and-pepper impulses.
   * *Verification:* Visually compare the degraded and restored images in the output plot.

3. **Contrast Enhancement and Interpolation (`pout.tif`)**
   * Compares power-law gamma transformations ($\gamma = 0.5$ to brighten midtones and $\gamma = 2$ to darken them), linear contrast stretching (`imadjust`), and histogram equalization (`histeq`).
   * Upscales a $40 \times 40$ patch to contrast blocky nearest-neighbor replication with smoother bicubic interpolation.
   * *Verification:* Inspect `03_contrast.png` for retained detail and artifacts before selecting a preferred method.

4. **Denoising Filters and Frequency Spectra**
   * Compares denoising performance across Gaussian and salt-and-pepper noise using measured metrics in `04_psnr_results.csv` rather than assumptions alone.
   * Examines how motion blur suppresses high spatial frequencies and creates directional bands in the 2D Fourier magnitude spectrum.

5. **Edge Detection**
   * Evaluates how increasing the Canny Gaussian smoothing parameter ($\sigma$) lowers noise sensitivity while potentially suppressing weak true edges.
   * Compares noisy Canny edge maps with and without pre-smoothing using `05_edge_counts.csv` (reporting any count change strictly as the **net difference in detected edge pixels**, since edges can shift or appear without a manual ground truth).

6. **Segmentation and Region Measurement (`coins.png`)**
   * Applies Otsu global thresholding followed by morphological opening, hole filling (`imfill(..., 'holes')`), and small-component removal (`bwareaopen`).
   * Measures connected component areas in `06_component_areas.csv` and checks the labeled segmentation image to verify whether touching coins merged before identifying the largest individual coin.

---

## Generated Files in `results/`

Executing `exercises.mlx` creates the following 11 files inside `results/`:

* `01_quantization_sampling.png`
* `02_degradations.png`
* `03_contrast.png`
* `03_patch_interpolation.png`
* `04_denoising_comparison.png`
* `04_spectra.png`
* `04_psnr_results.csv`
* `05_edges.png`
* `05_edge_counts.csv`
* `06_coins_segmentation.png`
* `06_component_areas.csv`

---

## Verification & AI Disclosure

* **Verification Note:** This starter distribution contains unexecuted MATLAB source code and conceptual drafts only. Figures and quantitative outcomes cannot be claimed as verified until you run `exercises.mlx` and inspect the actual outputs.
* **AI Use Disclosure:** ChatGPT assisted with structuring the MATLAB source code and drafting preliminary conceptual explanations. Independent execution in MATLAB, verification of all figures and CSV results, and final Live Script observations are completed by the student.
