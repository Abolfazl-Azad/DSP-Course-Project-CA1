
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