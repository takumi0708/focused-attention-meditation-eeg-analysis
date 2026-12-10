function summary = summarize_band_power(epoch_data, exclude_epoch_ids)
%SUMMARIZE_BAND_POWER 採用エポックの絶対帯域パワーを平均・分散でまとめる。
%
% Input:  epoch_data         エポック別パワーとメタデータ
%         exclude_epoch_ids  集約から外すエポックID。省略時は全件採用
% Output: summary            1行が1電極・1帯域の集約表
%
% 使用例
%   summary = summarize_band_power(epoch_data, [2, 5]);

    if nargin < 2
        exclude_epoch_ids = [];
    end

    % 配列の位置ではなく、保存されたエポックIDで照合する。
    assert(all(ismember(exclude_epoch_ids(:), epoch_data.epoch_id)), ...
        '指定した除外IDが保存済みデータにありません。');
    keep = ~ismember(epoch_data.epoch_id, exclude_epoch_ids);
    n_epochs = nnz(keep);
    assert(n_epochs > 0, '集約対象のエポックがありません。');

    power = epoch_data.band_power_epochs(:, :, keep);
    power_mean = mean(power, 3);
    power_variance = nan(size(power_mean));
    if n_epochs >= 2
        power_variance = var(power, 0, 3);
    end

    % MATLABの列順に合わせ、各電極の全帯域を続けて並べる。
    band = repmat(string(epoch_data.bands(:)), numel(epoch_data.channels), 1);
    channel = repelem(string(epoch_data.channels(:)), numel(epoch_data.bands));
    count = repmat(n_epochs, numel(power_mean), 1);
    summary = table(channel, band, power_mean(:), power_variance(:), count, ...
        'VariableNames', {'channel', 'band', 'power_uv2', 'power_var_uv4', 'n_epochs'});
end
