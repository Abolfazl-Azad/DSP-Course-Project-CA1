clc; clear; close all;

[x, Fs1] = audioread('California.wav');
[y, Fs2] = audioread('Arnold.wav');

x = mean(x, 2);
y = mean(y, 2);

[r_xy, lags] = xcorr(y, x);

y_reversed = flipud(x); 
r_conv = conv(y, y_reversed);

lags_conv = -(length(x)-1) : (length(y)-1);

%% رسم نمودارها
figure;
subplot(2,1,1);
plot(lags, r_xy);
title('Cross-correlation using xcorr');
xlabel('Lag'); ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(lags_conv, r_conv);
title('Cross-correlation using convolution (conv)');
xlabel('Lag'); ylabel('Amplitude');
grid on;
threshold =  0.5* max(abs(r_xy));
[pks, locs] = findpeaks(abs(r_xy), 'MinPeakHeight', threshold);

num_occurrences = length(pks);
disp(['Number of times "California" appears: ', num2str(num_occurrences)]);
