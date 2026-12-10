function review = inspect_epoch_band_power(epoch_data, channel, band)
%INSPECT_EPOCH_BAND_POWER 指定した電極・帯域のパワーを大きい順に並べる。
%
% Input:  epoch_data  読み込んだ構造体、channel  電極名、band  帯域名
% Output: review      エポックID・開始サンプル・絶対パワーの表
%
% 使用例
%   review = inspect_epoch_band_power(epoch_data, "Fz", "alpha");

    channel_index = strcmpi(epoch_data.channels, channel);
    band_index = strcmpi(epoch_data.bands, band);
    assert(nnz(channel_index) == 1 && nnz(band_index) == 1, ...
        '電極名と帯域名をそれぞれ1つ指定してください。');

    power_uv2 = reshape(epoch_data.band_power_epochs(band_index, channel_index, :), [], 1);
    review = table(epoch_data.epoch_id(:), epoch_data.epoch_start_sample(:), ...
        power_uv2, 'VariableNames', {'epoch_id', 'start_sample', 'power_uv2'});
    review = sortrows(review, 'power_uv2', 'descend');
end
