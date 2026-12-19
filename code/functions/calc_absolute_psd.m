function [freq, abs_psd] = calc_absolute_psd(signal, fs)
% 1チャネル分の絶対PSDをWelch法で計算する
%
% 入力
%   signal : EEG信号
%   fs     : サンプリング周波数
%
% 出力
%   freq    : 周波数軸（1～45 Hz）
%   abs_psd : 絶対PSD（μV^2/Hz）

    % Welch法のパラメータ
    window_length = round(2 * fs);
    window = hamming(window_length);
    overlap = floor(window_length / 2);
    nfft = max(512, 2^nextpow2(window_length));

    % 絶対PSDの計算
    [abs_psd, freq] = pwelch(signal, window, overlap, nfft, fs);

    % 1～45 Hzの範囲を抽出
    idx = (freq >= 1) & (freq <= 45);

    freq = freq(idx);
    abs_psd = abs_psd(idx);

end