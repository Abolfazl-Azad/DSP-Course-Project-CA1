function x_out = interpolate(x_in, L, mode)

    % =============== MODE IDEAL ===============
    if mode == 1
        n = -50*L : 50*L;
        h = sinc(n / L);
        x_out = conv(x_in, h, 'same');
        return;
    end

    % =============== MODE LINEAR ===============
    if mode == 2
        n = -L : L;
        h = 1 - abs(n)/L;
        x_out = conv(x_in, h, 'same');
        return;
    end

    % =============== MODE CUBIC SPLINE ===============
    if mode == 3
        % Use the previously defined cubicSpline function
        x = 1:length(x_in);      % assume integer positions
        xq = 1:length(x_in);     % interpolate at same points
        x_out = cubicSpline(x, x_in, xq);
        return;
    end

end
