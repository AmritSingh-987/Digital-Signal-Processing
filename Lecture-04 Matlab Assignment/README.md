# MATLAB Assignment: Z-Transform and Sample Delays

## Running the Code

Open `ZTransform_SampleDelays.m` in MATLAB and click **Run**. The script generates three figures:

1. Original signal and its one-sample delay.
2. Input and output for $H(z) = 0.5 + 0.5z^{-1}$.
3. Input and output for $H(z) = 0.8 + 0.2z^{-1}$.

---

## Figures & Screenshots

After running the script in MATLAB, capture screenshots of the three figures and save them in a `screenshots/` subfolder using the filenames below:

* **Part 1 — Original and Delayed Signal**
  ![Original and Delayed Signal](screenshots/part1_original_and_delayed.png)

* **Part 2 — Moving Average Filter Output ($H(z) = 0.5 + 0.5z^{-1}$)**
  ![Average Filter Output](screenshots/part2_average_output.png)

* **Part 2 — Modified Weighted Filter Output ($H(z) = 0.8 + 0.2z^{-1}$)**
  ![Modified Filter Output](screenshots/part2_modified_output.png)

> **Note:** The images above will display automatically on GitHub once you capture the MATLAB figure screenshots and upload them to the `screenshots/` directory.

---

## Answers & Observations

### 1. Which sample does each term in $X(z)$ represent?

For $x = [1, 2, 1]$, the Z-transform is:

$$X(z) = 1 + 2z^{-1} + z^{-2}$$

* $1$ represents $x[0] = 1$.
* $2z^{-1}$ represents $x[1] = 2$.
* $z^{-2}$ represents $x[2] = 1$.

The negative exponent of $z$ indicates the discrete-time sample index $n$.

---

### 2. Z-transform of the delayed signal

Delaying the sequence by one sample produces $[0, 1, 2, 1]$, so its Z-transform is:

$$X_{\text{delayed}}(z) = z^{-1} + 2z^{-2} + z^{-3}$$

---

### 3. Why does a one-sample delay multiply $X(z)$ by $z^{-1}$?

A one-sample delay shifts every sample one position to the right. In the Z-transform, the contribution of a sample at index $n$ contains $z^{-n}$. Moving it to index $n+1$ introduces an additional factor of $z^{-1}$. Therefore, for the zero-extended signal:

$$\mathcal{Z}\{x[n-1]\} = z^{-1}X(z)$$

---

### 4. Calculate output samples and compare with MATLAB

The difference equation for the system is $y[n] = 0.5x[n] + 0.5x[n-1]$, assuming zero boundary conditions ($x[-1] = 0$ and $x[3] = 0$):

* $y[0] = 0.5(1) + 0.5(0) = 0.5$
* $y[1] = 0.5(2) + 0.5(1) = 1.5$
* $y[2] = 0.5(1) + 0.5(2) = 1.5$
* $y[3] = 0.5(0) + 0.5(1) = 0.5$

* **Expected MATLAB output:** `[0.5 1.5 1.5 0.5]` *(confirm against the MATLAB Command Window after running the script)*.

---

### 5. How does `b = [0.5 0.5]` represent $H(z)$?

In MATLAB's filter coefficient vector `b`, the first coefficient (`0.5`) multiplies the current input sample $x[n]$, and the second coefficient (`0.5`) multiplies the previous sample $x[n-1]$ (which corresponds to $z^{-1}$ in the Z-domain). Together, they represent the transfer function:

$$H(z) = 0.5 + 0.5z^{-1}$$

---

### 6. Change $H(z)$ to $0.8 + 0.2z^{-1}$

Setting `b = [0.8 0.2]` updates the difference equation to $y[n] = 0.8x[n] + 0.2x[n-1]$:

* $y[0] = 0.8(1) + 0.2(0) = 0.8$
* $y[1] = 0.8(2) + 0.2(1) = 1.8$
* $y[2] = 0.8(1) + 0.2(2) = 1.2$
* $y[3] = 0.8(0) + 0.2(1) = 0.2$

* **Expected MATLAB output:** `[0.8 1.8 1.2 0.2]`

Because the current input coefficient is increased to `0.8` while the delayed sample coefficient is reduced to `0.2`, the output tracks the current input sample much more strongly and applies less smoothing than the equal-weighted filter.
