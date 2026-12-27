clc; clear; close all;

img_rgb = imread('Flower.jpg');
I = double(rgb2gray(img_rgb));   % Size: H x W
[H, W] = size(I);
fprintf('Original image size: Width W = %d, Height H = %d\n\n', W, H);

scales = [0.8, 0.3; 
          1.1, 1.8];

for k = 1:size(scales, 1)
    sx = scales(k, 1);
    sy = scales(k, 2);
    
    W_new = round(W * sx);
    H_new = round(H * sy);
    
    I_linear = resize_image(I, sx, sy, 'linear');
    I_cubic  = resize_image(I, sx, sy, 'cubic');
    
    fprintf('Scale (sx=%.1f, sy=%.1f) -> Final size: W'' = %d, H'' = %d\n', ...
            sx, sy, W_new, H_new);
    
  
    figure;
    subplot(1, 3, 1);
    imshow(uint8(I));
    title(sprintf('Original (%dx%d)', W, H));
    
    subplot(1, 3, 2);
    imshow(uint8(I_linear));
    title(sprintf('Bilinear (%dx%d)', W_new, H_new));
    
    subplot(1, 3, 3);
    imshow(uint8(I_cubic));
    title(sprintf('Bicubic (%dx%d)', W_new, H_new));
end

function I_out = resize_image(I, sx, sy, method)
    [H, W] = size(I);
    W_new = round(W * sx);
    H_new = round(H * sy);
    I_out = zeros(H_new, W_new);
    
    
    get_pixel = @(xk, yk) get_val(I, xk, yk, W, H);
    
    for yp = 1:H_new
        y = yp / sy;
        y0 = floor(y);
        dy = y - y0;
        
        for xp = 1:W_new
            x = xp / sx;
            x0 = floor(x);
            dx = x - x0;
            
            if strcmp(method, 'linear')
                f_bottom = (1 - dx) * get_pixel(x0, y0)     + dx * get_pixel(x0 + 1, y0);
                f_top    = (1 - dx) * get_pixel(x0, y0 + 1) + dx * get_pixel(x0 + 1, y0 + 1);
                I_out(yp, xp) = (1 - dy) * f_bottom + dy * f_top;
                
            elseif strcmp(method, 'cubic')
                val = 0;
                for j = -1:2
                    yj = y0 + j;
                    wy = R_cubic(y - yj);
                    for i = -1:2
                        xi = x0 + i;
                        wx = R_cubic(x - xi);
                        val = val + get_pixel(xi, yj) * wx * wy;
                    end
                end
                I_out(yp, xp) = val;
            end
        end
    end
end

function v = get_val(I, xk, yk, W, H)
    if xk >= 1 && xk <= W && yk >= 1 && yk <= H
        v = I(yk, xk);
    else
        v = 0;
    end
end

function w = R_cubic(t)
    t = abs(t);
    if t <= 1
        w = 1.5 * (t^3) - 2.5 * (t^2) + 1;
    elseif t < 2
        w = -0.5 * (t^3) + 2.5 * (t^2) - 4 * t + 2;
    else
        w = 0;
    end
end