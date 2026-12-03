clear all
fs = 80;             % 設定取樣頻率為 80 Hz
fs_high = 80000;     % 模擬連續訊號
ts = 1/fs;
ts_high = 1/fs_high;

t_cont = 0:ts_high:0.08; 
t_disc = 0:ts:0.08;

% 原始訊號 x1(t)
x1_cont = 2*cos(2*pi*100*t_cont) + 3*sin(2*pi*120*t_cont);

% 取樣後的訊號 x1(n)
x1_disc = 2*cos(2*pi*100*t_disc) + 3*sin(2*pi*120*t_disc);

subplot(211)
plot(t_cont, x1_cont); title('原本訊號 x_1(t)'); grid on
subplot(212)
stem(t_disc, x1_disc, 'r'); hold on
plot(t_cont, 2*cos(2*pi*20*t_cont), 'k--'); % 繪製預期產生的低頻膺頻訊號
title('以取樣頻率 80 Hz 取樣後的訊號 x_1(n)'); grid on