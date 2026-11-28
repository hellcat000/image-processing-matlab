# Histogram Equalization

File: `histogram_equalization.m` | Input: `pout.tif` (comes with MATLAB)

## What it does

`pout.tif` is a low-contrast image: most of its pixels are packed into a narrow range of gray levels. Histogram equalization spreads those levels across the full range 0–255, which makes the image clearer. The program does this in two ways and compares them.

## How the code works

1. **Built-in method:** `histeq(image)` equalizes the image in one step.
2. **Manual method:**
   - `imhist` counts how many pixels have each gray level (0–255).
   - **PDF** = counts / total pixels: the probability of each gray level.
   - **CDF** = `cumsum(PDF)`: the fraction of pixels at or below each level.
   - **Mapping** s = round(255 × CDF) gives the new value for every old gray level.
   - `s(double(image)+1)` applies the mapping to every pixel. The `+1` is needed because gray levels start at 0 but MATLAB indexes from 1.
3. **Comparison:** one figure shows the original, the built-in result and the manual result, each with its histogram.

## Result

Both methods stretch the histogram over the whole 0–255 range, so the contrast is much better. The histograms are not perfectly flat, because all pixels with the same gray level always move to the same new level. The two results look slightly different because `histeq` aims for a flat histogram with 64 bins by default, while the manual method uses all 256 levels.

![Histogram equalization comparison](01_histogram_comparison.png)
