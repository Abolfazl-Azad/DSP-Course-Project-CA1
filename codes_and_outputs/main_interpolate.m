clc; clear; close all;

img = imread('Flower.jpg');
if size(img, 3) == 3
    img_gray = rgb2gray(img);
else
    img_gray = img;
end
%% Q1
scales = [1.1, 1.8; 0.8, 0.3]; % ستون اول sx، ستون دوم sy

figure('Name', 'Interpolation Part 1');
subplot(2,3,1); imshow(img_gray); title('Original');

for i = 1:2
    sx = scales(i, 1);
    sy = scales(i, 2);

    out_lin = my_imresize(img_gray, sx, sy, 'bilinear');
    subplot(2,3, i*3-1); imshow(uint8(out_lin)); 
    title(['Bilinear: ', num2str(sx), 'x', num2str(sy)]);

    out_cub = my_imresize(img_gray, sx, sy, 'bicubic');
    subplot(2,3, i*3); imshow(uint8(out_cub)); 
    title(['Bicubic: ', num2str(sx), 'x', num2str(sy)]);
end

%% Q2
disp('--- Calculating RMSE ---');

sx1 = 0.8; sy1 = 0.8;
resized_lin = my_imresize(img_gray, sx1, sy1, 'bilinear');
resized_cub = my_imresize(img_gray, sx1, sy1, 'bicubic');
imwrite(uint8(resized_lin), 'resizedImage_lin.jpg');
imwrite(uint8(resized_cub), 'resizedImage_cub.jpg');

sx2 = 1/0.8; sy2 = 1/0.8;
recon_bilinear = my_imresize(resized_lin, sx2, sy2, 'bilinear');
recon_bicubic = my_imresize(resized_cub, sx2, sy2, 'bicubic');
imwrite(uint8(recon_bilinear), 'reconBilinear_lin.jpg');
imwrite(uint8(recon_bicubic), 'reconBicubic_cub.jpg');

[H, W] = size(img_gray);
recon_bilinear = recon_bilinear(1:H, 1:W);
recon_bicubic = recon_bicubic(1:H, 1:W);

rmse_lin = sqrt(mean((double(img_gray(:)) - recon_bilinear(:)).^2));
rmse_cub = sqrt(mean((double(img_gray(:)) - recon_bicubic(:)).^2));

fprintf('RMSE for Bilinear Method: %.4f\n', rmse_lin);
fprintf('RMSE for Bicubic Method: %.4f\n', rmse_cub);

if rmse_cub < rmse_lin
    disp('Result: Bicubic method performed better (Lower RMSE).');
else
    disp('Result: Bilinear method performed better.');
end

figure('Name', 'Reconstruction');
subplot(1,3,1); imshow(img_gray); title('Original');
subplot(1,3,2); imshow(uint8(recon_bilinear)); title(['Recon Bilinear (RMSE: ', num2str(rmse_lin, '%.2f'), ')']);
subplot(1,3,3); imshow(uint8(recon_bicubic)); title(['Recon Bicubic (RMSE: ', num2str(rmse_cub, '%.2f'), ')']);