# Lab 1: Image as a 2D Signal

## Overview

This laboratory exercise examines how digital images can be treated and manipulated as two-dimensional signals in MATLAB. The tasks cover spatial sampling, intensity quantization, histogram analysis, contrast enhancement, and gamma correction, with the goal of evaluating how each operation influences visual fidelity, luminance, contrast, and fine structural detail.

---

## 1. Loading and Grayscale Conversion

* The workflow starts by importing the standard RGB test image `peppers.png` into MATLAB, where color information is stored across three separate channels (red, green, and blue).
* Using the `rgb2gray()` function, the RGB image is transformed into a single-channel grayscale representation.
* Rather than encoding chromatic data, the resulting matrix captures pixel luminance values, preserving object boundaries and structural details as varying shades of gray.

---

## 2. Image Quantization

Quantization limits the number of discrete tonal steps used to represent pixel intensities. Three bit-depth configurations are evaluated:

* **8-bit:** 256 discrete intensity levels
* **6-bit:** 64 discrete intensity levels
* **4-bit:** 16 discrete intensity levels

Lowering the bit depth shrinks the available tonal palette. While the 8-bit version maintains smooth brightness gradients, coarser quantization (6-bit and 4-bit) flattens subtle shading and introduces abrupt tonal steps—an artifact known as **posterization**.

---

## 3. Histogram and Contrast Enhancement

* An image histogram maps how pixel intensity values are distributed across the tonal range.
* In this section, the histogram of the original grayscale image is compared against the distribution produced after contrast stretching.
* Using MATLAB's `imadjust()` function, pixel values are linearly remapped across a broader intensity span to widen the separation between dark shadows and bright highlights.
* Although stretching contrast sharpens subtle textures, overly aggressive input limits can clip values at either extreme, discarding detail in the darkest or brightest regions.

---

## 4. Gamma Correction

Unlike linear contrast stretching, gamma correction applies a nonlinear power-law curve to adjust image brightness across specific tonal ranges. Two settings are tested:

* **$\gamma = 0.6$ ($\gamma < 1$):** Expands dark intensity values, brightening the overall image and bringing out hidden details in shadow areas.
* **$\gamma = 1.6$ ($\gamma > 1$):** Compresses midtone and shadow values, darkening the image and reducing midtone luminance.

This nonlinear mapping makes gamma correction effective for tailoring perceived brightness without uniformly shifting the entire dynamic range.

---

## 5. Image Sampling and Aliasing

* Spatial sampling governs the pixel grid resolution used to capture a scene.
* Here, the grayscale image is downsampled to **10%** of its original width and height using nearest-neighbor interpolation, then scaled back up to its initial dimensions.
* Re-enlarging the heavily subsampled image produces prominent blockiness (pixelation) and permanently discards fine details.
* Furthermore, decimating high-frequency spatial patterns without prior low-pass filtering violates the **Nyquist sampling criterion**, introducing aliasing artifacts. Applying an anti-aliasing filter before downsampling helps suppress these distortions.

---

## 6. Discussion and Reflection

### 6.1 How does bit depth affect image quality?
Bit depth defines how many discrete gray levels are available per pixel. Higher bit depths preserve smooth gradients and subtle tonal transitions, whereas lower bit depths cause visible intensity banding (posterization) and erase fine shading details.

### 6.2 How does contrast stretching affect the histogram and image details?
Contrast stretching spreads clustered pixel intensities across a wider dynamic range, increasing visual separation between dark and bright features. However, any intensities falling outside the chosen input bounds get clipped to pure black or white, resulting in permanent information loss in those regions.

### 6.3 Why does aggressive downsampling cause aliasing?
Reducing the pixel count lowers the spatial sampling rate. When high-frequency textures or sharp edges exceed what the coarser grid can accurately capture, they fold into false patterns, jagged edges, and distorted textures. Subsequent nearest-neighbor upscaling simply enlarges the existing blocks and cannot reconstruct detail lost during subsampling.

---

## 7. Engineering Applications

The core 2D signal processing concepts explored in this lab support a wide range of practical domains:

* Medical image enhancement and diagnostics
* Automated industrial quality inspection
* Digital photography and camera pipelines
* Computer vision and object recognition
* Image and video compression
* Remote sensing and satellite imagery analysis

---

## 8. Conclusion

This lab illustrates how fundamental signal processing techniques govern digital image representation. Quantization dictates tonal precision, contrast stretching redistributes dynamic range, gamma correction provides nonlinear luminance control, and spatial sampling determines geometric resolution. Balancing these parameters is essential when designing imaging pipelines that optimize visual quality alongside storage and computational efficiency.
