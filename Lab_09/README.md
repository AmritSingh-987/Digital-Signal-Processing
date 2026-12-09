# Automated Tire Stud Detection in MATLAB

## 1. Project Overview
This project implements an automated digital image processing pipeline in MATLAB to detect, analyze, and count candidate metal studs embedded in vehicle tire tread surfaces. By detecting and quantifying localized high-intensity features, the program determines whether a tire is **STUDDED** or **NON-STUDDED**.

---

## 2. Objective
The primary goal is to isolate candidate metal studs using classical computer vision and 2D signal processing techniques—specifically grayscale conversion, morphological white top-hat filtering, intensity thresholding, and connected-component analysis—to classify tires based on candidate stud density.

---

## 3. Input Dataset
The project evaluates two reference images from the dataset archive:
* **`studded_tire.jpeg`** — Winter tire containing embedded metallic traction studs.
* **`summer_tire.jpg`** — Standard non-studded tire with clean rubber tread patterns.

### Tire Input Reference
<p align="center">
  <img src="studded_tire.jpeg" width="45%" alt="Studded Tire Input" />
  <img src="summer_tire.jpg" width="45%" alt="Summer Tire Input" />
  <br />
  <em>Figure 1: Input images — studded_tire.jpeg (left) vs. summer_tire.jpg (right).</em>
</p>

---

## 4. Processing Methodology
The algorithm analyzes images through a systematic 2D signal processing pipeline:

1. **Load & Downscale**: Import images and normalize dimensions for efficient processing.
2. **Grayscale Conversion**: Transform RGB values into a single luminance channel.
3. **Tire Region Masking**: Separate the dark tire from the background using thresholding and morphological hole-filling.
4. **White Top-Hat Transformation**: Highlight small, bright, localized circular features (candidates) while suppressing dark surrounding rubber.
5. **Morphological Cleaning**: Filter out small noise artifacts and validate candidate shapes.
6. **Connected-Component Counting**: Use `regionprops()` to count valid candidate studs.

### Morphological Processing Sequence
<p align="center">
  <img src="studded_tire_masks.png" width="95%" alt="Studded Tire Morphological Masks" />
  <br />
  <em>Figure 2: Morphological mask processing sequence for studded_tire.jpeg (Grayscale, Top-Hat Filter, Thresholded Binary, and Morphological Filtering).</em>
</p>

<p align="center">
  <img src="summer_tire_masks.png" width="95%" alt="Summer Tire Morphological Masks" />
  <br />
  <em>Figure 3: Morphological processing steps for summer_tire.jpg showing minimal noise response.</em>
</p>

---

## 5. Candidate Detection & Classification Results
Candidates matching the size and shape criteria of metallic studs are extracted and overlaid with visual markers.

<p align="center">
  <img src="studded_tire_detection.png" width="60%" alt="Final Stud Detection Overlay" />
  <br />
  <em>Figure 4: Detected stud candidates overlaid on studded_tire.jpeg (42 studs identified — Classified: STUDDED TIRE).</em>
</p>

### Classification Summary Table

| Input Image File | Detected Candidates | Decision Threshold | Predicted Label | Result |
| :--- | :---: | :---: | :---: | :---: |
| **`studded_tire.jpeg`** | **42** | $\ge 20$ candidates | **STUDDED TIRE** | Confirmed |
| **`summer_tire.jpg`** | **3** | $\ge 20$ candidates | **NON-STUDDED TIRE** | Confirmed |

*Numerical results and detection counts are automatically logged to `detection_results.csv`.*

---

## 6. Limitations & Considerations
* **Specular Reflections**: Wet tread, water droplets, or highly reflective rubber edges can generate false positives.
* **Environmental Noise**: Stones, debris, or salt residue trapped in the tread can occasionally mimic stud geometry.
* **Illumination & Contrast**: Fixed binarization thresholds depend on consistent ambient lighting conditions.

---

## 7. Conclusions
The combination of a morphological white top-hat filter and connected-component labeling proves to be an effective and computationally lightweight approach for automated visual inspection of tires. The empirical classification threshold of 20 candidates cleanly distinguishes studded winter tires from standard summer tires.

---

## 8. Running the Project
1. Open MATLAB with
