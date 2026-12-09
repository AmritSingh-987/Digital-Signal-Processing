# Automated Tire Stud Detection in MATLAB

## 1. Project Overview
This project applies classical image processing techniques in MATLAB to identify potential metal studs embedded in vehicle tires. By locating and counting small, high-intensity spots across the tire tread surface, the script automatically classifies whether a given tire is studded or non-studded.

---

## 2. Objective
The core objective is to build an end-to-end visual inspection pipeline capable of isolating candidate tire studs using grayscale conversion, intensity thresholding, morphological filtering, and connected-component analysis.

---

## 3. Input Dataset
The pipeline is evaluated on two sample images sourced from the provided dataset archive (rather than the original Moodle attachments):
* **`studded_tire.jpeg`** — Reference image of a winter tire fitted with metal studs.
* **`summer_tire.jpg`** — Reference image of a non-studded summer tire.

---

## 4. Processing Methodology

1. **Image Loading & Resizing**  
   Both input images are imported into MATLAB and downscaled when necessary to standardize dimensions and speed up downstream processing.

2. **Grayscale Conversion**  
   RGB color images are converted into single-channel grayscale luminance representations so surface brightness variations can be evaluated directly.

3. **Tire Region Segmentation**  
   Intensity thresholding separates the dark rubber tire body from the brighter background. Post-processing removes stray background noise and fills interior holes to produce a clean binary mask of the tire.

4. **Candidate Stud Enhancement**  
   A morphological **white top-hat transform** is applied within the tire region to accentuate small, bright circular features (potential metal studs) against the darker surrounding tread.

5. **Artifact Removal & Shape Filtering**  
   Tiny noise fragments are discarded, and the remaining bright blobs are filtered according to area and geometric shape constraints to reject non-stud markings.

6. **Component Measurement & Counting**  
   MATLAB's `regionprops()` function extracts geometric properties for each surviving connected component and counts how many candidates satisfy the stud selection rules.

7. **Tire Classification Rule**  
   A threshold-based decision rule assigns the final label:
   * **20 or more detected candidates:** `STUDDED TIRE`
   * **Fewer than 20 detected candidates:** `NON-STUDDED TIRE`  
   *(Note: This cutoff is an experimental baseline and should be calibrated against a broader set of real-world tire photographs.)*

---

## 5. Results & Output Inspection
* During execution, the script renders side-by-side visualizations showing the original tire photograph, the highlighted candidate stud detections, and the predicted classification.
* All output figures and numerical measurement logs are exported automatically to the `results/` directory.
* Because bright regions represent *candidate* detections rather than verified metallic objects, visual review of the annotated output images is required before confirming the final classification.

---

## 6. Known Limitations
* **False Positives:** Specular light reflections, wet tread surfaces, trapped stones, or bright tread markings may be misidentified as metal studs.
* **False Negatives:** Heavily worn, recessed, dirt-covered, or low-contrast studs may fall below detection thresholds and go uncounted.
* **Parameter Sensitivity:** Detection reliability depends on ambient lighting, camera resolution, viewing angle, and manually chosen morphological and intensity thresholds.

---

## 7. Conclusion
This exercise illustrates how foundational MATLAB image processing tools—spanning preprocessing, binary morphology, and connected-component labeling—can solve a practical object-detection task. Converting images to grayscale, isolating the region of interest, extracting small bright structures via top-hat filtering, and filtering components with `regionprops()` provides a transparent, interpretable baseline for automated visual inspection.

---

## 8. Running the Project
1. Verify that MATLAB is installed along with the **Image Processing Toolbox**.
2. Place `studded_tire.jpeg` and `summer_tire.jpg` in the same working directory as `tire_stud_detector.m`.
3. Open `tire_stud_detector.m` in MATLAB and click **Run**. Output figures and detection metrics will be generated and saved automatically.
