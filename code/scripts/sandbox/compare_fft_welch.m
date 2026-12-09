%% 合成波で FFT と Welch法を比較

clear;
clc;
close all;

%% 設定
fs = 250;
sec = 10;

% 秒数行列
t = 0:1/fs:sec-1/fs;

%% 合成波

sig = 1.0 * sin(2*pi*10*t) + ...
    0.5 * sin(2*pi*20*t);

%% ノイズを加える
noise = 3 * randn(size(t));
x = sig + noise;

%% 1.FFT

N = length(x);

% 複素数が含まれる
Y = fft(x);

% 両側スペクトル Nで正規化してる
P2 = abs(Y / N).^2;

% エイリアシングを除くため片側スペクトル
% 0Hzを含めるための+1
P1 = P2(1 : N/2+1);

% 捨てた分のパワーを戻してる
% idx=1はDCなので捨ててない、idx=endはナイキスト成分なのでいらん
P1(2:end-1) = 2 * P1(2:end-1);

% 周波数軸
% 例: 1秒間に1000回データを取って（fs = 1000 Hz）、合計で1000個のデータを集めた（N = 1000）
% とすると、fs/N=1になる　   1マスで1Hz
f_fft = (fs / N) * (0:N/2);

%% 2.Welch
%{
10sを2sで区切ってオーバーラップしていく
切った区間に、それぞれ hamming 窓
    ースペクトル漏れを防ぐため
%}

% 2秒窓
window_length = 2 * fs;
window = hamming(window_length);

% 半分重ねる
overlap = round(window_length / 2); % 50% overlap

% 各区間FFTするときの点数
nfft = window_length;

% Pxx->PSD  f_welch->対応する周波数
[Pxx, f_welch] = pwelch( ...
    x, ...
    window, ...
    overlap, ...
    nfft, ...
    fs);

%% プロット

figure;

% 現波形
subplot(3, 1, 1);

plot(t, x);

xlabel('Time [s]');
ylabel('Amplitude');
title('sin 合成波');

xlim([0 2]);

% FFT
subplot(3, 1, 2);

plot(f_fft, P1);

xlabel('Frequency [Hz]');
ylabel('Power');
title('FFT');

xlim([0 45]);

% Welch
subplot(3, 1, 3);

plot(f_welch, Pxx);

xlabel('Frequency [Hz]');
ylabel('PSD');
title('Welch PSD');

xlim([0 45]);