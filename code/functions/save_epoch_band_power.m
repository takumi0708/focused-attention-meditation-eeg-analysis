function save_epoch_band_power(file_path, epoch_data)
%SAVE_EPOCH_BAND_POWER 平均前の絶対帯域パワーを .mat に保存する。
%
% Input
%   file_path   保存先の .mat ファイルのパス
%   epoch_data  1人・1条件分のパワーとメタデータを持つ構造体
%     band_power_epochs  [帯域 × 電極 × エポック] の絶対パワー（µV²）
%     bands              帯域名
%     channels           電極名
%     epoch_id           エポック番号
%     epoch_start_sample 元の .set 内での開始サンプル
%
% 使用例
%   save_epoch_band_power("sub-001_pre_MF.mat", epoch_data);

    % 配列の各軸とラベルの数が対応していることを確認する。
    power = epoch_data.band_power_epochs;
    assert(size(power, 1) == numel(epoch_data.bands) && ...
        size(power, 2) == numel(epoch_data.channels) && ...
        size(power, 3) == numel(epoch_data.epoch_id) && ...
        size(power, 3) == numel(epoch_data.epoch_start_sample), ...
        '帯域・電極・エポック情報の数がパワー配列と一致しません。');

    % 保存先のフォルダがなければ作る。
    output_dir = fileparts(file_path);
    if strlength(output_dir) > 0 && ~isfolder(output_dir)
        mkdir(output_dir);
    end

    % 各フィールドをMATファイル内の変数にする。
    % load(file_path) で同じフィールド名の構造体を取得できる。
    save(file_path, '-struct', 'epoch_data');
end
