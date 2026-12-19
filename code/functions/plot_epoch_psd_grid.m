function plot_epoch_psd_grid(EEG, epoch_sec, epochs_per_page)
% 全エポックの絶対PSDを一覧表示する（品質検査用）
%
% 入力
%   EEG             : EEG構造体
%   epoch_sec       : エポック長（秒）
%   epochs_per_page : 1 Figureあたりのエポック数
    

    % エポック分割とPSD計算
    epochs = split_epochs(EEG, epoch_sec);
    % 65番目のチャネルを除外
    epochs = epochs(1:64, :, :);

    % 絶対PSDの計算
    [freq, psd_epochs] = calc_epoch_psd(epochs, EEG.srate);

    % チャネル数とエポック数
    n_channels = size(psd_epochs, 2);
    n_epochs = size(psd_epochs, 3);

    % 全エポックで共通のY軸上限
    y_max = max(psd_epochs(:)) * 1.05;

    % 全チャネルのPSDが0の場合への対策
    if y_max == 0
        y_max = 1;
    end

    % チャネルごとの固定色
    colors = hsv(n_channels);

    % 必要なFigure数
    n_pages = ceil(n_epochs / epochs_per_page);

    % Figureごとに描画
    for page = 1:n_pages

        % このFigureで表示するエポック範囲
        first_ep = (page - 1) * epochs_per_page + 1;
        last_ep = min(page * epochs_per_page, n_epochs);

        n_display = last_ep - first_ep + 1;

        % グラフの配置
        n_cols = ceil(sqrt(n_display));
        n_rows = ceil(n_display / n_cols);

        % 白背景のFigureを作成
        % Figureをドッキングしてタブ形式で表示
        figure('Color', 'w', ...
            'Name', sprintf('Epoch PSD - Page %d', page), ...
            'WindowStyle', 'docked');

        layout = tiledlayout(n_rows, n_cols, ...
            'TileSpacing', 'compact', ...
            'Padding', 'compact');

        % エポックごとにPSDを描画
        for ep = first_ep:last_ep

            ax = nexttile;

            % チャネルごとの色を統一
            colororder(ax, colors);

            % 全チャネルを重ねて表示し、各曲線のハンドルを取得
            lines = plot(ax, freq, psd_epochs(:, :, ep), ...
                'LineWidth', 0.5);

            % 各曲線にチャネル情報を設定
            for ch = 1:n_channels

                % 電極名を取得
                ch_name = EEG.chanlocs(ch).labels;

                % データチップに表示する情報
                lines(ch).DataTipTemplate.DataTipRows = [
                    dataTipTextRow('Channel', ...
                    repmat(string(ch_name), size(freq)))
                    dataTipTextRow('Frequency (Hz)', freq)
                    dataTipTextRow('PSD', psd_epochs(:, ch, ep))
                    ];

            end

            % 表示範囲を統一
            xlim(ax, [1 45]);
            ylim(ax, [0 y_max]);

            % エポックの開始・終了時間
            start_sec = (ep - 1) * size(epochs, 2) / EEG.srate;
            end_sec = ep * size(epochs, 2) / EEG.srate;

            title(ax, sprintf('Epoch %d (%.1f-%.1fs)', ...
                ep, start_sec, end_sec), ...
                'FontSize', 9);

            set(ax, 'Color', 'w', ...
                'XColor', 'k', ...
                'YColor', 'k', ...
                'FontSize', 8);

            grid(ax, 'on');

        end

        % Figure全体のタイトル・軸ラベル
        title(layout, sprintf('Epoch PSD (%d/%d)', ...
            page, n_pages));

        xlabel(layout, 'Frequency (Hz)');
        ylabel(layout, 'PSD (\muV^2/Hz)');

    end

end