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