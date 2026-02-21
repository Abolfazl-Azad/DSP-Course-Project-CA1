clc; clear; close all;

%% خواندن فایل‌ها
[x, Fs1] = audioread('California.wav');
[y, Fs2] = audioread('Arnold.wav');

% تبدیل به مونو
x = mean(x,2);
y = mean(y,2);

% نرمال‌سازی
x = x ./ max(abs(x));
y = y ./ max(abs(y));

%% محاسبه همبستگی
[r_xy, lags] = xcorr(y, x);

% محاسبه همبستگی با کانولوشن (معادل)
x_rev = flipud(x);
r_conv = conv(y, x_rev);

lags_conv = -(length(x)-1) : (length(y)-1);

%% رسم نمودارها
figure;

subplot(2,1,1);
plot(lags, r_xy);
title('Cross-correlation using xcorr');
xlabel('Lag');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(lags_conv, r_conv);
title('Cross-correlation using convolution (conv)');
xlabel('Lag');
ylabel('Amplitude');
grid on;

%% تشخیص تعداد تکرار کلمه California
threshold = 0.5 * max(abs(r_xy));
minDist = round(0.9 * length(x));   % حداقل فاصله بین پیک‌ها

[pks, locs] = findpeaks(abs(r_xy), ...
    'MinPeakHeight', threshold, ...
    'MinPeakDistance', minDist);

num_occurrences = length(pks);

disp(['Number of times "California" appears: ', num2str(num_occurrences)]);

%% نمایش محل پیک‌ها روی نمودار
figure;
plot(lags, abs(r_xy)); hold on;
plot(lags(locs), pks, 'ro', 'MarkerSize',8, 'LineWidth',2);
title('Detected Peaks in Cross-correlation');
xlabel('Lag');
ylabel('Amplitude');
grid on;
legend('Correlation','Detected peaks');
