function eeg_viewer()

% =========================================================
% L-FAME EEG Viewer
%
% Subject / Session / Condition / 表示時間をGUIで選択して
% EEG Viewerを起動する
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
    'Position', [500 300 420 380]);


%% =========================================================
% Subject
% ==========================================================

uilabel(fig, ...
    'Text', 'Subject', ...
    'Position', [40 300 100 30]);

subjectDropDown = uidropdown(fig, ...
    'Position', [150 300 220 30], ...
    'ValueChangedFcn', @subjectChanged);


%% =========================================================
% Session
% ==========================================================

uilabel(fig, ...
    'Text', 'Session', ...
    'Position', [40 250 100 30]);

sessionDropDown = uidropdown(fig, ...
    'Position', [150 250 220 30], ...
    'ValueChangedFcn', @sessionChanged);


%% =========================================================
% Condition
% ==========================================================

uilabel(fig, ...
    'Text', 'Condition', ...
    'Position', [40 200 100 30]);

conditionDropDown = uidropdown(fig, ...
    'Position', [150 200 220 30]);


%% =========================================================
% 表示時間（秒）
% ==========================================================

uilabel(fig, ...
    'Text', '表示時間（秒）', ...
    'Position', [40 150 110 30]);

% 初期値は10秒、入力可能な値は1秒以上
% ドロップダウンではなく、数値入力
timeEditField = uieditfield(fig, 'numeric', ...
    'Position', [150 150 220 30], ...
    'Value', 10, ...
    'Limits', [1 Inf]);


%% =========================================================
% 脳波を実際に表示するボタン
% ==========================================================

uibutton(fig, ...
    'Text', 'EEGを表示', ...
    'Position', [125 85 170 40], ...
    'ButtonPushedFcn', @viewEEG);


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

        % GUIから選択された値を取得
        subject = string(subjectDropDown.Value);
        session = string(sessionDropDown.Value);
        condition = string(conditionDropDown.Value);

        % GUIから表示時間を取得
        display_sec = timeEditField.Value;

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


        %% 表示時間の確認

        % EEGデータ全体の時間（秒）
        total_sec = EEG.pnts / EEG.srate;

        % データ全体より長い表示時間を指定した場合
        if display_sec > total_sec

            uialert(fig, ...
                "表示時間がEEGデータの長さを超えています", ...
                "表示時間エラー");

            return;

        end


        %% EEG Viewer起動

        % 表示時間をopen_eegplotに渡す
        open_eegplot( ...
            EEG, ...
            subject, ...
            session, ...
            condition, ...
            display_sec);

        statusLabel.Text = ...
            "Viewing: " + ...
            subject + " / " + ...
            session + " / " + ...
            condition + " / " + ...
            string(display_sec) + "s";

    end

end