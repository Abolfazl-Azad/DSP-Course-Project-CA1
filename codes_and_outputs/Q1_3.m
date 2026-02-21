f = 10;            
T = 1/f;
t_sampled = -3:T:3;

x_c = @(t) (1/(2*pi)) * exp(-60 .* t.^2);
x_sampled = x_c(t_sampled);

n = 0:length(x_sampled)-1;
[Xd, wd] = DTFT(x_sampled, n, 2000);

%% ===== L = 2 =====
x_2 = expander(x_sampled, 2);
n2 = 0:length(x_2)-1;
[X2, w2] = DTFT(x_2, n2, 2000);

figure;
plot(wd, abs(Xd), 'LineWidth', 1.5); hold on;
plot(w2, abs(X2), '--', 'LineWidth', 1.5);
title('DTFT Magnitude: Original vs Expanded (L=2)');
legend('Original x_d[n]', 'Expanded x_L[n]');
grid on;

%% ===== L = 4 =====
x_4 = expander(x_sampled, 4);
n4 = 0:length(x_4)-1;
[X4, w4] = DTFT(x_4, n4, 2000);

figure;
plot(wd, abs(Xd), 'LineWidth', 1.5); hold on;
plot(w4, abs(X4), '--', 'LineWidth', 1.5);
title('DTFT Magnitude: Original vs Expanded (L=4)');
legend('Original x_d[n]', 'Expanded x_L[n]');
grid on;
%% ===== L = 1 =====
x_1 = expander(x_sampled, 1);
n1 = 0:length(x_1)-1;
[X1, w1] = DTFT(x_1, n1, 2000);

figure;
plot(wd, abs(Xd), 'LineWidth', 1.5); hold on;
plot(w1, abs(X1), '--', 'LineWidth', 1.5);
title('DTFT Magnitude: Original vs Expanded (L=1)');
legend('Original x_d[n]', 'Expanded x_L[n]');
grid on;

