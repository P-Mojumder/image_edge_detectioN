clc;
clear;
close all;

% Read image
img = imread('image.jpg');

% Convert to grayscale if image is RGB
if size(img, 3) == 3
    grayImg = rgb2gray(img);
else
    grayImg = img;
end

% Apply edge detection methods
sobelEdge = edge(grayImg, 'sobel');
prewittEdge = edge(grayImg, 'prewitt');
cannyEdge = edge(grayImg, 'canny');

% Display results
figure;

subplot(2,2,1);
imshow(grayImg);
title('Original Grayscale Image');

subplot(2,2,2);
imshow(sobelEdge);
title('Sobel Edge Detection');

subplot(2,2,3);
imshow(prewittEdge);
title('Prewitt Edge Detection');

subplot(2,2,4);
imshow(cannyEdge);
title('Canny Edge Detection');