function [freq, psd_epochs] = calc_epoch_psd(epochs, fs)
% エポック・電極ごとにWelch法で絶対PSDを計算する
%
% 入力
%   epochs : 電極 × サンプル × エポック
%   fs     : サンプリング周波数 [Hz]
%
% 出力
%   freq       : 周波数軸 [Hz]（1～45 Hz）
%   psd_epochs : 周波数 × 電極 × エポック

    % 入力データの検証
    validateattributes(fs, {'numeric'}, ...
        {'scalar', 'real', 'finite', 'positive'});

    validateattributes(epochs, {'numeric'}, ...
        {'nonempty', 'real', 'finite'});

    % Welch法の設定（2秒窓・50%オーバーラップ）
    window_samples = round(2 * fs);
    overlap_samples = floor(window_samples / 2);

    assert(size(epochs, 2) >= window_samples, ...
        'エポック長は2秒以上にしてください。');

    window = hamming(window_samples);
    nfft = max(512, 2^nextpow2(window_samples));

    % 各次元のサイズを取得
    n_freq = floor(nfft / 2) + 1;
    n_channels = size(epochs, 1);
    n_epochs = size(epochs, 3);

    % PSDの格納先を確保
    psd_epochs = zeros(n_freq, n_channels, n_epochs);

    % エポックごとに全電極のPSDを計算
    for k = 1:n_epochs

        % サンプル × 電極に転置
        signal = double(epochs(:, :, k)).';

        % Welch法による絶対PSDの計算
        [psd_epochs(:, :, k), freq] = pwelch( ...
            signal, window, overlap_samples, ...
            nfft, fs, 'onesided');

    end

    % 全エポックの計算後に1～45 Hzを抽出
    idx = (freq >= 1) & (freq <= 45);

    freq = freq(idx);
    psd_epochs = psd_epochs(idx, :, :);

end