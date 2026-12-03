clear all
fs = 80;             % 設定取樣頻率 80 Hz
ts = 1/fs;
t = 0:0.00001:0.08;  % 極高取樣近似連續波
n = 0:ts:0.08;       % 取樣點時間軸

% 訊號 1 (高頻)
x1 = 2*cos(2*pi*100*t) + 3*sin(2*pi*120*t);
x2_sample = 2*cos(2*pi*100*n) + 3*sin(2*pi*120*n);

% 訊號 2 (低頻)
x3 = 2*cos(2*pi*20*t) + 3*sin(2*pi*40*t);
x4_sample = 2*cos(2*pi*20*n) + 3*sin(2*pi*40*n);

% 繪圖比較
plot(t, x1, 'b'); hold on;      % 藍色實線：x1(t)
plot(t, x3, 'r');               % 紅色實線：x2(t)
stem(n, x2_sample, 'ko');       % 黑色圓圈：x1(n)
stem(n, x4_sample, 'kx');       % 黑色叉叉：x2(n)
title('觀察同樣取樣頻率 fs=80Hz 的不同訊號');
legend('x1(t)','x2(t)','x1(n),x2(n)');
grid on