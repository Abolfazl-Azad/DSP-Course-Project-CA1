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