function runProject(imagePath, ThrFFT, ThrDCT)
img = imread(imagePath);

img = imresize(img, [128 128]);

if size(img,3)==3, img = rgb2gray(img); end

img = double(img);
F = fftImageCal(img);
Fthr = imageCompress(F, ThrFFT);
imgFFT = ifftImageCal(Fthr);
ssimFFT = ssimCal(img, imgFFT);
D = dctImageCal(img);
Dthr = imageCompress(D, ThrDCT);
imgDCT = idctImageCal(Dthr);
ssimDCT = ssimCal(img, imgDCT);
figure;
subplot(1,3,1); imshow(uint8(img));
title('Original');
subplot(1,3,2); imshow(uint8(imgFFT));
title(['FFT SSIM=', num2str(ssimFFT)]);
subplot(1,3,3); imshow(uint8(imgDCT));
title(['DCT SSIM=', num2str(ssimDCT)]);
fftZero = sum(abs(F(:))<ThrFFT)/numel(F)*100;
dctZero = sum(abs(D(:))<ThrDCT)/numel(D)*100;
fprintf('FFT zeroed: %.2f%%\n', fftZero);
fprintf('DCT zeroed: %.2f%%\n', dctZero);
end