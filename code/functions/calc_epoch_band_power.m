function [band_power, bands] = calc_epoch_band_power(freq, psd_epochs)
%CALC_EPOCH_BAND_POWER 電極・エポックごとに5帯域の絶対パワーを求める。
%
% Input
%   freq        PSDの周波数軸 [Hz]
%   psd_epochs  絶対PSD [周波数 × 電極 × エポック]
%
% Output
%   band_power  絶対パワー [帯域 × 電極 × エポック]。PSDがµV²/HzならµV²。
%   bands           第1次元に対応する帯域名。
%
% 使用例
%   [band_power, bands] = calc_epoch_band_power(freq, psd_epochs);

    validateattributes(freq, {'numeric'}, {'vector', 'real', 'finite'});
    validateattributes(psd_epochs, {'numeric'}, ...
        {'nonempty', 'real', 'finite', 'nonnegative', '3d'});

    freq = double(freq(:));
    assert(numel(freq) == size(psd_epochs, 1) && all(diff(freq) > 0), ...
        '周波数軸はPSDの第1次元と同じ長さで、昇順にしてください。');

    bands = ["delta"; "theta"; "alpha"; "beta"; "gamma"];
    edges = [1, 4, 8, 13, 30, 45];
    assert(freq(1) <= edges(1) && freq(end) >= edges(end), ...
        'PSDの周波数軸に1〜45 Hzが含まれていません。');

    % 電極とエポックの組を列に並べ、列ごとに周波数方向へ積分する。
    n_channels = size(psd_epochs, 2);
    n_epochs = size(psd_epochs, 3);
    psd_columns = reshape(double(psd_epochs), numel(freq), []);
    absolute_power = zeros(numel(bands), size(psd_columns, 2));

    for k = 1:numel(bands)
        low = edges(k);
        high = edges(k + 1);

        % PSDの周波数点に帯域端がなければ、線形補間で値を求める。
        band_freq = [low; freq(freq > low & freq < high); high];
        band_psd = interp1(freq, psd_columns, band_freq, 'linear');
        absolute_power(k, :) = trapz(band_freq, band_psd, 1);
    end

    % 積分結果を [帯域 × 電極 × エポック] に戻す。
    band_power = reshape(absolute_power, numel(bands), n_channels, n_epochs);
end
