clear; close all; clc;

%% Parameters
fc = 10;        
Fs = 68; 
Ts = 1/Fs;
t_cont = 0:1e-4:0.5;
u_cont = cos(2*pi*fc*t_cont);

n = 0:floor(0.5/Ts);
t_samples = n * Ts;
u_d = cos(2*pi*fc*t_samples);

%% Compression
M = 3;
u_c = compressor(u_d, M); 
t_c = t_samples(1:M:end);

%% Expand
L = M;
u_e = expander(u_c, L);         
t_exp = (0:length(u_e)-1) * Ts;

%% Interpolation / Reconstruction on continuous grid t_cont

% 1) Ideal
Ts_c = M * Ts;
Tau = (t_cont(:) - t_c(:)') / Ts_c;    
S = sinc(Tau);  
u_hat_ideal = S * u_c(:); 

% 2) Linear 
u_hat_linear = interp1(t_c, u_c, t_cont, 'linear', 'extrap');

% 3) Cubic spline
u_hat_spline = interp1(t_c, u_c, t_cont, 'spline', 'extrap');

%% Compute RMSE with continuous reference u_cont
RMSE_ideal  = sqrt(mean( (u_cont(:) - u_hat_ideal(:)).^2 ));
RMSE_linear = sqrt(mean( (u_cont(:) - u_hat_linear(:)).^2 ));
RMSE_spline = sqrt(mean( (u_cont(:) - u_hat_spline(:)).^2 ));

fprintf('RMSE (ideal-sinc)   = %.6e\n', RMSE_ideal);
fprintf('RMSE (linear)       = %.6e\n', RMSE_linear);
fprintf('RMSE (cubic spline) = %.6e\n', RMSE_spline);

%% Plots
figure;
plot(t_cont, u_cont, 'k', 'LineWidth', 1.5); hold on;
plot(t_samples, u_d, 'bo', 'MarkerFaceColor','b');
plot(t_c, u_c, 'rs', 'MarkerFaceColor','r');
xlabel('time (s)'); ylabel('amplitude');
legend('u(t) continuous reference','sampled u_d[n]','compressed u_c (every M-th)');
title('Time-domain: sampling and compressed samples');
grid on;

figure;
plot(t_cont, u_cont, 'k', 'LineWidth', 1.4); hold on;
plot(t_cont, u_hat_ideal, '--r', 'LineWidth', 1.1);
plot(t_cont, u_hat_linear, '--b', 'LineWidth', 1.1);
plot(t_cont, u_hat_spline, '--g', 'LineWidth', 1.1);
xlabel('time (s)'); ylabel('amplitude');
legend('u(t) ref','ideal (sinc)','linear','cubic spline');
title(sprintf('Reconstructed signals (M = %d) — RMSE: ideal=%.2e, linear=%.2e, spline=%.2e', ...
    M, RMSE_ideal, RMSE_linear, RMSE_spline));
grid on;

%%  Frequency-domain comparison using DTFT

u_hat_ideal_at_samples  = interp1(t_cont, u_hat_ideal,  t_samples, 'linear');
u_hat_linear_at_samples = interp1(t_cont, u_hat_linear, t_samples, 'linear');
u_hat_spline_at_samples = interp1(t_cont, u_hat_spline, t_samples, 'linear');

Nw = 2048;
[Xd, w] = DTFT(u_d, 0:length(u_d)-1, Nw);
[Xi, ~] = DTFT(u_hat_ideal_at_samples, 0:length(u_hat_ideal_at_samples)-1, Nw);
[Xl, ~] = DTFT(u_hat_linear_at_samples, 0:length(u_hat_linear_at_samples)-1, Nw);
[Xs, ~] = DTFT(u_hat_spline_at_samples, 0:length(u_hat_spline_at_samples)-1, Nw);

figure;
plot(w, abs(Xd), 'k','LineWidth',1.4); hold on;
plot(w, abs(Xi), '--r'); plot(w, abs(Xl), '--b'); plot(w, abs(Xs), '--g');
xlim([-pi pi]);
legend('sampled original','ideal','linear','spline');
xlabel('\omega'); ylabel('|X(e^{j\omega})|');
title('DTFT magnitude comparison (discrete spectra at original sample instants)');
grid on;


