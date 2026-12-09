%% Lab 10 - Low-Light Image Enhancement with a Pretrained SID Model
clear; clc; close all;
projectDir = fileparts(mfilename('fullpath'));
%% 1. Download pretrained network once
dataDir = fullfile(tempdir, 'Sony2025');
if ~exist(dataDir, 'dir'), mkdir(dataDir); end
modelFile = fullfile(dataDir, 'trainedLowLightCameraPipelineNet.mat');
if ~isfile(modelFile)
    fprintf('Downloading pretrained model...\n');
    modelURL = 'https://ssd.mathworks.com/supportfiles/vision/data/trainedLowLightCameraPipelineDlnetwork.zip';
    zipFile = fullfile(dataDir, 'trainedLowLightCameraPipelineDlnetwork.zip');
    websave(zipFile, modelURL);
    unzip(zipFile, dataDir);
end
%% 2. Load network
if ~isfile(modelFile)
    files = dir(fullfile(dataDir, '**', 'trainedLowLightCameraPipelineNet.mat'));
    if isempty(files), error('Model MAT file not found after extraction. Check the downloaded ZIP.'); end
    modelFile = fullfile(files(1).folder, files(1).name);
end
load(modelFile, 'netTrained');
%% 3. Read image
I = imread(fullfile(projectDir, 'Example_03.png'));
if size(I,3)==1, I = repmat(I,1,1,3); end
I = im2single(imresize(I,[512 512]));
%% 4. Simulate darkness and noise (teacher's settings)
darkFactor = 0.03;
I_dark = I * darkFactor;
rng(42);
I_dark_noisy = imnoise(I_dark,'gaussian',0,0.002);
%% 5. Build simulated four-channel RAW input
I_gray = rgb2gray(I_dark_noisy);
rawFake = repmat(I_gray,1,1,4);
%% 6. Prepare network input
input = dlarray(rawFake,'SSCB');
if exist('canUseGPU','file') && canUseGPU
    input = gpuArray(input);
end
%% 7. Predict
out = predict(netTrained,input);
%% 8. Convert output
out = squeeze(gather(extractdata(out)));
out = im2uint8(out);
%% 9. Improvement: contrast adjustment
enhanced = imadjust(out,stretchlim(out),[]);
%% 10. Display results
figure('Name','Lab 10 - Low-Light Enhancement','Color','w');
subplot(1,3,1); imshow(I); title('Original Image');
subplot(1,3,2); imshow(I_dark_noisy); title('Dark + Noise');
subplot(1,3,3); imshow(enhanced); title('Enhanced Image');
%% 11. Save results
imwrite(out,fullfile(projectDir,'network_output.png'));
imwrite(enhanced,fullfile(projectDir,'enhanced_result.png'));
exportgraphics(gcf,fullfile(projectDir,'comparison.png'),'Resolution',200);
fprintf('Results saved in:\n%s\n',projectDir);
