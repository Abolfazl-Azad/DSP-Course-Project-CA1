function F = fftImageCal(img)
    img = double(img);
    [M,N] = size(img);

    % 1D DFT on rows
    F_row = zeros(M,N);
    n = 0:N-1;
    for m = 1:M
        x = img(m,:);
        for k = 0:N-1
            F_row(m,k+1) = sum(x .* exp(-1j*2*pi*k*n/N));
        end
    end

    % 1D DFT on columns
    F = zeros(M,N);
    m = 0:M-1;
    for ncol = 1:N
        x = F_row(:,ncol).';
        for u = 0:M-1
            F(u+1,ncol) = sum(x .* exp(-1j*2*pi*u*m/M));
        end
    end
end

function imgRec = ifftImageCal(F)
    [M,N] = size(F);

    % inverse DFT rows
    f_row = zeros(M,N);
    k = 0:N-1;
    for m = 1:M
        X = F(m,:);
        for n = 0:N-1
            f_row(m,n+1) = sum(X .* exp(1j*2*pi*n*k/N))/N;
        end
    end

    % inverse DFT columns
    imgRec = zeros(M,N);
    u = 0:M-1;
    for ncol = 1:N
        X = f_row(:,ncol).';
        for m = 0:M-1
            imgRec(m+1,ncol) = sum(X .* exp(1j*2*pi*m*u/M))/M;
        end
    end

    imgRec = real(imgRec);
end

function D = dctImageCal(img)
    img = double(img);
    [M,N] = size(img);

    % 1D DCT rows
    D_row = zeros(M,N);
    for m = 1:M
        x = img(m,:);
        for k = 0:N-1
            alpha = sqrt(1/N) * (k==0) + sqrt(2/N) * (k>0);
            D_row(m,k+1) = alpha * sum(x .* cos(pi*( (0:N-1)+0.5 )*k/N));
        end
    end

    % 1D DCT columns
    D = zeros(M,N);
    for ncol = 1:N
        x = D_row(:,ncol).';
        for k = 0:M-1
            alpha = sqrt(1/M) * (k==0) + sqrt(2/M) * (k>0);
            D(k+1,ncol) = alpha * sum(x .* cos(pi*( (0:M-1)+0.5 )*k/M));
        end
    end
end

function imgRec = idctImageCal(D)
    [M,N] = size(D);

    % inverse DCT on rows
    rowRec = zeros(M,N);
    for m = 1:M
        X = D(m,:);
        for n = 0:N-1
            s = 0;
            for k = 0:N-1
                alpha = sqrt(1/N) * (k==0) + sqrt(2/N) * (k>0);
                s = s + alpha * X(k+1) * cos(pi*((n+0.5)*k)/N);
            end
            rowRec(m,n+1) = s;
        end
    end

    % inverse DCT on columns
    imgRec = zeros(M,N);
    for ncol = 1:N
        X = rowRec(:,ncol).';
        for m = 0:M-1
            s = 0;
            for k = 0:M-1
                alpha = sqrt(1/M) * (k==0) + sqrt(2/M) * (k>0);
                s = s + alpha * X(k+1) * cos(pi*((m+0.5)*k)/M);
            end
            imgRec(m+1,ncol) = s;
        end
    end
end

function Fthr = imageCompress(F, Thr)
    Fthr = F;
    mask = abs(F) < Thr;
    Fthr(mask) = 0;
end

function score = ssimCal(A, B)
    A = double(A);
    B = double(B);

    muA = mean(A(:));
    muB = mean(B(:));
    varA = var(A(:));
    varB = var(B(:));
    covAB = mean((A(:)-muA).*(B(:)-muB));

    C1 = (0.01*255)^2;
    C2 = (0.03*255)^2;

    score = ((2*muA*muB + C1)*(2*covAB + C2)) / ((muA^2 + muB^2 + C1)*(varA + varB + C2));
end

% =========================
% Test Script: runProject
% =========================
function runProject(imagePath, ThrFFT, ThrDCT)
    img = imread(imagePath);
    if size(img,3)==3
        img = rgb2gray(img);
    end
    img = double(img);

    % ----- FFT Flow -----
    F = fftImageCal(img);
    Fthr = imageCompress(F, ThrFFT);
    imgFFT = ifftImageCal(Fthr);
    ssimFFT = ssimCal(img, imgFFT);

    % ----- DCT Flow -----
    D = dctImageCal(img);
    Dthr = imageCompress(D, ThrDCT);
    imgDCT = idctImageCal(Dthr);
    ssimDCT = ssimCal(img, imgDCT);

    % ----- Display -----
    figure;
    subplot(1,3,1); imshow(uint8(img)); title('Original');
    subplot(1,3,2); imshow(uint8(imgFFT)); title(['FFT Rec SSIM=', num2str(ssimFFT)]);
    subplot(1,3,3); imshow(uint8(imgDCT)); title(['DCT Rec SSIM=', num2str(ssimDCT)]);

    % ----- Zero Ratio -----
    fftZero = sum(abs(F(:)) < ThrFFT) / numel(F) * 100;
    dctZero = sum(abs(D(:)) < ThrDCT) / numel(D) * 100;

    fprintf('FFT zeroed: %.2f%%', fftZero);
    fprintf('DCT zeroed: %.2f%%', dctZero);
end
