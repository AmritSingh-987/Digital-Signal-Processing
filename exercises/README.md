# In-Class Exercises — Image Processing Fundamentals

This directory contains six MATLAB in-class exercises covering core digital image processing techniques (separate from the take-home rice mini-project). All exercises use built-in sample images from MATLAB's Image Processing Toolbox (`cameraman.tif`, `pout.tif`, and `coins.png`); do not upload those source images to the repository.

---

## Directory Structure (`exercises/`)

* **`README.md`** — Overview, reproduction instructions, and exercise summary for this folder.
* **`ANSWERS.md`** — Markdown conversion of the conceptual explanation draft (`EXPLANATIONS_DRAFT_NOT_EXECUTED.pdf`). Use as reference notes only; it does not replace the executed `exercises.pdf`.
* **`Explanation.md`** — Short conceptual notes and verification prompts (`THINK_ABOUT_ANSWERS.md`) to cross-check against actual MATLAB outputs.
* **`exercises.m`** — Complete MATLAB source script divided into six sections that automatically generate all comparison figures and summary CSV tables (add from the starter package after cloning locally).
* **`results/`** — Output directory initialized with a `.txt` placeholder note (*"MATLAB will generate the exercise figures and CSV tables here when exercises.mlx is run."*), populated with PNG plots and CSV tables upon execution.
* **`exercises.mlx` & `exercises.pdf`** — Executed MATLAB Live Script and exported PDF report containing all outputs and verified observations (generated after running the code in MATLAB).

---

## Workflow & Reproduction

1. **Clone Locally & Add Starter Files:** Clone `Digital-Signal-Processing` to your laptop, then copy `exercises.m` and the `results/` folder (with its `.txt` placeholder) into `exercises/`.
2. **Set Working Directory:** Open MATLAB Online and set `exercises/` as the Current Folder.
3. **Convert to Live Script:** Open `exercises.m` and select **Save As → Live Script** to save it as `exercises.mlx` (do not simply rename the file extension).
4. **Execute the Script:** Confirm the **Image Processing Toolbox** is installed, then run the entire Live Script so all plots and numeric tables are saved into `results/`.
5. **Verify & Add Reflection Notes:** Inspect every generated figure and CSV table against `ANSWERS.md` and `Explanation.md`. Add 1–2 sentences answering each *Think about* prompt directly inside `exercises.mlx` based on your measured outputs.
6. **Save & Export PDF:** Save `exercises.mlx` with all outputs visible, then choose **Export → PDF** to generate `exercises.pdf`. Review the PDF to confirm all six exercises and measured results appear properly.
7. **Commit & Push to GitHub:** Commit `exercises.m`, `exercises.mlx`, `exercises.pdf`, and the populated `results/` folder inside `exercises/` (confirming there is no nested `.git` folder) and push to GitHub.

---

## Summary of the Six Exercises

1. **Pixels and Quantization (`cameraman.tif`)**
   * Inspects image dimensions and data class, then produces 4-bit (16 levels), 2-bit (4 levels), and 1-bit (2 levels) intensity versions.
   * Compares naive every-eighth-pixel subsampling (which introduces aliasing along edges and fine textures) against antialiased resizing.
   * *Verification:* Inspect the saved comparison figure to identify which fine details disappear first.

2. **Degrade an Image**
   * Models additive Gaussian noise, non-additive salt-and-pepper impulse noise, multiplicative brightness shading (`image .* ramp`), and spatial convolution with a motion-blur kernel.
   * Compares median filtering against mean filtering on sparse salt-and-pepper impulses.
   * *Verification:* Visually compare the degraded and filtered examples in the generated figure.

3. **Contrast and Geometry (`pout.tif`)**
   * Compares gamma correction ($\gamma = 0.5$ brightening normalized midtones via square root vs. $\gamma = 2$ darkening midtones), linear contrast stretching (`imadjust`), and histogram equalization (`histeq`).
   * Enlarges a $40 \times 40$ crop to contrast blocky nearest-neighbor duplication with smoother bicubic interpolation.
   * *Verification:* Inspect `03_contrast.png` for retained detail and artifacts before selecting a preferred method.

4. **Filter and Compare**
   * Uses measured values in `04_psnr_results.csv` to identify the highest-PSNR denoising filter separately for Gaussian noise and salt-and-pepper noise rather than relying on assumptions.
   * Examines how motion blur attenuates high spatial frequencies anisotropically and produces direction-dependent bands in the 2D Fourier magnitude spectrum.

5. **Edges**
   * Evaluates how increasing Canny $\sigma$ increases Gaussian smoothing, reducing sensitivity to fine textures and noise while potentially suppressing genuine weak edges.
   * Compares noisy Canny edge maps with and without pre-smoothing using `05_edge_counts.csv`, reporting any change strictly as the **net difference in detected edge pixels** (since edges can shift or appear without a manual ground-truth edge map).

6. **Segment and Measure (`coins.png`)**
   * Applies Otsu histogram thresholding followed by morphological opening, hole filling (`imfill(..., 'holes')`), and small-component removal (`bwareaopen`).
   * Reviews `06_component_areas.csv` and inspects the labeled segmentation image to confirm whether touching coins merged before identifying an individual largest coin.

---

## Generated Outputs in `results/`

Running `exercises.mlx` saves the following 11 files in `results/`:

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

## Verification & AI Assistance Disclosure

* **Verification Note:** The initial files contain unexecuted MATLAB code and conceptual drafts only. Figures and quantitative outcomes cannot be claimed as verified until `exercises.mlx` is run and inspected in MATLAB.
* **AI Use Disclosure:** ChatGPT assisted with organizing the MATLAB source code and drafting preliminary conceptual explanations. The student is responsible for executing MATLAB, verifying all generated figures and CSV tables, and writing accurate experiment-specific observations.
