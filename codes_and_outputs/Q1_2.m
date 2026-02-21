f = 10;            
T = 1/f;
t_sampled = -3:T:3;

x_c = @(t) (1/(2*pi)) * exp(-60 .* t.^2);

x_sampled = x_c(t_sampled);

[Xd, wd] = DTFT(x_sampled, t_sampled, 2000);

%% ========== M = 2 ==========
x_2 = compressor(x_sampled, 2);
n_x2 = 0:length(x_2)-1;
[X2, w2] = DTFT(x_2, n_x2, 2000);

figure;
plot(wd, abs(Xd), 'LineWidth', 1.5); hold on;
plot(w2, abs(X2), '--', 'LineWidth', 1.5);
xlabel('\omega'); ylabel('Magnitude');
title('DTFT Magnitude: Original vs Compressed (M=2)');
legend('Original x_d[n]', 'Compressed x_2[n]');
grid on;

%% ========== M = 5 ==========
x_5 = compressor(x_sampled, 5);
n_x5 = 0:length(x_5)-1;
[X5, w5] = DTFT(x_5, n_x5, 2000);

figure;
plot(wd, abs(Xd), 'LineWidth', 1.5); hold on;
plot(w5, abs(X5), '--', 'LineWidth', 1.5);
xlabel('\omega'); ylabel('Magnitude');
title('DTFT Magnitude: Original vs Compressed (M=5)');
legend('Original x_d[n]', 'Compressed x_5[n]');
grid on;

%% ========== M = 8 ==========
x_8 = compressor(x_sampled, 8);
n_x8 = 0:length(x_8)-1;
[X8, w8] = DTFT(x_8, n_x8, 2000);

figure;
plot(wd, abs(Xd), 'LineWidth', 1.5); hold on;
plot(w8, abs(X8), '--', 'LineWidth', 1.5);
xlabel('\omega'); ylabel('Magnitude');
title('DTFT Magnitude: Original vs Compressed (M=8)');
legend('Original x_d[n]', 'Compressed x_8[n]');
grid on;
