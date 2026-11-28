clc; clear; close all;

%TASK 1
img1 = imread('peppers_gray.tif');
%Ensure the image 2D (grayscale)
if ndims(img1) == 3
    img1 = img1(:,:,1); 
end
img1 = double(img1);
%Convert the image to double
[M1, N1] = size(img1);
%Get the size of the image, M1=rows, N1=columns
%(a)
F = fft2(img1);
%Compute the 2-D Fourier Transform of the image(converts the image from the spatial to the frequency domain)
F_shift = fftshift(F);
%Shift
%(b)
Spect = log(1 + abs(F));
%Compute the Fourier spectrum without shifting
Spect_shift = log(1 + abs(F_shift));
%Compute the Fourier spectrum WITH shifting
%Remove possible invalid values
Spect = Spect(:,:,1);
Spect_shift = Spect_shift(:,:,1);
%(c)
figure('Name','Fourier spectrum without and with shifting');
subplot(1,2,1);
imagesc(Spect);
colormap gray;
axis image off;
title('Fourier Spectrum Without Shift');
%Display the Fourier spectrum without shift.
subplot(1,2,2);
imagesc(Spect_shift);
colormap gray;
axis image off;
title('Fourier Spectrum With Shift');
%Display the Fourier spectrum with shift.
%(e)
F_dc_zero = F_shift;
%Make a copy of the shifted Fourier transform
center_row = floor(M1/2) + 1;
center_col = floor(N1/2) + 1;
%Compute the center position of the shifted spectrum.
F_dc_zero(center_row, center_col) = 0;
%Set the DC component to zero
img1_dc_zero = real(ifft2(ifftshift(F_dc_zero)));
%Reconstruct the image after making the DC component zero
%(f)
figure('Name','Before and After Making the DC Component Zero');
subplot(1,2,1);
imshow(img1, [0 255]);
title('Before Making DC Component Zero');
%Display the original image before modifying the DC component
subplot(1,2,2);
imshow(img1_dc_zero, [0 255]);
title('After Making DC Component Zero');
%Display the image after setting the DC component to zero

%TASK 2
img2 = imread('newspaper_shot.tif');
%Ensure the image 2D (grayscale)
if ndims(img2) == 3
    img2 = img2(:,:,1);
end
img2 = double(img2);
%Convert the image to double for frequency-domain processing
[M2, N2] = size(img2);
%Get the size of the image, M2=rows, N2=columns

%(a) 
F2 = fft2(img2);
%Compute Fourier transform
F2_shift = fftshift(F2);
%Shift zero frequency to center
Spec2 = log(1 + abs(F2_shift));
%Compute spectrum for visualizatio
figure('Name', 'Fourier Spectrum');
imshow(Spec2, []);
title('Fourier Spectrum of newspaper shot');
%Display the Fourier spectrum(showed periodic noise)
%(b)Design a notch reject filter
% The periodic noise appears as bright peaks in the spectrum, placed
% symmetrically around the centre. We block a small circle around each peak.
center_row2 = floor(M2/2) + 1;
center_col2 = floor(N2/2) + 1;
%Centre of the shifted spectrum (the DC component)
peak_offsets = [ 44  -39;
                 45   39;
                 89    0;
                  1   77;
                 90   78;
                 89  -78;
                134   39;
                134  -40;
                 42 -116;
                 47  116];
%Position of each noise peak measured from the centre: [rows, columns]
%Each peak has a twin at the opposite position (-rows, -columns),
%so only one peak of each pair is listed here
radius = 8;
%Radius of each notch in pixels
[cols, rows] = meshgrid(1:N2, 1:M2);
%rows(i,j) = i and cols(i,j) = j, used to measure distances in the spectrum
H = ones(M2, N2);
%Create a filter matrix initialized with ones
% 1 = keep frequency, 0 = reject frequency
for k = 1:size(peak_offsets, 1)
    for s = [1 -1]
        %s = 1 for the peak, s = -1 for its symmetric twin
        r = center_row2 + s * peak_offsets(k, 1);
        c = center_col2 + s * peak_offsets(k, 2);
        H((rows - r).^2 + (cols - c).^2 <= radius^2) = 0;
        %Set every frequency within the radius of the peak to zero
    end
end
figure('Name', 'Notch Filter');
imshow(Spec2 .* H, []);
title('Spectrum after applying the notch filter');
%Display the spectrum with the notches to check they cover the noise peaks
G2_shift = F2_shift .* H;
% Apply the filter in the frequency domain
img2_denoised = real(ifft2(ifftshift(G2_shift)));
% Convert back to the spatial domain
% (c) Display image before and after denoising
figure('Name', 'Before and After Denoising');
subplot(1,2,1);
imshow(uint8(img2));
title('Before Denoising');
% Display the original noisy image.
subplot(1,2,2);
imshow(uint8(mat2gray(img2_denoised) * 255));
title('After Denoising');
% Display the image after applying the notch reject filter.
% (d) Compute and display the noise image
noise_img = img2 - img2_denoised;
% calc the removed noise by subtraction
figure('Name', ' Noise Image');
imshow(noise_img, []);
title(' Noise Image');
% Display the removed noise pattern.
