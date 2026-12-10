function [freq, psd_epochs] = calc_epoch_psd(epochs, fs)
%CALC_EPOCH_PSD エポック・電極ごとにWelch法で絶対PSDを計算する。
%
% Input
%   epochs      波形 [電極 × サンプル × エポック]
%   fs          サンプリング周波数 [Hz]
%
% Output
%   freq        周波数軸 [Hz]
%   psd_epochs  絶対PSD [周波数 × 電極 × エポック]
%               入力波形がµVなら、単位はµV²/Hz。
%
% 使用例
%   [freq, psd_epochs] = calc_epoch_psd(epochs, EEG.srate);

    validateattributes(fs, {'numeric'}, {'scalar', 'real', 'finite', 'positive'});
    validateattributes(epochs, {'numeric'}, {'nonempty', 'real', 'finite', '3d'});

    % 256 Hzの場合、窓は512点、重複は256点。
    window_samples = round(2 * fs);
    overlap_samples = round(fs);
    assert(window_samples > overlap_samples && size(epochs, 2) >= window_samples, ...
        '各エポックに2秒のWelch窓が入ることを確認してください。');

    window = hamming(window_samples, 'periodic');
    nfft = window_samples;

    % 実数信号の片側PSDには、直流成分を含めてこの数の周波数点がある。
    n_freq = floor(nfft / 2) + 1;
    n_channels = size(epochs, 1);
    n_epochs = size(epochs, 3);
    psd_epochs = zeros(n_freq, n_channels, n_epochs);

    for k = 1:n_epochs
        % pwelchは行に時間、列に電極を取るので、波形を転置する。
        signal = double(epochs(:, :, k)).';

        % 同じ設定で計算するため、freqはどのエポックでも共通。
        [psd_epochs(:, :, k), freq] = pwelch( ...
            signal, window, overlap_samples, nfft, fs, 'onesided');
    end
end
