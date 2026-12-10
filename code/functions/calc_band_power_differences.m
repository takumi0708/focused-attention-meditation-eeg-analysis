function differences = calc_band_power_differences(pre_mf, pre_mw, post_mf, post_mw)
%CALC_BAND_POWER_DIFFERENCES 1人分の条件差とその前後変化を計算する。
%
% Input:  pre_mf, pre_mw, post_mf, post_mw  各条件の集約表
% Output: differences  電極・帯域、pre差、post差、前後変化（µV²）
%
% 使用例
%   differences = calc_band_power_differences(pre_mf, pre_mw, post_mf, post_mw);

    summaries = {pre_mf, pre_mw, post_mf, post_mw};
    powers = cell(1, 4);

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
    end

    differences.d_pre = powers{1} - powers{2};
    differences.d_post = powers{3} - powers{4};
    differences.d_change = differences.d_post - differences.d_pre;
end
