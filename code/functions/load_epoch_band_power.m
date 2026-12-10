function epoch_data = load_epoch_band_power(file_path)
%LOAD_EPOCH_BAND_POWER 保存した帯域パワーとエポック情報を読み込む。
%
% Input:  file_path  .mat ファイルのパス
% Output: epoch_data  save_epoch_band_power に渡した構造体
%
% 使用例
%   epoch_data = load_epoch_band_power("sub-001_pre_MF.mat");

    epoch_data = load(file_path);
end
