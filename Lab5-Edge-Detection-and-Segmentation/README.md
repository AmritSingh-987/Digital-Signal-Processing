# Lab 5: Edge Detection and Segmentation

## Overview

This laboratory experiment examines edge detection and fundamental region segmentation in MATLAB, linking sharp intensity transitions (high-frequency spatial components) to first-order gradient operators (Sobel, Prewitt, Canny), second-order zero-crossing detection (Laplacian of Gaussian), automatic Otsu thresholding (`graythresh`), and connected-component labeling (`bwlabel`).

---

## Section Breakdown & Results

### 1. Basic Derivative Filters (Sobel & Prewitt)
* Extracted binary edge maps from `peppers.png` using first-derivative gradient operators (`edge(I, 'Sobel')` and `edge(I, 'Prewitt')`).
* Both operators capture rapid intensity shifts along object contours and surface textures, differing slightly in their directional gradient weighting coefficients.

![Basic Derivative Filters](Figure_1.png)

### 2. Multi-Stage Canny Edge Detector
* Applied the Canny edge detector with low and high hysteresis thresholds set to `[0.05 0.2]`.
* This multi-stage pipeline integrates Gaussian pre-smoothing, gradient magnitude and orientation calculation, non-maximum suppression, and dual-threshold hysteresis tracking.

![Canny Edge Detector](Figure_2.png)

### 3. Laplacian of Gaussian (LoG)
* Detected edges using the Laplacian of Gaussian operator (`edge(I, 'log')`), which first applies Gaussian smoothing and then locates zero-crossings of the second spatial derivative.
* Generates thin, closed zero-crossing contours that are highly sensitive to local curvature and fine structural details.

![Laplacian of Gaussian](Figure_3.png)

### 4. Edge Map to Segmentation (Otsu Thresholding)
* Determined an automatic global intensity threshold via Otsu's method (`graythresh(I)`) and converted the grayscale image into a binary foreground/background mask (`imbinarize(I, level)`).
* Separates brighter foreground regions from darker background areas based on the underlying pixel intensity distribution.

![Otsu Threshold Segmentation](Figure_4.png)

### 5. Region Labeling and Visualization
* Identified connected foreground components within the binary mask `BW` using `bwlabel(BW)` and assigned each distinct region a unique pseudo-color via `label2rgb(L)`.
* Reports the total number of detected connected regions (`num`) directly in the figure title.

![Labeled Connected Regions](Figure_5.png)

---

## Reflections

### 1. Which operator produces the thinnest, cleanest edges?
The **Canny detector** generally yields the thinnest and cleanest edge maps. Its non-maximum suppression step thins broad gradient ridges down to single-pixel-wide peaks along the local gradient direction, while hysteresis thresholding discards weak, isolated noise responses and keeps genuine contours connected.

### 2. Why does Canny outperform simple gradient filters?
Basic gradient operators such as Sobel and Prewitt rely on simple differentiation paired with a single global threshold, lacking edge thinning or contour linking—which often results in thick edges, fragmented boundaries, or noise speckles. By contrast, Canny combines Gaussian noise-reduction filtering with directional non-maximum suppression for precise localization and dual-threshold hysteresis for strong signal-to-noise discrimination and continuous boundaries.

### 3. How does Otsu's method relate to histogram-based thresholding?
Otsu's method is a non-parametric, histogram-driven automatic thresholding algorithm. Evaluating the normalized intensity histogram, it tests candidate threshold levels $T$ and selects the value that maximizes between-class variance $\sigma_B^2(T)$ (equivalently minimizing within-class variance $\sigma_W^2(T)$) across foreground and background pixel classes—providing a statistically optimal split for bimodal or well-separated histograms without manual tuning.
