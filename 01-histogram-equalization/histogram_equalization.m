%reads the image 
image = imread('pout.tif');
%Task1(a) using the built-in MATLAB function (histeq).
imageH = histeq(image);
%Task1(b) using the manual method.
[counts,binLocations] = imhist(image); %computing the histogram
pdf = counts / sum(counts); %probability distribution function (PDF)
cdf = cumsum(pdf); %cumulative distribution function (CDF)
s = round((256-1)*cdf); %transformation function s = (L-1)*cdf
imageManualH = uint8(s(double(image)+1)); %apply mapping to image
%Task2 
%create figure
figure('Color','w');
%display images
subplot(2,3,1),imshow(image),title('Original Image');
subplot(2,3,2),imshow(imageH),title('Built-in (histeq)');
subplot(2,3,3),imshow(imageManualH),title('Manual Method');
%show histograms
subplot(2,3,4),imhist(image),title('Original Histogram');
subplot(2,3,5),imhist(imageH),title('Built-in Histogram');
subplot(2,3,6),imhist(imageManualH),title('Manual Histogram');
%title
sgtitle('Comparison of Global Histogram Equalization Methods');