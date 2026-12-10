function differences = calc_band_power_differences(pre_mf, pre_mw, post_mf, post_mw)
%CALC_BAND_POWER_DIFFERENCES 1人分の条件差とその前後変化を計算する。
%
% Input:  pre_mf, pre_mw, post_mf, post_mw  各条件の集約表
% Output: differences  電極・帯域、4条件の平均、3種類の差、4条件のエポック間SD（µV²）
%
% 使用例
%   differences = calc_band_power_differences(pre_mf, pre_mw, post_mf, post_mw);

    summaries = {pre_mf, pre_mw, post_mf, post_mw};
    powers = cell(1, 4);
    epoch_sd = cell(1, 4);

    for k = 1:4
        current = summaries{k};

        % FCzは差を求める段階で外し、電極名・帯域名で対応させる。
        current = current(~strcmpi(current.channel, "FCz"), :);
        current.channel = lower(strip(string(current.channel)));
        current.band = lower(strip(string(current.band)));
        current = sortrows(current, {'channel', 'band'});
        keys = current(:, {'channel', 'band'});

        assert(height(unique(keys)) == height(keys), '電極・帯域の組が重複しています。');
        if k == 1
            differences = keys;
        else
            assert(isequal(keys, differences), '条件間で電極・帯域の組が一致しません。');
        end

        powers{k} = current.power_uv2;

        % 同じ電極・帯域にそろえた標本分散の平方根を取る。
        epoch_sd{k} = sqrt(current.power_var_uv4);
    end

    % 4条件のエポック平均（µV²）を先に保存する。
    differences.mean_pre_mf = powers{1};
    differences.mean_pre_mw = powers{2};
    differences.mean_post_mf = powers{3};
    differences.mean_post_mw = powers{4};

    % CSVに出す平均値を使って、条件差と前後変化を計算する。
    differences.d_pre = differences.mean_pre_mf - differences.mean_pre_mw;
    differences.d_post = differences.mean_post_mf - differences.mean_post_mw;
    differences.d_change = differences.d_post - differences.d_pre;

    differences.sd_pre_mf = epoch_sd{1};
    differences.sd_pre_mw = epoch_sd{2};
    differences.sd_post_mf = epoch_sd{3};
    differences.sd_post_mw = epoch_sd{4};
end
