function r = R_func(t)
    at = abs(t);
    if at <= 1
        r = 1.5 * at^3 - 2.5 * at^2 + 1;
    elseif at > 1 && at < 2
        r = -0.5 * at^3 + 2.5 * at^2 - 4 * at + 2;
    else
        r = 0;
    end
end