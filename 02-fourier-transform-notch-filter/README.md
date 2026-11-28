# Fourier Transform and Notch Filtering

File: `fourier_notch_filter.m` | Inputs: `peppers_gray.tif`, `newspaper_shot.tif`

## Task 1: The Fourier spectrum

1. `fft2` converts the image from the spatial domain (pixels) to the frequency domain.
2. The spectrum is displayed as log(1 + |F|). The magnitudes range from tiny to huge, and the log compresses them so they are all visible.
3. `fftshift` moves the zero frequency (the **DC component**) from the corner to the centre. After shifting, low frequencies are in the middle and high frequencies are towards the edges, which makes the spectrum much easier to read.
4. **DC component = 0:** the DC component is the sum of all pixel values, so it sets the average brightness of the image. Setting it to zero and rebuilding the image with `ifft2` makes the average 0, so the image becomes much darker, while edges and details stay.

![Fourier spectrum without and with shift](02_fourier_spectrum.png)
![Before and after setting the DC component to zero](02_dc_component_zero.png)

## Task 2: Removing periodic noise with a notch reject filter

The newspaper photo is printed with a regular pattern of dots (halftone). A repeating pattern shows up in the spectrum as **bright peaks** at its frequencies.

1. **Find the peaks:** `peak_offsets` lists where each peak is, measured from the centre of the spectrum.
2. **Symmetric twins:** the image is real-valued, so its spectrum is symmetric around the centre. Each peak has a twin at the opposite position, and both must be removed. The loop `for s = [1 -1]` handles both.
3. **Build the filter `H`:** it is 1 everywhere (keep) and 0 inside a small circle of radius 8 pixels around every peak (reject). `meshgrid` gives the row and column of every point, and `(rows - r).^2 + (cols - c).^2 <= radius^2` selects the points inside each circle. A circle is used instead of a single pixel because the energy of each peak spreads into neighbouring pixels.
4. **Apply the filter:** multiply the spectrum by `H`, then go back to an image with `ifftshift` and `ifft2`.
5. **Noise image:** original − filtered shows exactly what the filter removed.

Choosing the radius is a trade-off: a larger radius removes more noise but also some real image detail, and a smaller one leaves more noise.

![Spectrum with the notches](02_notch_filter.png)
![Before and after filtering](02_before_after_denoising.png)
![Removed noise](02_noise_image.png)

The notch filter in Task 2 was improved with help from Claude (AI) after the assignment was submitted.
