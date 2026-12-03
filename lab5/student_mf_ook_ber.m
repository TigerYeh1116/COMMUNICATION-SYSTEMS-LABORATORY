clear all; 
close all;

%% 1. 參數設定
data_number = 10^5;             % 模擬位元數
EbN0dB_vec = [0:2:10 11.5];     % BER 繪圖用的 SNR 範圍
Eb = 0.5;                       % OOK 平均位元能量 (0+1)/2

%% 2. BER 模擬迴圈
Data_bit = (rand(1, data_number) > 0.5); % 隨機產生 0/1
BER = zeros(size(EbN0dB_vec));

for kk = 1:length(EbN0dB_vec)
    EbN0_linear = 10^(EbN0dB_vec(kk)/10);
    N0 = Eb / EbN0_linear;
    sgma = sqrt(N0/2);          % MF 輸出端的雜訊標準差
    
    noise = sgma * randn(1, data_number); 
    MF_out = Data_bit + noise;  % MF 輸出：bit 0 為 N，bit 1 為 1+N
    
    hard_decisions = (MF_out > 0.5); % OOK 門檻值為 0.5
    Error_num = sum(xor(hard_decisions, Data_bit));
    BER(kk) = Error_num / data_number;
end

% BER 理論值計算
EbN0_linear_vec = 10.^(EbN0dB_vec/10);
ber_theo_ook = 0.5 * erfc(sqrt(EbN0_linear_vec / 2));

%% 3. 繪製 BER 曲線圖
figure;
semilogy(EbN0dB_vec, BER, 'bo-', 'LineWidth', 1.5); hold on;
semilogy(EbN0dB_vec, ber_theo_ook, 'rx--', 'LineWidth', 1.5);
xlabel('Eb/N0 (dB)'); ylabel('Bit Error Rate');
legend('OOK (Simulation)', 'OOK (Theory)');
title('OOK with Rectangular Pulse'); grid on;
axis([0 12 1e-4 1e0]);

%% 4. 繪製 Conditional PDF (於 3dB 與 10dB)
%% 繪製 Conditional PDF (產出 3dB 與 10dB 兩張圖)
target_snr = [3, 10]; % 講義要求的兩個 SNR 值 

for snr_db = target_snr
    % 計算該 SNR 下的雜訊標準差
    EbN0_linear = 10^(snr_db/10);
    N0 = Eb / EbN0_linear;
    sgma = sqrt(N0/2);
    
    % 產生模擬觀測值 v(T)
    temp_noise = sgma * randn(1, data_number);
    v_T = Data_bit + temp_noise;
    
    % 分離 bit 0 與 bit 1 的數據以繪製直方圖
    v_T_0 = v_T(Data_bit == 0);
    v_T_1 = v_T(Data_bit == 1);
    
    % 開啟新視窗，避免圖片被覆蓋
    figure; 
    
    % 繪製模擬值的直方圖 (使用 histogram 指令)
    histogram(v_T_0, 'Normalization', 'pdf', 'FaceColor', [0 0.447 0.741], 'FaceAlpha', 0.5); hold on;
    histogram(v_T_1, 'Normalization', 'pdf', 'FaceColor', [0.85 0.325 0.098], 'FaceAlpha', 0.5);
    
    % 繪製理論高斯分佈曲線
    x_axis = -2.5:0.01:2.5;
    pdf_0 = (1/(sqrt(2*pi)*sgma)) * exp(-(x_axis - 0).^2 / (2*sgma^2));
    pdf_1 = (1/(sqrt(2*pi)*sgma)) * exp(-(x_axis - 1).^2 / (2*sgma^2));
    plot(x_axis, pdf_0, 'b', 'LineWidth', 2);
    plot(x_axis, pdf_1, 'r', 'LineWidth', 2);
    
    % 設定圖表格式以符合講義預期結果
    title(['Conditional PDF of MF output: v(T) at Eb/N0 = ', num2str(snr_db), ' dB']);
    xlabel('v(T)'); ylabel('Probability Density');
    legend('Bit 0 (sim)', 'Bit 1 (sim)', 'Bit 0 (theory)', 'Bit 1 (theory)');
    grid on; axis([-2.5 2.5 0 3]);
end