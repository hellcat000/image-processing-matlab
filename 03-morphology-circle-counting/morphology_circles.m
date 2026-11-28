clc; clear; close all;
%TASK 1
%(a)Read the image 
im1 = imread('im1_A3.png');
if size(im1,3) == 3
    im1 = rgb2gray(im1);
end
im1 = im2double(im1);
%(b)Enhance im1 into im2 using high-pass filtering
h = fspecial('laplacian', 0.2);
high_pass = imfilter(im1, h, 'replicate');
im2 = im1 - high_pass;
im2 = mat2gray(im2);
% Display original and enhanced images side by side
figure;
subplot(1,2,1);
imshow(im1);
title('Original Image im1');
subplot(1,2,2);
imshow(im2);
title('Enhanced Image im2');
%(c)Convert im2 into binary image im3 using thresholding
level = graythresh(im2);
im3 = imbinarize(im2, level);
im3 = ~im3;
%Remove edge noise and very small objects
im3 = imclearborder(im3);
im3 = bwareaopen(im3, 100);
%Display enhanced and binary images side by side
figure;
subplot(1,2,1);
imshow(im2);
title('Enhanced Image im2');
subplot(1,2,2);
imshow(im3);
title('Binary Image im3');

%(d)Morphological operations
BW = im3;
%Estimate object size using distance transform
D = bwdist(~BW);
maxRadius = double(max(D(:)));
minArea = round(0.05 * pi * maxRadius^2);
minArea = max(minArea, 100);
BW = bwareaopen(BW, minArea);
BW = imopen(BW, strel('disk', 7));
%Recompute distance transform after cleaning
D = bwdist(~BW);
%circle center markers 
hValue = round(0.08 * max(D(:)));
hValue = double(max(hValue, 3));
markers = imextendedmax(D, hValue);
markers = imdilate(markers, strel('disk', 1));
%watershed to separate touching circles
D_negative = -D;
D_modified = imimposemin(D_negative, markers | ~BW);
L = watershed(D_modified);
im4 = BW;
im4(L == 0) = 0;
%Remove tiny noise after separation
im4 = bwareaopen(im4, 100);
%Display im3 and im4 side by side
figure;
subplot(1,2,1);
imshow(im3);
title('Binary Image im3');
subplot(1,2,2);
imshow(im4);
title('Cleaned Image im4');
%(e)Connected component analysis to count circles
%Count connected white objects in im4
CC = bwconncomp(im4, 8);
%Number of circles
numCircles = CC.NumObjects;
% Print the number of circles
fprintf('Number of circles is= %d\n', numCircles);
%============================================================
%TASK 2
%(a)Read the image 
img = imread('Circle_with_Lines.png');
if size(img,3) == 3
    img = rgb2gray(img);
end
img = imbinarize(img);
if mean(img(:)) > 0.5
    img = ~img;
end
%(b)Separate circles from lines
%Extract circles using disk structuring element
%Disk SE 
se_circle = strel('disk', 10);
circle_img = imopen(img, se_circle);
%Remove small noise
circle_img = bwareaopen(circle_img, 50);
%Save circle image
imwrite(circle_img, 'circle.png');
%Extract lines directly using line structuring elements
%Empty image
line_img = false(size(img));
angles = [0 10 20 75 95 135 170];
%Length of line 
lineLength = 65;
%Extract lines
for i = 1:length(angles)
    se_line = strel('line', lineLength, angles(i));
    temp = imopen(img, se_line);
    line_img = line_img | temp;
end
% Save line image
imwrite(line_img, 'line.png');
%Display circle.png and line.png
figure;
subplot(1,2,1);
imshow(circle_img);
title('circle.png - Circles Only');
subplot(1,2,2);
imshow(line_img);
title('line.png - Lines Only');
%(c)Use three different structuring elements: disk, square, diamond
%Disk structuring element
result_disk = imopen(img, strel('disk', 10));
%Square structuring element
result_square = imopen(img, strel('square', 20));
%Diamond structuring element
result_diamond = imopen(img, strel('diamond', 10));
%Display
figure;
subplot(1,3,1);
imshow(result_disk);
title('Disk SE');
subplot(1,3,2);
imshow(result_square);
title('Square SE');
subplot(1,3,3);
imshow(result_diamond);
title('Diamond SE');