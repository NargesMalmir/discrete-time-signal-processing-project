clc; clear; close all;

I = double(rgb2gray(imread('Flower.jpg')));
[H, W] = size(I);

sx_down = 0.8;
sy_down = 0.8;
resizedImage = resize_image(I, sx_down, sy_down, 'cubic');
[H_small, W_small] = size(resizedImage);

sx_up = W / W_small;   % 615 / 492 = 1.25
sy_up = H / H_small;   % 410 / 328 = 1.25

reconBilinear = resize_image(resizedImage, sx_up, sy_up, 'linear');
reconBicubic  = resize_image(resizedImage, sx_up, sy_up, 'cubic');
reconBilinear = min(max(reconBilinear, 0), 255);
reconBicubic  = min(max(reconBicubic,  0), 255);

% Compute RMSE, PSNR, and SSIM
rmse_lin = sqrt(mean((I(:) - reconBilinear(:)).^2));
rmse_cub = sqrt(mean((I(:) - reconBicubic(:)).^2));

psnr_lin = psnr(uint8(reconBilinear), uint8(I));
psnr_cub = psnr(uint8(reconBicubic),  uint8(I));

ssim_lin = ssim(uint8(reconBilinear), uint8(I));
ssim_cub = ssim(uint8(reconBicubic),  uint8(I));

fprintf('Downscale factors: sx = %.2f, sy = %.2f -> Size: %dx%d\n', sx_down, sy_down, W_small, H_small);
fprintf('Upscale factors:   sx = %.2f, sy = %.2f -> Size: %dx%d\n\n', sx_up, sy_up, W, H);

fprintf('Method    |   RMSE   | PSNR (dB) |   SSIM\n');
fprintf('------------------------------------------\n');
fprintf('Bilinear  | %8.4f | %9.4f | %8.4f\n', rmse_lin, psnr_lin, ssim_lin);
fprintf('Bicubic   | %8.4f | %9.4f | %8.4f\n', rmse_cub, psnr_cub, ssim_cub);

figure;
subplot(2, 2, 1);
imshow(uint8(I));
title(sprintf('Original (%dx%d)', W, H));

subplot(2, 2, 2);
imshow(uint8(resizedImage));
title(sprintf('Downscaled 0.8x (%dx%d)', W_small, H_small));

subplot(2, 2, 3);
imshow(uint8(reconBilinear));
title(sprintf('Reconstructed Bilinear (RMSE=%.2f)', rmse_lin));

subplot(2, 2, 4);
imshow(uint8(reconBicubic));
title(sprintf('Reconstructed Bicubic (RMSE=%.2f)', rmse_cub));

function I_out = resize_image(I, sx, sy, method)
    [H, W] = size(I);
    W_new = round(W * sx);
    H_new = round(H * sy);
    I_out = zeros(H_new, W_new);
    
    for yp = 1:H_new
        y = yp / sy;
        y0 = floor(y);
        dy = y - y0;
        for xp = 1:W_new
            x = xp / sx;
            x0 = floor(x);
            dx = x - x0;
            if strcmp(method, 'linear')
                f_bottom = (1 - dx) * get_val(I, x0, y0, W, H)     + dx * get_val(I, x0 + 1, y0, W, H);
                f_top    = (1 - dx) * get_val(I, x0, y0 + 1, W, H) + dx * get_val(I, x0 + 1, y0 + 1, W, H);
                I_out(yp, xp) = (1 - dy) * f_bottom + dy * f_top;
            elseif strcmp(method, 'cubic')
                val = 0;
                for j = -1:2
                    yj = y0 + j;
                    wy = R_cubic(y - yj);
                    for i = -1:2
                        xi = x0 + i;
                        wx = R_cubic(x - xi);
                        val = val + get_val(I, xi, yj, W, H) * wx * wy;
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