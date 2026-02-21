% x1[n]
n1 = 0:49;
x1 = ones(size(n1));

[X1, w1] = DTFT(x1, n1, 2000);

figure;
plot(w1, abs(X1), 'LineWidth', 1.5);
xlabel('\omega'); ylabel('|X_1(e^{j\omega})|');
title('Magnitude of DTFT for x_1[n]');

figure;
plot(w1, angle(X1), 'LineWidth', 1.5);
xlabel('\omega'); ylabel('Phase of X_1(e^{j\omega})');
title('Phase of DTFT for x_1[n]');


%x2[n]

n2 = -10:11;

x2 = (0.8).^abs(n2);

[X2, w2] = DTFT(x2, n2, 2000);


figure;
plot(w2, abs(X2), 'LineWidth', 1.5);
xlabel('\omega'); ylabel('|X_2(e^{j\omega})|');
title('Magnitude of DTFT for x_2[n]');

figure;
plot(w2, angle(X2), 'LineWidth', 1.5);
xlabel('\omega'); ylabel('Phase of X_2(e^{j\omega})');
title('Phase of DTFT for x_2[n]');

% x3[n]
n3 = -2:2000;

x3 = (n3.^2) .* (0.8).^n3;

[X3, w3] = DTFT(x3, n3, 2000);


figure;
plot(w3, abs(X3), 'LineWidth', 1.5);
xlabel('\omega'); ylabel('|X_3(e^{j\omega})|');
title('Magnitude of DTFT for x_3[n]');

figure;
plot(w3, angle(X3), 'LineWidth', 1.5);
xlabel('\omega'); ylabel('Phase of X_3(e^{j\omega})');
title('Phase of DTFT for x_3[n]');

% x4[n]

n4 = 0:2000;

x4 = (-0.5).^n4 .* (sin(0.35*pi.* n4) + cos(0.21* pi .* n4));

[X4, w4] = DTFT(x4, n4, 2000);

figure;
plot(w4, abs(X4), 'LineWidth', 1.5);
xlabel('\omega'); ylabel('|X_4(e^{j\omega})|');
title('Magnitude of DTFT for x_4[n]');

figure;
plot(w4, angle(X4), 'LineWidth', 1.5);
xlabel('\omega'); ylabel('Phase of X_4(e^{j\omega})');
title('Phase of DTFT for x_4[n]');

