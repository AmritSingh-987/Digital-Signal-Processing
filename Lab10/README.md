# Lab 10: Low-Light Image Enhancement Using a Pretrained SID Network

## 1. Overview
This project explores deep-learning-based low-light image restoration in MATLAB using a pretrained **See-in-the-Dark (SID)** convolutional neural network—eliminating the need to train a model from scratch. The enhancement pipeline is demonstrated and evaluated on the supplied assignment test image, `Example_03.png`.

---

## 2. Requirements
* **MATLAB** with both the **Image Processing Toolbox** and **Deep Learning Toolbox** installed.
* **Internet Access** during the first execution to automatically download the pretrained network weights.
* **GPU Hardware** is optional (supported for faster inference, though CPU execution works as well).

---

## 3. Input Dataset
The workflow uses the bundled reference image **`Example_03.png`** as the baseline input before synthetic low-light degradation.

<p align="center">
  <img src="Example_03.png" width="50%" alt="Original Input Image (Example_03.png)" />
  <br />
  <em>Figure 1: Baseline input image (<code>Example_03.png</code>) provided for the assignment.</em>
</p>

---

## 4. Processing Methodology
1. **Spatial Resizing & Synthetic Degradation:**  
   The source image is resized to `512 × 512` pixels, dimmed by multiplying pixel intensities by a factor of `0.03`, and corrupted with additive Gaussian noise (`variance = 0.002`) to simulate extreme low-light capture conditions.
2. **Simulated 4-Channel RAW Input:**  
   Following the assignment setup, the single-channel grayscale image is replicated across four channels to emulate a packed 4-channel RAW Bayer sensor tensor.
3. **Pretrained Network Inference:**  
   The simulated four-channel low-light tensor is fed directly into the pretrained SID model to reconstruct a denoised, properly exposed RGB output.

---

## 5. Post-Processing Enhancement
To further improve tonal separation and bring out subtle shadow details after neural network inference, dynamic-range contrast stretching was added:

```matlab
enhanced = imadjust(out, stretchlim(out), []);
