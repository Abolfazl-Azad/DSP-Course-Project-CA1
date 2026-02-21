% findThreshold_compare.m
% Usage:
%   findThreshold_compare('lena.png', 0.98)
% Inputs:
%   imagePath : path to grayscale image (or color; will convert)
%   SSIM_target: e.g. 0.98

function results = findThreshold_compare(imagePath, SSIM_target)
    if nargin<2, SSIM_target = 0.98; end

    % --- read and prep image ---
    I = imread(imagePath);
    I = imresize(I, [128 128]);
    if size(I,3)==3, I = rgb2gray(I); end
    I = double(I);
    orig = I;

    % --- compute full transforms ---
    Ffft = fftImageCal(orig);      % 2D FFT via your fftImageCal
    Cdct = dctImageCal(orig);      % 2D DCT via your dctImageCal

    % We'll search threshold as fraction of max(|coeff|)
    frac_low = 0;
    frac_high = 0.99;  % don't go to 1.0 (all zero)
    tol_frac = 1e-3;   % precision in fraction
    max_iters = 30;

    % Helper search function (binary search) that returns threshold fraction
    function [best_frac, best_SSIM, best_img, best_zero_pct] = search_for_transform(C, inverseFunc)
        % C : transform matrix (complex or real)
        % inverseFunc : function handle to reconstruct given thresholded C
        maxC = max(abs(C(:)));
        low = frac_low; high = frac_high;
        best_frac = low;
        best_SSIM = -inf;
        best_img = orig;
        best_zero_pct = 0;
        for it=1:max_iters
            mid = (low + high)/2;
            Thr = mid * maxC;
            Cthr = imageCompress(C, Thr);            % zeros small coeffs
            rec = inverseFunc(Cthr);                 % reconstruct (should return double image)
            % clip & round
            rec_clipped = min(max(round(real(rec)),0),255);
            s = ssimCal(uint8(orig), uint8(rec_clipped));
            zero_pct = sum(abs(C(:))<Thr)/numel(C)*100;

            if s >= SSIM_target
                % mid acceptable -> try higher threshold (more zeros)
                best_frac = mid; best_SSIM = s; best_img = rec_clipped; best_zero_pct = zero_pct;
                low = mid;  % increase threshold
            else
                % quality too low -> decrease threshold
                high = mid;
            end

            if (high - low) < tol_frac
                break;
            end
        end
    end

    % --- Search for FFT thresholds ---
    invFFT = @(Cthr) ifftImageCal(Cthr);   % expects the inverse function
    [fft_frac, fft_ssim, fft_img, fft_zero] = search_for_transform(Ffft, invFFT);

    % --- Search for DCT thresholds ---
    invDCT = @(Cthr) idctImageCal(Cthr);
    [dct_frac, dct_ssim, dct_img, dct_zero] = search_for_transform(Cdct, invDCT);

    % --- Pack results and display ---
    results.SSIM_target = SSIM_target;
    results.fft_frac = fft_frac;
    results.fft_threshold = fft_frac * max(abs(Ffft(:)));
    results.fft_SSIM = fft_ssim;
    results.fft_zero_pct = fft_zero;
    results.dct_frac = dct_frac;
    results.dct_threshold = dct_frac * max(abs(Cdct(:)));
    results.dct_SSIM = dct_ssim;
    results.dct_zero_pct = dct_zero;

    fprintf('SSIM target = %.4f\n', SSIM_target);
    fprintf('FFT:  frac=%.4f  Thr=%.4g  SSIM=%.4f  Zeroed=%.2f%%\n', ...
        results.fft_frac, results.fft_threshold, results.fft_SSIM, results.fft_zero_pct);
    fprintf('DCT:  frac=%.4f  Thr=%.4g  SSIM=%.4f  Zeroed=%.2f%%\n', ...
        results.dct_frac, results.dct_threshold, results.dct_SSIM, results.dct_zero_pct);

    % show images
    figure;
    subplot(1,3,1); imshow(uint8(orig)); title('Original');
    subplot(1,3,2); imshow(uint8(fft_img)); title(sprintf('FFT rec (SSIM=%.3f)', fft_ssim));
    subplot(1,3,3); imshow(uint8(dct_img)); title(sprintf('DCT rec (SSIM=%.3f)', dct_ssim));
end
