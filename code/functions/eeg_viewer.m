function eeg_viewer()

% =========================================================
% L-FAME EEG Viewer
%
% Subject / Session / ConditionをGUIで選択して
% 原波形またはエポック別PSDを表示する
% =========================================================


%% =========================================================
% パス設定
% ==========================================================

root_dir = ...
    "C:\MATLAB\focused-attention-meditation-eeg-analysis\data\processed";

functions_dir = ...
    "C:\MATLAB\focused-attention-meditation-eeg-analysis\code\functions";

addpath(genpath(functions_dir));


%% =========================================================
% GUI作成
% ==========================================================

fig = uifigure( ...
    'Name', 'L-FAME EEG Viewer', ...
    'Position', [500 200 420 580]);


%% =========================================================
% Subject
% ==========================================================

uilabel(fig, ...
    'Text', 'Subject', ...
    'Position', [40 500 100 30]);

subjectDropDown = uidropdown(fig, ...
    'Position', [150 500 220 30], ...
    'ValueChangedFcn', @subjectChanged);


%% =========================================================
% Session
% ==========================================================

uilabel(fig, ...
    'Text', 'Session', ...
    'Position', [40 450 100 30]);

sessionDropDown = uidropdown(fig, ...
    'Position', [150 450 220 30], ...
    'ValueChangedFcn', @sessionChanged);


%% =========================================================
% Condition
% ==========================================================

uilabel(fig, ...
    'Text', 'Condition', ...
    'Position', [40 400 100 30]);

conditionDropDown = uidropdown(fig, ...
    'Position', [150 400 220 30]);


%% =========================================================
% 表示時間（秒）
% ==========================================================

uilabel(fig, ...
    'Text', '表示時間（秒）', ...
    'Position', [40 350 110 30]);

% 初期値は10秒、入力可能な値は1秒以上
% ドロップダウンではなく、数値入力
timeEditField = uieditfield(fig, 'numeric', ...
    'Position', [150 350 220 30], ...
    'Value', 10, ...
    'Limits', [1 Inf]);


%% =========================================================
% 脳波を実際に表示するボタン
% ==========================================================

uibutton(fig, ...
    'Text', 'EEGを表示', ...
    'Position', [125 295 170 40], ...
    'ButtonPushedFcn', @viewEEG);


%% =========================================================
% エポック別PSD（品質検査用）
% ==========================================================

uilabel(fig, 'Text', 'エポック別PSD', ...
    'Position', [40 250 340 30], 'FontWeight', 'bold');

uilabel(fig, 'Text', 'エポック長（秒）', ...
    'Position', [40 210 180 30]);
epochEditField = uieditfield(fig, 'numeric', ...
    'Position', [240 210 130 30], ...
    'Value', 10, 'Limits', [2 Inf]);

uilabel(fig, 'Text', '1画面あたりの表示数', ...
    'Position', [40 160 190 30]);
pageEditField = uieditfield(fig, 'numeric', ...
    'Position', [240 160 130 30], ...
    'Value', 50, 'Limits', [1 Inf], ...
    'RoundFractionalValues', 'on');

uibutton(fig, 'Text', 'エポック別PSD一覧を表示', ...
    'Position', [85 85 250 40], ...
    'ButtonPushedFcn', @viewEpochPSD);


%% =========================================================
% Status
% ==========================================================

% ウィンドウ上に文字表示
% 完了とかなどの文字表示
statusLabel = uilabel(fig, ...
    'Text', '', ...
    'Position', [40 35 340 25]);


%% =========================================================
% 初期化
% ==========================================================

% 下で定義してる関数
loadSubjects();


%% =========================================================
% Subject一覧
% ==========================================================

    function loadSubjects()

        % 被験者フォルダを取得
        % sub-から始まるフォルダをすべて取る
        dirs = dir(fullfile(root_dir, "sub-*"));
        % フォルダなら1 そうでないなら0でフォルダだけ取る
        dirs = dirs([dirs.isdir]);

        subjects = string({dirs.name});

        if isempty(subjects)

            subjectDropDown.Items = {''};
            sessionDropDown.Items = {''};
            conditionDropDown.Items = {''};

            statusLabel.Text = ...
                "Subjectが見つかりません";

            return;

        end

        subjectDropDown.Items = cellstr(subjects);
        subjectDropDown.Value = subjects(1);

        loadSessions();

    end


%% =========================================================
% Session一覧
% ==========================================================

    function loadSessions()
        
        % 被験者のフォルダに移動
        subject = string(subjectDropDown.Value);

        subject_dir = fullfile( ...
            root_dir, ...
            subject);

        % 被験者フォルダ内のディレクトリを取得
        dirs = dir(subject_dir);
        dirs = dirs([dirs.isdir]);

        names = string({dirs.name});

        % pre / post のみ抽出
        sessions = names( ...
            ismember(names, ["pre", "post"]));

        if isempty(sessions)

            sessionDropDown.Items = {''};
            conditionDropDown.Items = {''};

            statusLabel.Text = ...
                "Sessionが見つかりません";

            return;

        end
        % 文字ベクトルをセル配列に変換
        sessionDropDown.Items = cellstr(sessions);
        % 一覧の最初を選択
        sessionDropDown.Value = sessions(1);

        loadConditions();

    end


