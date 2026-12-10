function epoch_data = run_epoch_band_power(set_file, output_file)
%RUN_EPOCH_BAND_POWER 1つの前処理済み .set から絶対帯域パワーを保存する。
%
% Input:  set_file  元の .set のパス、output_file  保存先 .mat のパス
% Output: epoch_data  エポック別のパワーとメタデータ
%
% 使用例
%   epoch_data = run_epoch_band_power(set_file, "sub-001_pre_MF.mat");

    % EEGLABで波形を読み込み、全電極を10秒エポックに分ける。
    [folder, name, ext] = fileparts(string(set_file));
    EEG = pop_loadset('filename', char(name + ext), 'filepath', char(folder));
    [epochs, epoch_id, start_sample] = split_eeg_epochs(EEG, 10);
    [freq, psd_epochs] = calc_epoch_psd(epochs, EEG.srate);
    [band_power, bands] = calc_epoch_band_power(freq, psd_epochs);

    % QCで元波形に戻れるよう、開始サンプルと元ファイルも残す。
    epoch_data.band_power_epochs = band_power;
    epoch_data.bands = bands;
    epoch_data.channels = string({EEG.chanlocs.labels});
    epoch_data.epoch_id = epoch_id;
    epoch_data.epoch_start_sample = start_sample;
    epoch_data.source_set_file = string(set_file);
    epoch_data.sampling_rate = EEG.srate;
    epoch_data.epoch_samples = size(epochs, 2);

    save_epoch_band_power(output_file, epoch_data);
end
