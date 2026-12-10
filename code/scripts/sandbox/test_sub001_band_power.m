%% sub-001の4条件で絶対帯域パワーの処理を確認する
% 保存先: code/scripts/sandbox/test_sub001_band_power.m
% EEGLABにパスを通してから、エディターの「実行」で全体を実行する。

%% 1. スクリプトの保存場所からプロジェクトのパスを作る

% mfilename:すべてのディレクトリ名を取得
% fileparts: 親、ファイル名、拡張子の3つに分ける
sandbox_dir = fileparts(mfilename('fullpath'));
base_dir = 'C:\MATLAB\focused-attention-meditation-eeg-analysis';
functions_dir = fullfile(base_dir, 'code', 'functions');


assert(isfolder(functions_dir), ...
    'このスクリプトを code/scripts/sandbox に置いて実行してください。');
addpath(functions_dir);
assert(~isempty(which('pop_loadset')), 'EEGLABにパスを通してください。');

%% 2. pre/post × MF/MW の入力をそろえる

subject_id = "sub-001";
sessions = ["pre"; "pre"; "post"; "post"];
file_sessions = ["premedita"; "premedita"; "posmedita"; "posmedita"];
conditions = ["MF"; "MW"; "MF"; "MW"];
tasks = ["slMedita"; "restCE02"; "slMedita"; "restCE02"];

set_names = subject_id + "_ses-" + file_sessions + "_task-" + ...
    tasks + "_eeg_preproc_icrm.set";
set_files = fullfile(base_dir, "data", "processed", subject_id, sessions, set_names);

% 計算前に4ファイルの存在を確認する。
missing = ~isfile(set_files);
assert(~any(missing), '入力ファイルが見つかりません。\n%s', ...
    strjoin(set_files(missing), newline));

%% 3. 1条件ずつ計算・保存し、読み直して集約する

% 通しテストの出力を通常の解析結果と分ける。
output_dir = fullfile(base_dir, "results", "band_power", "test_sub001");
mat_files = fullfile(output_dir, subject_id + "_" + sessions + "_" + conditions + ".mat");

% summaries{1}が1つ目のデータってこと
summaries = cell(4, 1); % 4 x 1の空セル 4つの中のそれぞれに表入れる
n_epochs = zeros(4, 1); % 縦4行 × 横1列の0配列　そこに数字入れる

% 仮に修正したいエポックがあるとき
% summarize_band_powerの第2引数で指定する
% 例えば、pre・MFのエポック2，5を外す
% 
% exclude_epoch_ids = {[2, 5]; []; []; []};
% 
% forループの中
%     summaries{k} = summarize_band_power(saved, exclude_epoch_ids{k});
%     n_epochs(k) = summaries{k}.n_epochs(1);  % 除外後の採用数

for k = 1:4
    fprintf("\n--- %s / %s (%s) ---\n", sessions(k), conditions(k), tasks(k));

    computed = run_epoch_band_power(set_files(k), mat_files(k));
    saved = load_epoch_band_power(mat_files(k));
    assert(isequaln(computed, saved), 'MATファイルの保存前後でデータが違います。');

    % まずは全エポックを採用する。(今後、SDによって除外するか？検討する)
    % エポック方向に集約してる。それをsummaries{k}に入れてる。
    summaries{k} = summarize_band_power(saved);
    % 全エポック数を保存する
    n_epochs(k) = numel(saved.epoch_id);
end

disp(table(sessions, conditions, tasks, n_epochs))

%% 4. 4条件の集約表から、条件差と前後変化を求める

% 明示した順序で渡す。FCzの除外は差分関数の中で行う。
differences = calc_band_power_differences( ...
    summaries{1}, summaries{2}, summaries{3}, summaries{4});

assert(height(differences) == 64 * 5, '差分表が64電極 × 5帯域になっていません。');
assert(~any(strcmpi(differences.channel, "FCz")), '差分表にFCzが残っています。');

% .matファイルのFzのalphaの1行を例えばで出してる。
disp(differences(strcmpi(differences.channel, "Fz") & ...
    differences.band == "alpha", :))
writetable(differences, fullfile(output_dir, "sub-001_differences.csv"));

fprintf("テスト完了: %d行の差分表を保存しました。\n", height(differences));