%% =========================================================
% Condition一覧
% ==========================================================

    function loadConditions()

        subject = string(subjectDropDown.Value);
        session = string(sessionDropDown.Value);

        session_dir = fullfile( ...
            root_dir, ...
            subject, ...
            session);

        % ICA除去済みのEEGファイルを取得
        files = dir(fullfile( ...
            session_dir, ...
            "*_icrm.set"));

        if isempty(files)

            conditionDropDown.Items = {''};

            statusLabel.Text = ...
                "EEGファイルが見つかりません";

            return;

        end

        conditions = strings(0);

        % ファイル名からConditionを抽出
        for i = 1:length(files)

            filename = string(files(i).name);

            token = regexp( ...
                filename, ...
                'task-([^_]+)', ...
                'tokens', ...
                'once');

            if ~isempty(token)

                conditions(end + 1) = ...
                    string(token{1});

            end

        end

        % 重複したConditionを除去
        conditions = unique( ...
            conditions, ...
            'stable');

        if isempty(conditions)

            conditionDropDown.Items = {''};
            statusLabel.Text = "Conditionが見つかりません";

            return;

        end

        conditionDropDown.Items = ...
            cellstr(conditions);

        conditionDropDown.Value = ...
            conditions(1);

        statusLabel.Text = ...
            subject + " / " + ...
            session + " / " + ...
            conditions(1);

    end


%% =========================================================
% Subject変更
% ==========================================================

    function subjectChanged(~, ~)

        loadSessions();

    end


%% =========================================================
% Session変更
% ==========================================================

    function sessionChanged(~, ~)

        loadConditions();

    end


%% =========================================================
% EEG表示
% ==========================================================

    function viewEEG(~, ~)

        % 共通関数で選択されたEEGを読み込む
        try
            [EEG, subject, session, condition] = loadSelectedEEG();
            if isempty(EEG)
                return;
            end

            display_sec = timeEditField.Value;
            if display_sec > EEG.pnts / EEG.srate
                uialert(fig, "表示時間がEEGデータの長さを超えています", ...
                    "表示時間エラー");
                return;
            end

            open_eegplot(EEG, subject, session, condition, display_sec);
            statusLabel.Text = "Viewing: " + subject + " / " + ...
                session + " / " + condition + " / " + string(display_sec) + "s";
        catch ME
            statusLabel.Text = "EEG表示エラー";
            uialert(fig, ME.message, "EEG表示エラー");
        end
    end

%% =========================================================
% エポック別PSD表示
% ==========================================================

    function viewEpochPSD(~, ~)
        try
            [EEG, subject, session, condition] = loadSelectedEEG();
            if isempty(EEG)
                return;
            end

            % GUIから検査用の設定を取得
            epoch_sec = epochEditField.Value;
            epochs_per_page = pageEditField.Value;

            if round(epoch_sec * EEG.srate) > EEG.pnts
                uialert(fig, "エポック長がEEGデータの長さを超えています", ...
                    "エポック長エラー");
                return;
            end

            statusLabel.Text = "PSD計算中...";
            drawnow;

            % 全エポックのPSD一覧を表示
            plot_epoch_psd_grid(EEG, epoch_sec, epochs_per_page);
            statusLabel.Text = "PSD: " + subject + " / " + ...
                session + " / " + condition;
        catch ME
            statusLabel.Text = "PSD表示エラー";
            uialert(fig, ME.message, "PSD表示エラー");
        end
    end

%% =========================================================
% EEG読み込み（原波形・PSD表示で共通）
% ==========================================================

    function [EEG, subject, session, condition] = loadSelectedEEG()
        % 読み込めない場合は空のEEGを返す
        EEG = [];

        % GUIから選択された値を取得
        subject = string(subjectDropDown.Value);
        session = string(sessionDropDown.Value);
        condition = string(conditionDropDown.Value);

        % 選択内容を確認
        if any(strlength([subject, session, condition]) == 0)

            uialert(fig, ...
                "Subject / Session / Conditionを確認してください", ...
                "選択エラー");

            return;

        end


        %% EEGファイル検索

        eeg_dir = fullfile( ...
            root_dir, ...
            subject, ...
            session);

        file_pattern = ...
            "*_task-" + ...
            condition + ...
            "_eeg_preproc_icrm.set";

        files = dir(fullfile( ...
            eeg_dir, ...
            file_pattern));

        if isempty(files)

            uialert( ...
                fig, ...
                "EEGファイルが見つかりません", ...
                "データなし");

            return;

        end


        %% EEG読み込み

        EEG = pop_loadset( ...
            'filename', files(1).name, ...
            'filepath', char(eeg_dir));


    end

end
