function [X, w] = DTFT(x, n, Nw)

    if nargin < 3
        Nw = 2000;
    end

    w = linspace(-pi, pi, Nw);
    X = zeros(1, Nw);

    for k = 1:Nw
        X(k) = sum( x .* exp(-1j * w(k) .* n) );
    end
end
