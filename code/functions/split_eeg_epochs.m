function [epochs, epoch_id, start_sample] = split_eeg_epochs(EEG, epoch_sec)
%SPLIT_EEG_EPOCHS 連続EEGを、重複しない固定長の区間に分ける。
%
% Input
%   EEG          pop_loadsetで読み込んだ連続EEG
%   epoch_sec    1エポックの長さ（秒）
%
% Output
%   epochs       波形 [チャネル × サンプル × エポック]
%   epoch_id     エポック番号。1から始まる列ベクトル
%   start_sample 元の .set 内での開始サンプル。1から始まる番号で表す
%
% 使用例
%   [epochs, epoch_id, start_sample] = split_eeg_epochs(EEG, 10);
%   size(epochs)  % 65ch・256 Hzなら [65, 2560, エポック数]
%
% 例: 14サンプルを4点ずつ切り、5番と6番の間に不連続点がある場合、
%     開始位置は [1; 6; 10]。切り出す範囲は 1:4、6:9、10:13。

    % 1. 秒数をサンプル数に変換する

    assert(EEG.trials == 1, '連続EEGを指定してください。');
    validateattributes(epoch_sec, {'numeric'}, {'scalar', 'finite', 'positive'});
    n_samples = round(epoch_sec * EEG.srate);  % 10秒 × 256 Hz = 2560点
    assert(n_samples >= 1, '指定した長さが1サンプル未満です。');

    % 2. 波形が連続している区間を見つける

    % 最初の区間はサンプル1から始まる。以降はboundaryの直後から始める。
    % 例: boundaryのlatencyが500.5なら、次の区間はサンプル501から。
    segment_starts = 1;
    for event = EEG.event(:).'
        if strcmpi(string(event.type), "boundary")
            next_sample = floor(event.latency) + 1;
            if next_sample > 1 && next_sample <= EEG.pnts
                segment_starts(end + 1) = next_sample;
            end
        end
    end

    % データの直後を目印として加えると、最後の区間の終端も求められる。
    segment_starts = unique([segment_starts, EEG.pnts + 1]);

    % 3. 各エポックの開始サンプルを決める

    start_sample = [];
    for k = 1:numel(segment_starts) - 1
        first = segment_starts(k);

        % 次の区間の開始位置から n_samples を引くと、
        % 今の区間内に収まる最後の開始位置になる。
        last = segment_starts(k + 1) - n_samples;
        start_sample = [start_sample, first:n_samples:last];
    end
    assert(~isempty(start_sample), '指定した長さのエポックを作れません。');

    % 4. 波形を切り出して第3次元に並べる

    % EEG.dataは [チャネル × 時間サンプル]。全チャネルを切り出す。
    n_epochs = numel(start_sample);
    epochs = zeros(EEG.nbchan, n_samples, n_epochs, 'like', EEG.data);

    for k = 1:n_epochs
        % 開始位置から n_samples 点。例: 開始6、長さ4 → 6:9。
        samples = start_sample(k) + (0:n_samples - 1);
        epochs(:, :, k) = EEG.data(:, samples);
    end

    % epoch_id(k)、start_sample(k)、epochs(:, :, k) が同じ区間に対応する。
    epoch_id = (1:n_epochs).';
    start_sample = start_sample(:);
end
