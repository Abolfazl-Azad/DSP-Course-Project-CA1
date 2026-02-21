function output_img = my_imresize(input_img, sx, sy, method)

    [H, W] = size(input_img);
    input_img = double(input_img);

    H_new = round(H * sy);
    W_new = round(W * sx);
    output_img = zeros(H_new, W_new);

    for yp = 1:H_new
        for xp = 1:W_new
            y = yp / sy;
            x = xp / sx;
            
            if strcmp(method, 'bilinear')
                x0 = floor(x);
                if x0 < 1, x0 = 1; end
                if x0 > W - 1, x0 = W - 1; end 
                y0 = floor(y);
                if y0 < 1, y0 = 1; end
                if y0 > H - 1, y0 = H - 1; end
                
                dx = x - x0;
                dy = y - y0;

                I00 = input_img(y0, x0);
                I10 = input_img(y0, x0+1);
                I01 = input_img(y0+1, x0);
                I11 = input_img(y0+1, x0+1);

                f_bottom = (1 - dx) * I00 + dx * I10;
                f_top = (1 - dx) * I01 + dx * I11;
                output_img(yp, xp) = (1 - dy) * f_bottom + dy * f_top;
                
            elseif strcmp(method, 'bicubic')
                val = 0;
                x_int = floor(x);
                y_int = floor(y);
                
                for m = -1:2
                    for n = -1:2
                        xi = x_int + m;
                        yi = y_int + n;
                        
                        if xi >= 1 && xi <= W && yi >= 1 && yi <= H
                            pixel_val = input_img(yi, xi);
                        else
                            pixel_val = 0;
                        end
                        
                        dx_i = x - xi;
                        dy_j = y - yi;
                        
                        wx = R_func(dx_i);
                        wy = R_func(dy_j);
                        
                        val = val + pixel_val * wx * wy;
                    end
                end
                output_img(yp, xp) = val;
            end
        end
    end
end

