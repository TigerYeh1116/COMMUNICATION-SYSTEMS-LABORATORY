% 實驗4_DSB-SC之MATLAB專題實作 - 步驟六：加入通道雜訊 (Impact of Noise)
clear all; close all;

[y, Fs] = audioread('StarWars3.wav'); % 讀取語音檔案
fc = 22.05*1e3;         % 發射端載波頻率

% 【修改 1】步驟六探討雜訊影響，需將本地震盪器頻率設回完美同步
fl = fc;                

z = resample(y,8,1);    % 重新將語音(y)超取樣八倍 => z: message signal
Fsc = 8*Fs;             % 取樣率
t = 1:length(z);

%%% 1. DSB-SC 調變
rxDSBSC = z .* cos(2*pi*fc*t'/Fsc);   

% =========================================================
% 【修改 2】步驟六核心：加入指定 SNR 的通道雜訊
% =========================================================
SNR_dB = 1; % 設定 SNR 為 3 dB (對應講義 p.24 的預期結果)

% a. 計算傳送訊號 (rxDSBSC) 的功率
signal_power = mean(rxDSBSC.^2); 

% b. 根據指定的 SNR_dB 計算所需的雜訊功率
SNR_linear = 10^(SNR_dB / 10);      % 將 dB 轉換為線性比值
noise_power = signal_power / SNR_linear; 

% c. 產生並加入高斯白雜訊 (變異數 = 雜訊功率)
% 使用 randn 產生標準常態分佈，乘上標準差 (功率的開根號) 即可得到目標雜訊
noise = sqrt(noise_power) * randn(size(rxDSBSC));
rxSig_noisy = rxDSBSC + noise; % 接收到的含雜訊訊號

% =========================================================

%%% 2. DSB-SC 解調 (使用含雜訊的接收訊號 rxSig_noisy)
demod_mixer_out = rxSig_noisy .* cos(2*pi*fl*t'/Fsc) * 2; 

%%% 參數設定 (低通濾波器)
filterLength = 300; 
fcut = 11e3;        
fsample = Fsc;      

%%% 產生低通濾波器的脈衝響應 
lowPassFilterResponse = zeros(1,filterLength);    
for i = 1: filterLength
    lowPassFilterResponse(i) = sinc(fcut * (i-filterLength/2) / fsample);
end

%%% 濾波
filterOut = conv(demod_mixer_out, lowPassFilterResponse); 
filterOut2 = filterOut(filterLength/2:1:filterLength/2+length(demod_mixer_out)-1);  

%% 去除 DC
dc_value = mean(filterOut2);
demod_signal = filterOut2 - dc_value; 

% 為了聽聲音，做一次正規化到 0.9 避免爆音
norm_factor = max(abs(demod_signal));
norm_demod_signal = demod_signal / norm_factor * 0.9; 

%%% 經由喇叭播放我們的語音訊號
sound(norm_demod_signal, Fsc);  

%%% 畫出解調訊號與原始訊號的整體波形比較
figure('Name', sprintf('步驟六：整體波形比較 (SNR = %d dB)', SNR_dB));
subplot(1,2,1);
plot(z);              
title('message signal z');
xlabel('sample index')
ylabel('sample value');
grid on

subplot(1,2,2);
plot(demod_signal); % 這裡畫未縮放的解調訊號較能看出雜訊毛邊
title(sprintf('demodulated signal (SNR = %d dB)', SNR_dB));
xlabel('sample index');
ylabel('sample value');
grid on

%%% (放大觀看細節) 疊合比較原始訊號與解調訊號
% 【修改 3】使用前次修正的精準對齊法，完美重現投影片的圖形比例
z_max = max(abs(z));
scaled_demod_signal = (demod_signal / norm_factor) * z_max;

figure('Name', sprintf('步驟六：局部放大圖 (SNR = %d dB)', SNR_dB));
plot(z, 'r', 'LineWidth', 0.8);
hold on;
plot(scaled_demod_signal, 'b', 'LineWidth', 0.8);
title(sprintf('Demodulated Signal vs. Message Signal (SNR = %d dB)', SNR_dB));
xlabel('sample index');
ylabel('sample value');
legend('message signal', 'demodulated signal');
xlim([3.528e5 3.546e5]); 
ylim([-0.3 0.4]); % 固定 Y 軸範圍方便與講義比對
grid on;