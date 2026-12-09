function base_dir = find_base_dir(markers, start_dir)
% 指定したファイル・フォルダがすべて存在する最寄りの親を返す。
% 例: base_dir = find_base_dir(["participants.tsv", "code", "data"]);
% 第2引数を省略すると MATLAB の現在のフォルダから探す。

arguments
    markers (1,:) string
    start_dir (1,1) string = string(pwd)
end

assert(~isempty(markers) && all(~ismissing(markers) & strlength(markers) > 0), ...
    'Specify at least one nonempty marker.');
[exists, attributes] = fileattrib(start_dir);
assert(exists && isscalar(attributes) && attributes.directory, ...
    'Start folder does not exist: %s', start_dir);

base_dir = string(attributes.Name);
while true
    paths = fullfile(base_dir, markers);
    if all(isfile(paths) | isfolder(paths))
        return
    end

    parent = string(fileparts(base_dir));
    if parent == "" || parent == base_dir
        error('No ancestor of %s contains all markers: %s', ...
            start_dir, strjoin(markers, ", "));
    end
    base_dir = parent;
end
end
