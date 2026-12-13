%% pre/postがそろう被験者の絶対帯域パワーを一括処理する
% 配置先: code/scripts/05_analysis
% EEGLABを起動してから、スクリプト全体を実行する。

base_dir = 'C:\MATLAB\focused-attention-meditation-eeg-analysis';
addpath(fullfile(base_dir, 'code', 'functions'));
assert(~isempty(which('pop_loadset')), 'EEGLABにパスを通してください。');

%% 1. 被験者リストと4条件を用意する

% pre postそろってる人を.tsvから読む
participants = readtable(fullfile(base_dir, "participants_both_done.tsv"), ...
    "FileType", "text", "Delimiter", char(9), "TextType", "string");

% TSVの sub-01 を、実データのディレクトリ名 sub-001 にそろえる。

% idを文字列変換して余分な空白など除去→raw_id
raw_ids = strip(string(participants.participant_id));
% 空でない、先頭がsub-でその後、1桁以上の数字かどうかを正規表現でチェック
assert(~isempty(raw_ids) && all(matches(raw_ids, regexpPattern("^sub-[0-9]+$"))), ...
    'participant_idには sub-01 形式のIDを指定してください。');
% extractAfter:raw_idsのsub-以降を取りだし
% str2double: 文字を数値変換
% compose: 数値を3桁に変換
subject_ids = compose("sub-%03d", str2double(extractAfter(raw_ids, "sub-")));
% numelで要素数を出す
% assert はfalseのときにエラー出す
assert(numel(unique(subject_ids)) == numel(subject_ids), '被験者IDが重複しています。');

sessions = ["pre"; "pre"; "post"; "post"];
file_sessions = ["premedita"; "premedita"; "posmedita"; "posmedita"];
conditions = ["MF"; "MW"; "MF"; "MW"];
tasks = ["slMedita"; "restCE02"; "slMedita"; "restCE02"];

output_dir = fullfile(base_dir, "results", "band_power", "all_subjects");
if ~isfolder(output_dir)
    mkdir(output_dir);
end

% 記録用
% -> 以下3つをつなげてlogファイルで出力する

% 被験者分のセルを作る（セルは内部にtable, 構造体、何でも入れれる）
subject_tables = cell(numel(subject_ids), 1);
% 処理ステータスの保存　最初は全員pending それをsubject_ids x 1
status = repmat("pending", numel(subject_ids), 1);
% メモの詳細：理由、エラー分入れるよう
details = strings(numel(subject_ids), 1);

%% 2. 被験者ごとに4条件を処理する

for k = 1:numel(subject_ids)
    subject_id = subject_ids(k);
    fprintf('\n[%d/%d] %s\n', k, numel(subject_ids), char(subject_id));

    set_names = subject_id + "_ses-" + file_sessions + "_task-" + ...
        tasks + "_eeg_preproc_icrm.set";
    set_files = fullfile(base_dir, "data", "processed", subject_id, sessions, set_names);

    % 4条件がそろう人だけ処理し、不足ファイルはログに記録する。
    missing = ~isfile(set_files);
    % もし、不足1つでもあれば
    if any(missing)
        status(k) = "missing_set"; % ファイル不足状態にする
        % かけてるファイル名の間を|でつないで出力
        details(k) = strjoin(set_names(missing), " | ");
        continue
    end

    subject_dir = fullfile(output_dir, subject_id);
    mat_files = fullfile(subject_dir, subject_id + "_" + sessions + "_" + conditions + ".mat");
    summaries = cell(4, 1);

    try
        for j = 1:4
            fprintf('  %s / %s\n', char(sessions(j)), char(tasks(j)));
            epoch_data = run_epoch_band_power(set_files(j), mat_files(j));

            % 今回は全エポックで集約する。元の値はMATに保存されている。
            summaries{j} = summarize_band_power(epoch_data);
        end

        result = calc_band_power_differences( ...
            summaries{1}, summaries{2}, summaries{3}, summaries{4});

        % 320行になってない、fczがあるときエラー
        assert(height(result) == 64 * 5 && ~any(strcmpi(result.channel, "FCz")), ...
            'FCzを除いた64電極 × 5帯域の差分表になっていません。');
        % 列名にミスがあるときエラー　エラーでたら、calc_band_power_differencesにミスがある
        assert(all(ismember(["mean_pre_mf", "mean_pre_mw", "mean_post_mf", "mean_post_mw", ...
            "sd_pre_mf", "sd_pre_mw", "sd_post_mf", "sd_post_mw"], ...
            string(result.Properties.VariableNames))), ...
            '平均とSDを出力する最新版の calc_band_power_differences.m が必要です。');

        % 全員分を縦につないでも、どの被験者の行か分かるようにする
        % height(result)で64 x 5=320
        % resultの左にsubject_idを並べる
        % 320行分同じ人の名前を書いてる repmatでsubject_idをheight(result) x
        % 1分並べてる
        result = addvars(result, repmat(subject_id, height(result), 1), ...
            'Before', 1, 'NewVariableNames', 'subject_id');
        writetable(result, fullfile(subject_dir, subject_id + "_differences.csv"));
        % 全員分つなげるためにsubject_tables{k}にいれる
        subject_tables{k} = result;
        status(k) = "ok";

    catch problem
        status(k) = "error";
        details(k) = string(problem.message);
        warning('%s の処理に失敗しました: %s', char(subject_id), problem.message);
    end
end

%% 3. 成功した被験者をまとめる

run_log = table(subject_ids, status, details, ...
    'VariableNames', {'subject_id', 'status', 'details'});
writetable(run_log, fullfile(output_dir, "processing_log.csv"));

succeeded = status == "ok";
% 誰も成功してないとき
assert(any(succeeded), '成功した被験者がいません。processing_log.csv を確認してください。');
% 成功してるtablesを縦に並べてる
all_differences = vertcat(subject_tables{succeeded});
writetable(all_differences, fullfile(output_dir, "all_subjects_differences.csv"));
fprintf('\n成功 %d/%d人、合計 %d行\n', nnz(succeeded), numel(subject_ids), height(all_differences));
