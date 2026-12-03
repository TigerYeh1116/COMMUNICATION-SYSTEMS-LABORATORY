clear all
fm = 20000;          % 原始訊號頻率 20 kHz
fs1 = 90000;         % 取樣頻率 1
fs2 = 9000;          % 取樣頻率 2

% 計算 fs = 90 kHz 的數據
t1 = 0:1/fs1:0.0005; 
x1 = cos(2*pi*fm*t1);
L1 = length(x1);
X1 = fft(x1)/L1;
f1 = (0:L1-1)*(fs1/L1) - fs1/2;

% 計算 fs = 9 kHz 的數據
t2 = 0:1/fs2:0.0005; 
x2 = cos(2*pi*fm*t2);
L2 = length(x2);
X2 = fft(x2)/L2;
f2 = (0:L2-1)*(fs2/L2) - fs2/2;

% 繪製整合圖表
figure('Name','實習作業 3：取樣頻率對頻譜之影響比較','NumberTitle','off');

% --- fs = 90 kHz ---
subplot(2,2,1); stem(t1, x1);
title('時域 (fs = 90 kHz)'); xlabel('時間(s)'); ylabel('振幅'); grid on;
subplot(2,2,3); plot(f1, fftshift(abs(X1)), 'b');
title('頻譜 (fs = 90 kHz)'); xlabel('頻率(Hz)'); ylabel('振幅'); grid on;

% --- fs = 9 kHz ---
subplot(2,2,2); stem(t2, x2, 'r');
title('時域 (fs = 9 kHz)'); xlabel('時間(s)'); ylabel('振幅'); grid on;
subplot(2,2,4); plot(f2, fftshift(abs(X2)), 'r');
title('頻譜 (fs = 9 kHz)'); xlabel('頻率(Hz)'); ylabel('振幅'); grid on;