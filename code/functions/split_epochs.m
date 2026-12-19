function epochs = split_epochs(EEG, epoch_sec)
% 連続EEGを指定した秒数ごとに分割する
%
% 入力
%   EEG       : EEGLABのEEG構造体
%   epoch_sec : 1エポックの秒数
%
% 出力
%   epochs : channel × samples × epochs

    % サンプリング周波数
    fs = EEG.srate;

    % 1エポックあたりのサンプル数
    epoch_samples = round(epoch_sec * fs);

    % EEG全体のサンプル数
    total_samples = size(EEG.data, 2);

    % 作成可能なエポック数
    n_epochs = floor(total_samples / epoch_samples);

    % 完全なエポックに必要なサンプル数
    used_samples = n_epochs * epoch_samples;

    % 余ったサンプルを除く
    data = EEG.data(:, 1:used_samples);

    % 3次元配列に変換
    epochs = reshape(data, ...
        EEG.nbchan, epoch_samples, n_epochs);

end