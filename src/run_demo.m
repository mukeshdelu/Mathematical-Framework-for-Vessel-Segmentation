%% A Mathematical Framework for Retinal Vessel Segmentation: Fractional Hessian-Based Curvature Analysis

clear; clc; close all;

% ---- USER INPUTS ---------------------------------------------------------
I = imread("DRIVE_Dataset_Image_39_training.tif"); % change as needed
v      = 0.878;   % fractional order
sigma  = 1.415;    % Gaussian smoothing sigma
% --------------------------------------------------------------------------

% --------------------------------------------------------------------------
% Pre-processing Step
[Gsmooth, mask] = preprocessImage(I, sigma);
% --------------------------------------------------------------------------

% --------------------------------------------------------------------------
% Blood Vessel Detection Step
apc = bvd(Gsmooth, v);   
% --------------------------------------------------------------------------

% --------------------------------------------------------------------------
% Post-processing Step
seg = postprocessVessel(apc, mask);
% --------------------------------------------------------------------------

% --------------------------------------------------------------------------
 % Result
new_image = zeros(size(seg, 1), size(seg, 2), 3, 'uint8');
new_image(seg) = 255; 

overlapImage = imfuse(I, new_image, 'blend', 'Scaling', 'joint');

figure;
sgtitle('Retinal Vessel Segmentation by Fractional Hessian-Based Curvature Analysis'); 

subplot(1,3,1);
imshow(I);
title('Original Image');

subplot(1,3,2);
imshow(seg);
title('Vessel Map');

subplot(1,3,3);
imshow(overlapImage);
title('Original + Segmentation');
