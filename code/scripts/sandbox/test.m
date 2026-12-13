
base_dir =  'C:\MATLAB\focused-attention-meditation-eeg-analysis';

T = readtable(fullfile(base_dir,"participants_both_done.tsv"), ...
    "FileType","text", ...
    "Delimiter", "\t");

reason = strings(height(T),1);

memo = strings(height(T),1);

subject_id = T.participant_id;

QC = table(subject_id, reason,memo);

writetable(QC, fullfile(base_dir, "mome_remove.xlsx"));