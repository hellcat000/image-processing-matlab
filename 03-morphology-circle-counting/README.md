# Morphology and Counting Circles

File: `morphology_circles.m` | Inputs: `im1_A3.png`, `Circle_with_Lines.png`

## Task 1: Count the circles in `im1_A3.png`

1. **Sharpen (high-pass filter):** `fspecial('laplacian')` finds edges. Subtracting the result from the image (im2 = im1 − Laplacian) sharpens it, and `mat2gray` rescales it to 0–1.
2. **Convert to binary:**
   - `graythresh` picks a threshold automatically with Otsu's method, which chooses the value that best separates dark from bright pixels. `imbinarize` applies it.
   - The circles are dark, so `~` inverts the image to make them white (objects) on black (background).
   - `imclearborder` removes objects touching the edge, and `bwareaopen(…, 100)` removes specks smaller than 100 pixels.
3. **Separate touching circles:**
   - `bwdist(~BW)` is the distance transform. Every white pixel gets its distance to the nearest black pixel, so the centre of each circle has the highest value.
   - Small fragments are removed, and `imopen` with a disk of radius 7 smooths the shapes and breaks thin connections.
   - `imextendedmax` finds one peak (marker) at the centre of each circle.
   - `watershed` splits the image between the markers. The dividing lines (`L == 0`) are set to black, which separates the touching circles.
4. **Count:** `bwconncomp(im4, 8)` counts the separate white objects using 8-connectivity. Result: **22 circles**.

![Original and enhanced](03_enhanced.png)
![Enhanced and binary](03_binary.png)
![Binary and separated](03_separated.png)
![Circle count](03_circle_count.png)

## Task 2: Separate circles from lines in `Circle_with_Lines.png`

**Opening** (`imopen`) keeps only the parts of a shape that the structuring element (SE) can fit inside.

1. **Circles:** opening with a disk of radius 10 removes the thin lines, because a disk that size cannot fit inside a line. Only the circles remain. The result is saved as `circle.png`.
2. **Lines:** opening with a line SE of length 65 keeps only long straight shapes, because the circles are too small to contain it. Lines point in different directions, so this is repeated at several angles (0°, 10°, 20°, 75°, 95°, 135°, 170°) and the results are combined with OR (`|`). The result is saved as `line.png`.
3. **Comparing SEs:** opening with a disk, a square and a diamond shows that the shapes left behind take the form of the SE: round, square or diamond.

![Circles and lines separated](03_circles_vs_lines.png)
![Disk, square and diamond SEs](03_structuring_elements.png)
