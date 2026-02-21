% Sample data
x = [0 1 2 3 4 5];
y = [0 0.8 0 0.9 0.1 0];

% Query points (finer grid for smooth curves)
xq = linspace(min(x), max(x), 200);

% 1. CubicSpline from our function
y_cubic = cubicSpline(x, y, xq);

% 2. MATLAB built-in spline
y_spline = spline(x, y, xq);

% Plot
figure;
plot(x, y, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize',6); hold on;
plot(xq, y_cubic, 'b-', 'LineWidth',1.5);
plot(xq, y_spline, 'r--', 'LineWidth',1.5);
grid on;
xlabel('x');
ylabel('y');
title('Cubic Spline Comparison');
legend('Data points','Custom Natural Cubic Spline','MATLAB spline (not-a-knot)');
