# Lab 2: 2D Convolution & FIR Filters (Blur, Sharpen, Edges)

## Overview

This laboratory investigates two-dimensional spatial filtering in MATLAB (`lab2.m`), covering discrete impulse responses, separable Finite Impulse Response (FIR) smoothing, unsharp masking, gradient and Laplacian edge detection, correlation versus convolution, and border padding strategies.

---

## Section Breakdown & Results

### 1. Delta Image & Impulse Response
* Created a $101 \times 101$ discrete unit impulse $\delta[m,n]$ positioned at center coordinates `(51, 51)` and convolved it with a $3 \times 3$ box averaging kernel (`ones(3,3)/9`) via `conv2(..., 'same')`.
* The output directly reveals the filter's spatial impulse response $h[m,n]$ as a $3 \times 3$ central square where every entry equals $1/9$ ($\approx 0.1111$).

![Figure 1](Figure_1.png)
![Figure 2](Figure_2.png)

### 2. Low-Pass Filtering: Box vs. Gaussian & Separability
* Evaluated spatial smoothing across three low-pass kernels: a $3 \times 3$ box filter ($1/9$), a $7 \times 7$ box filter ($1/49$), and a $7 \times 7$ separable 2D Gaussian filter (`h_gauss = g1d' * g1d`, `sigma = 1.2`) using `'replicate'` boundary padding.
* Increasing kernel dimensions produces stronger blurring, whereas the separable Gaussian kernel achieves a smooth intensity fall-off without the abrupt edges of a uniform rectangular box window.

![Figure 3](Figure_3.png)
![Figure 4](Figure_4.png)

### 3. Unsharp Masking (Image Sharpening)
* Generated a blurred baseline (`I_blur`), isolated high-frequency edge detail using `mask = I - I_blur`, and added the scaled detail back via `I + gain * mask` (`gain = 1.0`), clamping final pixel values to `[0, 1]`.
* Reinforcing high-frequency components noticeably sharpens object boundaries and fine surface textures compared to the original and low-pass filtered images.

![Figure 5](Figure_5.png)
![Figure 6](Figure_6.png)

### 4. Edge Detection: Sobel & Laplacian Operators
* Extracted first-order horizontal and vertical spatial derivatives ($G_x, G_y$) with Sobel kernels and combined them into overall gradient magnitude using `hypot(Gx, Gy)`.
* Computed second-order derivative edge responses using `fspecial('laplacian', 0.2)`.

![Figure 7](Figure_7.png)
![Figure 8](Figure_8.png)

### 5. Correlation vs. Convolution (Kernel Flip)
* Tested `conv2(I, h_box3, 'same')` against `imfilter(I, h_box3, 'conv', 'same')` and verified their maximum element-wise difference with `max(abs(C1(:) - C2(:)))`.
* Because `h_box3` is spatially symmetric, rotating the kernel by $180^\circ$ for true convolution produces the same output as spatial correlation (up to floating-point precision).

![Figure 9](Figure_9.png)
![Figure 10](Figure_10.png)

### 6. Boundary Handling Modes
* Filtered image `I` with `h_box7` using `'replicate'`, `'symmetric'`, and `'circular'` boundary padding options.
* Each mode extrapolates out-of-bounds pixels along image margins and corners differently, changing border continuity and wrap-around behavior.

![Figure 11](Figure_11.png)
![Figure 12](Figure_12.png)

---

## Reflections

### 1. Why is a Gaussian filter preferred over a large box low-pass filter?
A large box filter has sharp spatial cutoffs that produce a sinc-like frequency response with prominent side lobes and sign reversals, which can introduce ringing artifacts or blocky blur. By contrast, a Gaussian filter has a smooth bell-shaped curve in both spatial and frequency domains with strictly non-negative weights, resulting in cleaner, more natural smoothing.

### 2. What does separability do for computational cost?
Decomposing a separable $M \times N$ 2D filter into two consecutive 1D passes reduces per-pixel multiply-accumulate operations from $M \cdot N$ to $M + N$ (reducing complexity from $O(K^2)$ to $O(2K)$ for a $K \times K$ kernel). For a $7 \times 7$ kernel, operations per pixel decrease from $49$ to $14$—a $3.5\times$ reduction in computation.

### 3. How do boundary modes change image corners and edges?
At image borders and corners, filter kernels extend past the edges of the pixel matrix and handle exterior samples differently:
* **`'replicate'`:** Repeats outermost edge and corner pixel values outward, preventing dark zero-padding borders while smearing border intensities along the margin.
* **`'symmetric'`:** Mirrors interior pixel values across the boundary, preserving smooth continuity across edges and corners.
* **`'circular'`:** Wraps pixels periodically from the opposite side of the image, which can create artificial intensity jumps or streaks near borders and corners when opposite sides have different brightness levels.
