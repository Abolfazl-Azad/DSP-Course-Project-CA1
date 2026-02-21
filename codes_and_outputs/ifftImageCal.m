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