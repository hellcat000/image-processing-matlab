# Image Processing in MATLAB

Three MATLAB programs I wrote for **CSC 478: Digital Image Processing and Analysis** at King Saud University (2025–26). Each folder has the code, its results, and a README explaining how the code works.

| Folder | Topic | Main techniques |
|---|---|---|
| [01-histogram-equalization](01-histogram-equalization) | Contrast enhancement | Histogram, PDF, CDF, `histeq` |
| [02-fourier-transform-notch-filter](02-fourier-transform-notch-filter) | Frequency-domain filtering | `fft2`, `fftshift`, DC component, notch reject filter |
| [03-morphology-circle-counting](03-morphology-circle-counting) | Segmentation and counting | Laplacian sharpening, Otsu threshold, distance transform, watershed, structuring elements |

## How to run

1. You need MATLAB with the **Image Processing Toolbox**.
2. Put the input image in the same folder as the script.
3. Open the script in MATLAB and click **Run**.

`pout.tif` comes with the Image Processing Toolbox. The course provided the other input images (`peppers_gray.tif`, `newspaper_shot.tif`, `im1_A3.png`, `Circle_with_Lines.png`), so they are not included here.

## Author

Lenah Alarifi, Computer Science, King Saud University
