% AM mod/demod

clear all; close all;

[y, Fs] = audioread('StarWars3.wav'); %讀取語音檔案
    % Fs: 原始語音取樣率

fc = 22.05*1e3;            % 載波頻率
z = resample(y,8,1);  % 重新將語音(y)超取樣八倍 => z: message used for Amplitude modulation 
Fsc = 8*Fs;           % (AM's message signal z 取樣率) = 8 * (原始語音取樣率 of y).

%%% modulation
t = 1:length(z);
rxAM = (z+1) .* cos(2*pi*fc*t'/Fsc);   %執行調變
save rxAM;           %儲存AM訊號


%%% plot spectrum of modulated signal
load rxAM;           %載入AM訊號

% message signal 
[P_z,F_z] = pwelch(z,[],[],2048,Fsc);

% AM signal
[P_rx,F_rx] = pwelch(rxAM,[],[],2048,Fsc); 

figure;
subplot(1,2,1);
plot(F_z,P_z);      %畫出y訊號的頻譜圖
title('PSD of message signal z');
xlabel('Frequency (Hz)');
hold on
grid on


subplot(1,2,2);
plot(F_rx,P_rx);      %畫出AM訊號的頻譜圖
title('PSD of AM signal');
xlabel('Frequency (Hz)');
grid on

%%% plot the waveform of modulated signal 
figure;
subplot(1,2,1);
plot(z);              %畫出基頻訊號z
title('waveform of message signal z');
xlabel('sample index')
ylabel('sample value');
hold on
grid on

subplot(1,2,2);
plot(rxAM);           %畫出AM訊號
title('waveform of AM signal');
xlabel('sample index');
ylabel('sample value');
grid on

% (to be completed by you) zoom in to view the waveform: envelope vs. AM
% signal in a short dutation



%%% demodulation
%%% 參數設定
filterLength = 300; %低通率波器長度
fcut = 11e3;     % 低通濾波器的截止頻率
fsample = Fsc;   % 訊號取樣頻率
%%% 產生低通濾波器的脈衝響應 
lowPassFilterResponse = zeros(1,filterLength);    
for i = 1: filterLength
    lowPassFilterResponse(i) = sinc(fcut * (i-filterLength/2) / fsample);
end

% plot the impulse response of the LPF
figure
plot(lowPassFilterResponse);
grid on
title('impulse response of LPF');
xlabel('sample index');

% demod
diodeOut = abs(rxAM); % 經過全波整流
filterOut = conv(diodeOut, lowPassFilterResponse); % 經過低通濾波器
filterOut2 = filterOut(filterLength/2:1:filterLength/2+length(diodeOut)-1);  % max value of lowPassFilterResponse occurs at i=150
  % make it same length as diodeOut

%% remove DC
dc_value = mean(filterOut2);
demod_signal = filterOut2 - dc_value; 

norm_factor = max(max(demod_signal), max(-demod_signal));

norm_demod_signal =  demod_signal/norm_factor*0.9; 

%%% 經由喇叭播放我們的語音訊號
sound(norm_demod_signal,Fsc);  % need to check if -1.0 <= y <= 1.0; 
% check Matlab help 


%%% plot the waveform of demodulated signal 
figure;
subplot(1,2,1);
plot(z);              %畫出基頻訊號z
title('message signal z');
xlabel('sample index')
ylabel('sample value');
hold on
grid on

subplot(1,2,2);
plot(norm_demod_signal);           %畫出 demod 訊號
title('demodulated signal');
xlabel('sample index');
ylabel('sample value');
grid on

%%% (to be completed by you) 
%%% zoom in -- detailed view: comparing message signal with demodulated signal 
% 設定觀察的樣本區間 (例如第 352800 到 352890 點)
range = 353000:353090; 

% 理想包跡 (Ideal Envelope) 為 z + 1
env = z(range) + 1;

figure;
plot(range, env, 'r-', 'LineWidth', 1.5); % 畫出上包跡
hold on;
plot(range, rxAM(range), 'b-');          % 畫出 AM 訊號
plot(range, -env, 'r--');                % 畫出下包跡 (-1 * envelope)

title('Detailed View of Waveforms');
xlabel('sample index');
ylabel('sample value');
legend('envelope', 'AM signal rxAM', '-1*envelope');
grid on;