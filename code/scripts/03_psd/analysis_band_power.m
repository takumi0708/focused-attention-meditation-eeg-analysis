
%% .setファイルを選択して読み込む

[file, path] = uigetfile('*.set', 'EEGデータを選択');

if isequal(file, 0)
    error('ファイルが選択されませんでした');
end

EEG = pop_loadset('filename', file, 'filepath', path);

fprintf('ファイル名: %s\n', file);
fprintf('チャネル数: %d\n', EEG.nbchan);
fprintf('サンプリング周波数: %.1f Hz\n', EEG.srate);
fprintf('記録時間: %.1f 秒\n', EEG.pnts / EEG.srate);

% 連続データであることを確認
if EEG.trials ~= 1
    error('このスクリプトは連続EEGデータ用です');
end

%% αパワーの時間変化

% 設定
ch = find(strcmpi({EEG.chanlocs.labels}, 'O1'), 1);

if isempty(ch)
    error('Ozチャネルが見つかりません');
end

fs = EEG.srate;
epoch_sec = 10;

% エポック数
nSamples = round(epoch_sec * fs);
nEpochs = floor(EEG.pnts / nSamples);

% 保存用
alpha_power = zeros(1, nEpochs);

%% エポックごとにFFT
for i = 1:nEpochs

    % 10秒間のデータを取り出す
    start_idx = (i-1)*nSamples + 1;
    end_idx = i*nSamples;

    data = double(EEG.data(ch, start_idx:end_idx));

    % 列ベクトルに変換
    data = data(:);

    % FFT
    N = length(data);
    fft_data = fft(data);

    % 片側パワースペクトル
    P2 = abs(fft_data / N).^2;
    P1 = P2(1:floor(N/2)+1);

    % DCとナイキスト以外を2倍
    if mod(N, 2) == 0
        P1(2:end-1) = 2 * P1(2:end-1);
    else
        P1(2:end) = 2 * P1(2:end);
    end

    % 周波数軸
    freq = (0:floor(N/2)) * fs/N;

    % α帯域（8～13Hz）
    idx = freq >= 8 & freq <= 13;

    % αパワー
    alpha_power(i) = sum(P1(idx));

end

%% 折れ線グラフ

time = ((1:nEpochs) - 0.5) * epoch_sec;

figure;
plot(time, alpha_power, '-o');

xlabel('Time (s)');
ylabel('Alpha Power (\muV^2)');
title('Alpha Power Time Series - O1');

grid on;
xlim([0 nEpochs*epoch_sec]);

%% データ確認

fprintf('記録時間: %.1f 秒\n', EEG.pnts/fs);
fprintf('エポック数: %d\n', nEpochs);
fprintf('平均αパワー: %.4f\n', mean(alpha_power));
