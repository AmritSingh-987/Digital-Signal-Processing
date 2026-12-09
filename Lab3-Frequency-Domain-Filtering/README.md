# Lab 3 – Frequency-Domain Filtering with `fft2`

* **Course:** Mathematical Algorithms (DSP) — Image Processing Labs
* **Submission:** GitHub URL only
* **Deadline:** 29 November 2026, 23:00 (as stated in the assignment)

## Objective

Explore two-dimensional image filtering in the frequency domain using `fft2`, `fftshift`, frequency-domain masks, and `ifft2`. Compare ideal and Gaussian low-pass filtering, demonstrate Gaussian high-pass filtering, and validate the convolution theorem using matched spatial and FFT kernels.

---

## Repository Files

    Lab3-Frequency-Domain-Filtering/
    ├── Lab3_fft2_filtering.m
    ├── README.md
    ├── 01_log_magnitude_spectrum.png        # generated in MATLAB
    ├── 02_lowpass_masks.png                 # generated in MATLAB
    ├── 03_lowpass_comparison.png            # generated in MATLAB
    ├── 04_highpass_comparison.png           # generated in MATLAB
    ├── 05_spatial_vs_frequency.png          # generated in MATLAB
    └── lab3_measurements.txt                # generated in MATLAB

---

## How to Run

1. Upload `Lab3_fft2_filtering.m` to MATLAB Online or open it locally in MATLAB Desktop.
2. Ensure MATLAB has the **Image Processing Toolbox** installed (`imshow`, `imfilter`, `fspecial`, `psf2otf`).
3. Execute the entire script. It loads MATLAB's built-in `peppers.png` when available, or falls back to `cameraman.tif`.
4. Inspect every exported PNG plot and read the numerical results in `lab3_measurements.txt`.
5. Commit and push all generated files inside this project directory to GitHub.

---

## 1. Log-Magnitude Spectrum

* `fft2` calculates the 2D Discrete Fourier Transform (DFT) of the input image.
* `fftshift` relocates the zero-frequency (DC) term from the array corner to the center of the displayed spectrum.
* Applying `log(1 + abs(...))` compresses the dynamic range so weaker high-frequency components stand out clearly.

![Log-Magnitude Spectrum](01_log_magnitude_spectrum.png)

**My observation after running MATLAB:** [Describe where the strongest parts of the spectrum appear and what details you see.]

---

## 2. Low-Pass Masks and Results

* The **ideal low-pass mask** retains spatial frequencies inside a circular cutoff radius of **40 frequency bins** and abruptly discards everything outside.
* The **Gaussian frequency-domain mask** uses $\sigma = 20$ frequency bins and attenuates higher frequencies smoothly.

![Low-Pass Masks](02_lowpass_masks.png)
![Low-Pass Comparison](03_lowpass_comparison.png)

**My observation after running MATLAB:** [Compare sharpness, blur, and any bright/dark ringing near strong edges.]

### Why can ideal low-pass filtering cause ringing?
An abrupt circular step cutoff in the frequency domain transforms into an oscillatory, spatially wide impulse response. Near image borders and sharp intensity transitions, this response creates overshoot and undershoot (Gibbs-like ringing artifacts). Because a Gaussian filter transitions smoothly in frequency without sharp discontinuities, ringing is substantially reduced.

---

## 3. Gaussian High-Pass Filter

* The complementary high-pass filter $H_{\text{HP}} = 1 - H_{\text{LP}}$ accentuates higher spatial frequencies including edges and fine surface textures.
* Because the raw high-pass output can contain negative intensities, `mat2gray` is applied solely to map the signed matrix onto a visible grayscale range for display.

![High-Pass Comparison](04_highpass_comparison.png)

**My observation after running MATLAB:** [Describe the edges or fine details that became prominent.]

---

## 4. Spatial versus Frequency-Domain Gaussian Filtering

* The starter comparison pairs two different Gaussian filters: a $7 \times 7$ spatial Gaussian ($\sigma = 1.2$ pixels) and a frequency-domain Gaussian ($\sigma = 20$ frequency bins). Their resulting images are not expected to match closely just because both use Gaussian profiles; moreover, default `'replicate'` spatial padding differs from the implicit periodic boundary wrap-around of the DFT.
* To conduct an exact **convolution-theorem verification**, the script applies the identical $7 \times 7$ Gaussian kernel via:
  * `imfilter(..., 'circular', 'conv')` in the spatial domain;
  * `fft2(I) .* psf2otf(kernel, size(I))`, followed by `ifft2`, in the frequency domain.
* Under matched circular boundaries, both implementations should agree down to floating-point precision. Verify the measured maximum difference and RMSE in `lab3_measurements.txt`.

![Spatial vs Frequency Filtering](05_spatial_vs_frequency.png)

* **Measured max absolute difference:** [Copy from lab3_measurements.txt]
* **Measured RMSE:** [Copy from lab3_measurements.txt]

**My observation after running MATLAB:** [Compare the first two images and the difference image.]

---

## 5. Reflection Questions

1. **Why does ideal LP cause ringing?**  
   The sharp cutoff in frequency yields a spatial impulse response with oscillatory sidelobes, producing overshoot and undershoot near strong intensity transitions. Gradual Gaussian attenuation suppresses these sidelobes and minimizes ringing.

2. **What does `fftshift` do visually?**  
   It swaps quadrants of the Fourier spectrum so the zero-frequency (DC) component sits in the middle, placing low spatial frequencies near the center and higher frequencies toward the outer edges without altering or creating any frequency information.

3. **When is frequency-domain filtering computationally preferable?**  
   It is advantageous for large convolution kernels, repeated filtering operations where filter transforms can be precomputed, and filters defined directly in frequency coordinates. For small kernels (such as $3 \times 3$ or $7 \times 7$), direct or separable spatial filtering is typically faster and simpler because forward and inverse FFTs carry computational overhead. Boundary padding behavior must also be accounted for in any speed or accuracy comparison.

---

## 6. Lab Environment and Verification

* **MATLAB version:** [Copy from your MATLAB installation]
* **Image Processing Toolbox:** [Confirm available]
* **Source image:** [Copy from lab3_measurements.txt]
* **Saved figures checked:** [List the figures you opened]
* **Numerical verification:** [Copy the matched-kernel max difference and RMSE]
