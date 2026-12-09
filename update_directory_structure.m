function output_file = update_directory_structure()
%UPDATE_DIRECTORY_STRUCTURE 現在のフォルダ構成をMarkdownに保存する。
%
% この関数はプロジェクト直下に置く。
% 実行するたびに、同じ場所の DIRECTORY_STRUCTURE.md を上書きする。
% Gitの管理用フォルダ .git は一覧から省く。

% MATLABの現在のフォルダに関係なく、この関数の置き場所を起点にする。
base_dir = fileparts(mfilename('fullpath'));
output_name = 'DIRECTORY_STRUCTURE.md';
output_file = fullfile(base_dir, output_name);

% 以前のMarkdownを上書きする。日本語のファイル名もUTF-8で保存する。
[file_id, message] = fopen(output_file, 'w', 'n', 'UTF-8');
if file_id == -1
    error('構成一覧を開けませんでした。\n%s\n%s', output_file, message);
end
close_file = onCleanup(@() fclose(file_id));

% Markdownのコードブロック内に、プロジェクト直下からのツリーを描く。
fprintf(file_id, '# ディレクトリ構成\n\n');
fprintf(file_id, '```\n.\n');
write_directory(file_id, base_dir, '');
fprintf(file_id, '```\n');

fprintf('更新しました: %s\n', output_file);
end

function write_directory(file_id, folder, prefix)
%WRITE_DIRECTORY フォルダの中身を書き、子フォルダにも同じ処理を行う。

entries = dir(folder);

% MATLABが返す現在・親フォルダと、Gitの管理用フォルダを除く。
excluded_names = {'.', '..', '.git'};
entries = entries(~ismember({entries.name}, excluded_names));

% フォルダを先に表示し、フォルダとファイルはそれぞれ名前順に並べる。
[~, name_order] = sort(lower(string({entries.name})));
entries = entries(name_order);
entries = [entries([entries.isdir]); entries(~[entries.isdir])];

for index = 1:numel(entries)
    entry = entries(index);

    % 最後の項目だけ枝を閉じる。子フォルダの字下げにも反映する。
    if index == numel(entries)
        branch = '└── ';
        child_prefix = [prefix, '    '];
    else
        branch = '├── ';
        child_prefix = [prefix, '│   '];
    end

    if entry.isdir
        fprintf(file_id, '%s%s%s/\n', prefix, branch, entry.name);
        child_folder = fullfile(folder, entry.name);
        write_directory(file_id, child_folder, child_prefix);
    else
        fprintf(file_id, '%s%s%s\n', prefix, branch, entry.name);
    end
end
end