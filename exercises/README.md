# In-Class Exercises: Image Processing Fundamentals

This directory contains six hands-on MATLAB exercises exploring core digital image processing techniques (separate from the take-home rice mini-project). All tasks rely on built-in sample datasets from MATLAB's Image Processing Toolbox (`cameraman.tif`, `pout.tif`, and `coins.png`). Do not commit or upload those standard source images to the repository.

## Project Files

* **`exercises.m`** — Complete MATLAB source script divided into six sections that automatically generate all comparison figures and numerical summary tables.
* **`THINK_ABOUT_ANSWERS.md`** — Draft conceptual notes for the reflection questions; cross-check visual observations against your actual rendered plots before finalizing.
* **`results/`** — Output directory created automatically when executing the script, storing all generated PNG figures and CSV data tables.
* **`exercises.mlx` & `exercises.pdf`** — Executed MATLAB Live Script and exported PDF report (not included in the initial unexecuted source package; must be generated locally after running the code).

## Workflow & Reproduction (MATLAB Online)

1. **Set Working Directory:** Open MATLAB Online and set `exercises/` as your current folder.
2. **Convert to Live Script:** Open `exercises.m` and select **Save As → Live Script** to create `exercises.mlx` (avoid manually renaming the file extension).
3. **Execute Script:** Confirm the **Image Processing Toolbox** is available, then run the full Live Script so all plots and metrics are saved into `results/`.
4. **Verify & Annotate:** Inspect every generated figure and table against `THINK_ABOUT_ANSWERS.md`. Insert 1–2 sentences answering each *Think about* prompt directly into `exercises.mlx` based on your measured outputs.
5. **Save & Export PDF:** Save `exercises.mlx` with all outputs intact, then choose **Export → PDF** to create `exercises.pdf`. Review the PDF to ensure all six exercises and numerical results are clearly visible.
6. **Commit to GitHub:** Add the `exercises/` directory into your local `Digital-Signal-Processing` repository as a standard folder (verify there is no nested `.git` folder inside `exercises/`) and push your changes.

## Generated Outputs (`results/`)

Running the Live Script produces the following 11 files inside `results/`:

* **Exercise 1 (Sampling & Quantization):** `01_quantization_sampling.png`
* **Exercise 2 (Image Degradations):** `02_degradations.png`
* **Exercise 3 (Contrast & Interpolation):** `03_contrast.png`, `03_patch_interpolation.png`
* **Exercise 4 (Denoising & Frequency Spectra):** `04_denoising_comparison.png`, `04_spectra.png`, `04_psnr_results.csv`
* **Exercise 5 (Edge Detection):** `05_edges.png`, `05_edge_counts.csv`
* **Exercise 6 (Segmentation & Region Analysis):** `06_coins_segmentation.png`, `06_component_areas.csv`

## Verification & AI Disclosure

* **Verification Status:** The starter package provides unexecuted MATLAB code and preliminary notes only. Figures and quantitative metrics cannot be treated as verified until you execute the Live Script and inspect the outputs yourself.
* **AI Use Disclosure:** ChatGPT was used to assist with organizing the MATLAB source code and drafting initial conceptual explanations. Independent execution, visual verification, and final Live Script completion are performed by the student.
