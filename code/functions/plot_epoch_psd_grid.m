function plot_epoch_psd_grid(EEG, epoch_sec, epochs_per_page)
% 全エポックの絶対PSDを一覧表示する（品質検査用）
%
% 入力
%   EEG             : EEG構造体
%   epoch_sec       : エポック長（秒）
%   epochs_per_page : 1 Figureあたりのエポック数

    %% エポック分割・PSD計算

    % エポック分割
    epochs = split_epochs(EEG, epoch_sec);

    % 65チャネルの場合、65番目を除外
    if size(epochs, 1) == 65
        epochs = epochs(1:64, :, :);
    end

    % 絶対PSDの計算
    [freq, psd_epochs] = calc_epoch_psd(epochs, EEG.srate);

    % チャネル数とエポック数
    n_channels = size(psd_epochs, 2);
    n_epochs = size(psd_epochs, 3);

    % チャネルごとの固定色
    colors = hsv(n_channels);

    % 必要なFigure数
    n_pages = ceil(n_epochs / epochs_per_page);


    %% Figureごとに描画

    for page = 1:n_pages

        % このFigureで表示するエポック範囲
        first_ep = (page - 1) * epochs_per_page + 1;
        last_ep = min(page * epochs_per_page, n_epochs);

        n_display = last_ep - first_ep + 1;

        % グラフの配置
        n_cols = ceil(sqrt(n_display));
        n_rows = ceil(n_display / n_cols);

        % 白背景・タブ形式のFigure
        figure('Color', 'w', ...
            'Name', sprintf('Epoch PSD - Page %d', page), ...
            'WindowStyle', 'docked');

        layout = tiledlayout(n_rows, n_cols, ...
            'TileSpacing', 'compact', ...
            'Padding', 'compact');


        %% エポックごとに描画

        for ep = first_ep:last_ep

            % 現在のエポックのPSDを取得
            epoch_psd = psd_epochs(:, :, ep);

            % エポックごとのY軸上限を計算
            y_max = max(epoch_psd(:)) * 1.05;

            % PSDがすべて0の場合への対策
            if y_max == 0
                y_max = 1;
            end

            % 描画領域を作成
            ax = nexttile(layout);

            % チャネルごとの色を統一
            colororder(ax, colors);

            % 全チャネルのPSDを重ねて表示
            lines = plot(ax, freq, epoch_psd, ...
                'LineWidth', 0.5);


            %% データチップの設定

            for ch = 1:n_channels

                % 電極名を取得
                ch_name = EEG.chanlocs(ch).labels;

                % 曲線クリック時に表示する情報
                lines(ch).DataTipTemplate.DataTipRows = [
                    dataTipTextRow('Channel', ...
                        repmat(string(ch_name), size(freq)))
                    dataTipTextRow('Frequency (Hz)', freq)
                    dataTipTextRow('PSD', epoch_psd(:, ch))
                ];

            end


            %% グラフの表示設定

            % X軸は共通、Y軸はエポックごとに設定
            xlim(ax, [1 45]);
            ylim(ax, [0 y_max]);

            % エポックの開始・終了時間
            start_sec = (ep - 1) * size(epochs, 2) / EEG.srate;
            end_sec = ep * size(epochs, 2) / EEG.srate;

            % タイトル
            title(ax, sprintf('Epoch %d (%.1f-%.1fs)', ...
                ep, start_sec, end_sec), ...
                'FontSize', 9);

            % 背景色・文字色
            set(ax, 'Color', 'w', ...
                'XColor', 'k', ...
                'YColor', 'k', ...
                'FontSize', 8);

            grid(ax, 'on');

        end


        %% Figure全体の表示設定

        title(layout, sprintf('Epoch PSD (%d/%d)', ...
            page, n_pages));

        xlabel(layout, 'Frequency (Hz)');
        ylabel(layout, 'PSD (\muV^2/Hz)');

    end

end