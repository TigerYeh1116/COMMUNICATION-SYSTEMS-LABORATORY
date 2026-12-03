clear all            % 修正後的指令
fs = 1000;           % 選定取樣頻率 1kHz (需 > 200Hz)
B = 500;             % 選定截止頻率 500Hz
ts = 1/fs;           % 取樣週期
t_cont = -0.04:0.0001:0.04; % 用於繪製連續波形
t_sample = -0.04:ts:0.04;    % 取樣點時間軸

% 自定義 sinc 函數 (解決缺少 Signal Processing Toolbox 的問題)
my_sinc = @(x) sin(pi*x + (x==0))./(pi*x + (x==0)) + (x==0);

% 原始訊號 x2(t) = 3*cos(200*pi*t) + 2*sin(100*pi*t)
x_cont = 3*cos(200*pi*t_cont) + 2*sin(100*pi*t_cont);
x_sample = 3*cos(200*pi*t_sample) + 2*sin(100*pi*t_sample);

% 利用內插公式還原訊號
xr = zeros(size(t_cont));
for i = 1:length(t_cont)
    % 核心公式：取樣值與 sinc 函數的疊加
    terms = x_sample .* 2 * B * ts .* my_sinc(2 * B * (t_cont(i) - t_sample));
    xr(i) = sum(terms);
end

% 繪圖與結果呈現
figure;
plot(t_cont, x_cont, 'b', 'LineWidth', 1.5); hold on; % 藍色為原本訊號
plot(t_cont, xr, 'r--', 'LineWidth', 1.5);           % 紅色虛線為還原訊號
stem(t_sample, x_sample, 'k');                       % 黑色點為取樣值
title('實習作業 5：利用自定義 sinc 函數還原訊號 x_2(t)');
legend('原本訊號 x_2(t)', '還原訊號 x_r(t)', '取樣值');
xlabel('時間 (s)'); ylabel('振幅');
grid on;