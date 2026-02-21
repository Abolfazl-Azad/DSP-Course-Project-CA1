function yq = cubicSpline(x, y, xq)
% cubicSpline - Natural Cubic Spline Interpolation
% Inputs:
%   x  : known x data (vector)
%   y  : known y data (vector)
%   xq : query points where interpolation is needed
% Output:
%   yq : interpolated values at xq

n = length(x);

% Step 1: step sizes
h = diff(x);

% Step 2: build system for c coefficients
A = zeros(n);
rhs = zeros(n,1);

% Natural boundary conditions
A(1,1) = 1;
A(n,n) = 1;
rhs(1) = 0;
rhs(n) = 0;

for i = 2:n-1
    A(i,i-1) = h(i-1);
    A(i,i)   = 2*(h(i-1)+h(i));
    A(i,i+1) = h(i);
    rhs(i) = 3*((y(i+1)-y(i))/h(i) - (y(i)-y(i-1))/h(i-1));
end

% Step 3: solve for c
c = A\rhs;

% Step 4: compute spline coefficients
a = y(1:n-1);
b = zeros(n-1,1);
d = zeros(n-1,1);

for i = 1:n-1
    b(i) = (y(i+1)-y(i))/h(i) - h(i)*(2*c(i)+c(i+1))/3;
    d(i) = (c(i+1)-c(i))/(3*h(i));
end

% Step 5: evaluate spline at xq
yq = zeros(size(xq));

for k = 1:length(xq)
    % find interval
    i = find(xq(k) >= x(1:end-1) & xq(k) <= x(2:end),1);
    if isempty(i)
        i = length(x)-1; % clamp to last interval
    end
    dx = xq(k) - x(i);
    yq(k) = a(i) + b(i)*dx + c(i)*dx^2 + d(i)*dx^3;
end

end
