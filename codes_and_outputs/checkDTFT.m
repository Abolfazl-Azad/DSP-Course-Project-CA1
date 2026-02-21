function checkDTFT(x, n, X, w)
    % تنظیم تعداد نقاط FFT برای دقت بالا
    Nfft = 16384; 
    
    % 1. محاسبه FFT و شیفت دادن آن
    Xfft = fftshift(fft(x, Nfft));
    
    % 2. ساخت بردار فرکانس دقیق مطابق با استانداردهای FFT
    % توجه: در FFT فرکانس‌ها از -pi شروع می‌شوند و به pi (باز) ختم می‌شوند.
    w_fft = (-Nfft/2 : Nfft/2 - 1) * (2*pi / Nfft);
    
    % 3. تصحیح فاز (Phase Correction)
    % نکته: FFT فرض می‌کند سیگنال از n=0 شروع می‌شود.
    % اگر سیگنال شما از n0 شروع می‌شود، باید فاز را در exp(j*w*n0) ضرب کنید.
    n0 = n(1); 
    Xfft_corrected = Xfft .* exp(1j * w_fft * n0);
    
    %% رسم نمودارها
    
    % مقایسه دامنه
    figure('Name', 'DTFT Check: Magnitude');
    plot(w, abs(X), 'b', 'LineWidth', 1.5); hold on;
    plot(w_fft, abs(Xfft_corrected), 'r--', 'LineWidth', 1.2);
    legend('User DTFT', 'FFT Reference');
    title('Magnitude Comparison');
    xlabel('\omega (rad/sample)'); ylabel('|X(\omega)|'); 
    xlim([-pi pi]); grid on;
    
    % مقایسه فاز (با استفاده از unwrap)
    % برای مقایسه دقیق، باید فازها را unwrap کرد تا پرش‌های 2pi حذف شوند
    figure('Name', 'DTFT Check: Phase');
    
    % نکته: فاز معمولاً فقط جایی معنی دارد که دامنه صفر نباشد (برای جلوگیری از نویز)
    tol = 1e-6;
    idx_num = abs(X) > tol;
    idx_fft = abs(Xfft_corrected) > tol;
    
    plot(w(idx_num), unwrap(angle(X(idx_num))), 'b', 'LineWidth', 1.5); hold on;
    plot(w_fft(idx_fft), unwrap(angle(Xfft_corrected(idx_fft))), 'r--', 'LineWidth', 1.2);
    
    legend('User DTFT', 'FFT Reference');
    title('Phase Comparison (Unwrapped)');
    xlabel('\omega (rad/sample)'); ylabel('\angle X(\omega) (rad)'); 
    xlim([-pi pi]); grid on;
end