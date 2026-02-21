function x_L = expander(x_in, L)
    N = length(x_in);
    x_L = zeros(1, L*N);
    x_L(1:L:end) = x_in;
end
