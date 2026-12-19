# ディレクトリ構成

```
.
├── .hf_download/
│   ├── .cache/
│   │   └── huggingface/
│   │       ├── download/
│   │       │   └── derivatives/
│   │       │       └── eeglab_preproc/
│   │       │           ├── sub-001/
│   │       │           │   ├── ses-posmedita/
│   │       │           │   │   └── eeg/
│   │       │           │   │       ├── sub-001_ses-posmedita_task-restCE01_eeg_preproc_icrm.set.metadata
│   │       │           │   │       └── sub-001_ses-posmedita_task-slMedita_eeg_preproc_icrm.set.metadata
│   │       │           │   └── ses-premedita/
│   │       │           │       └── eeg/
│   │       │           │           ├── sub-001_ses-premedita_task-restCE01_eeg_preproc_icrm.set.metadata
│   │       │           │           └── sub-001_ses-premedita_task-slMedita_eeg_preproc_icrm.set.metadata
│   │       │           ├── sub-002/
│   │       │           │   ├── ses-posmedita/
│   │       │           │   │   └── eeg/
│   │       │           │   │       ├── sub-002_ses-posmedita_task-restCE01_eeg_preproc_icrm.set.metadata
│   │       │           │   │       └── sub-002_ses-posmedita_task-slMedita_eeg_preproc_icrm.set.metadata
│   │       │           │   └── ses-premedita/
│   │       │           │       └── eeg/
│   │       │           │           ├── sub-002_ses-premedita_task-restCE01_eeg_preproc_icrm.set.metadata
│   │       │           │           └── sub-002_ses-premedita_task-slMedita_eeg_preproc_icrm.set.metadata
│   │       │           └── sub-003/
│   │       │               ├── ses-posmedita/
│   │       │               │   └── eeg/
│   │       │               │       ├── sub-003_ses-posmedita_task-restCE01_eeg_preproc_icrm.set.metadata
│   │       │               │       └── sub-003_ses-posmedita_task-slMedita_eeg_preproc_icrm.set.metadata
│   │       │               └── ses-premedita/
│   │       │                   └── eeg/
│   │       │                       ├── sub-003_ses-premedita_task-restCE01_eeg_preproc_icrm.set.metadata
│   │       │                       └── sub-003_ses-premedita_task-slMedita_eeg_preproc_icrm.set.metadata
│   │       ├── .gitignore
│   │       └── CACHEDIR.TAG
│   └── derivatives/
│       └── eeglab_preproc/
│           ├── sub-001/
│           │   ├── ses-posmedita/
│           │   │   └── eeg/
│           │   └── ses-premedita/
│           │       └── eeg/
│           ├── sub-002/
│           │   ├── ses-posmedita/
│           │   │   └── eeg/
│           │   └── ses-premedita/
│           │       └── eeg/
│           └── sub-003/
│               ├── ses-posmedita/
│               │   └── eeg/
│               └── ses-premedita/
│                   └── eeg/
├── code/
│   ├── functions/
│   │   ├── wave_psd_topoplot/
│   │   │   ├── open_eegplot.m
│   │   │   ├── plot_current_psd.m
│   │   │   └── plot_current_topoplot.m
│   │   ├── calc_absolute_psd.m
│   │   ├── calc_band_power_differences.m
│   │   ├── calc_epoch_band_power.m
│   │   ├── calc_epoch_psd.m
│   │   ├── calc_mean_band_psd.m
│   │   ├── calc_relative_psd.m
│   │   ├── eeg_viewer.asv
│   │   ├── eeg_viewer.m
│   │   ├── export_band_psd.m
│   │   ├── find_base_dir.m
│   │   ├── inspect_epoch_band_power.m
│   │   ├── load_epoch_band_power.m
│   │   ├── plot_eeg_split.m
│   │   ├── plot_eeg_waveform.m
│   │   ├── plot_epoch_psd_grid.m
│   │   ├── preprocessed_eeg_viewer_app.m
│   │   ├── run_epoch_band_power.m
│   │   ├── run_ica_preprocessing.m
│   │   ├── save_epoch_band_power.m
│   │   ├── split_eeg_epochs.m
│   │   ├── split_epochs.m
│   │   └── summarize_band_power.m
│   └── scripts/
│       ├── 00_download/
│       │   ├── check_preica_files.py
│       │   ├── check_remote_preica_files.py
│       │   ├── download_preica.py
│       │   ├── download_sub01_03.py
│       │   ├── remote_missing_preica_files.csv
│       │   └── remote_preica_file_check.csv
│       ├── 01_data_check/
│       │   ├── check_downloaded_data.m
│       │   ├── check_set_data.m
│       │   ├── plot_raw_eeg_4condition.m
│       │   └── plot_raw_eeg_test.m
│       ├── 02_preprocessing/
│       │   ├── run_ica_all.asv
│       │   └── run_ica_all.m
│       ├── 03_psd/
│       │   ├── analysis_band_power.m
│       │   ├── check_wave_psd.m
│       │   ├── export_Fz_psd_3sub.m
│       │   ├── export_Fz_psd_bands.m
│       │   └── test_fz_psd_4condition.m
│       ├── 04_qc/
│       ├── 05_analysis/
│       │   ├── export_spss_band_psd.m
│       │   ├── run_all_subjects_band_power.asv
│       │   └── run_all_subjects_band_power.m
│       └── sandbox/
│           ├── LMM_practice/
│           │   ├── eeg_thi_repeated_sample.csv
│           │   ├── lmm.m
│           │   ├── memo.md
│           │   ├── region_thi x power.png
│           │   └── subject_lines.png
│           ├── output/
│           │   ├── wave_01.png
│           │   └── wave_02.png
│           ├── 被験者1分析/
│           │   ├── figure/
│           │   │   ├── Fz_psd/
│           │   │   │   ├── Fz_psd_ep1.jpg
│           │   │   │   ├── Fz_psd_ep10.jpg
│           │   │   │   ├── Fz_psd_ep11.jpg
│           │   │   │   ├── Fz_psd_ep12.jpg
│           │   │   │   ├── Fz_psd_ep13.jpg
│           │   │   │   ├── Fz_psd_ep14.jpg
│           │   │   │   ├── Fz_psd_ep15.jpg
│           │   │   │   ├── Fz_psd_ep16.jpg
│           │   │   │   ├── Fz_psd_ep17.jpg
│           │   │   │   ├── Fz_psd_ep18.jpg
│           │   │   │   ├── Fz_psd_ep19.jpg
│           │   │   │   ├── Fz_psd_ep2.jpg
│           │   │   │   ├── Fz_psd_ep20.jpg
│           │   │   │   ├── Fz_psd_ep21.jpg
│           │   │   │   ├── Fz_psd_ep22.jpg
│           │   │   │   ├── Fz_psd_ep23.jpg
│           │   │   │   ├── Fz_psd_ep3.jpg
│           │   │   │   ├── Fz_psd_ep4.jpg
│           │   │   │   ├── Fz_psd_ep5.jpg
│           │   │   │   ├── Fz_psd_ep6.jpg
│           │   │   │   ├── Fz_psd_ep7.jpg
│           │   │   │   ├── Fz_psd_ep8.jpg
│           │   │   │   └── Fz_psd_ep9.jpg
│           │   │   ├── Fz_wave/
│           │   │   │   ├── Fz_wave_ep1.jpg
│           │   │   │   ├── Fz_wave_ep10.jpg
│           │   │   │   ├── Fz_wave_ep11.jpg
│           │   │   │   ├── Fz_wave_ep12.jpg
│           │   │   │   ├── Fz_wave_ep13.jpg
│           │   │   │   ├── Fz_wave_ep14.jpg
│           │   │   │   ├── Fz_wave_ep15.jpg
│           │   │   │   ├── Fz_wave_ep16.jpg
│           │   │   │   ├── Fz_wave_ep17.jpg
│           │   │   │   ├── Fz_wave_ep18.jpg
│           │   │   │   ├── Fz_wave_ep19.jpg
│           │   │   │   ├── Fz_wave_ep2.jpg
│           │   │   │   ├── Fz_wave_ep20.jpg
│           │   │   │   ├── Fz_wave_ep21.jpg
│           │   │   │   ├── Fz_wave_ep22.jpg
│           │   │   │   ├── Fz_wave_ep23.jpg
│           │   │   │   ├── Fz_wave_ep3.jpg
│           │   │   │   ├── Fz_wave_ep4.jpg
│           │   │   │   ├── Fz_wave_ep5.jpg
│           │   │   │   ├── Fz_wave_ep6.jpg
│           │   │   │   ├── Fz_wave_ep7.jpg
│           │   │   │   ├── Fz_wave_ep8.jpg
│           │   │   │   └── Fz_wave_ep9.jpg
│           │   │   ├── Post MF/
│           │   │   │   └── Post MF_Ch1-20_ep1.png
│           │   │   ├── Post MW/
│           │   │   │   └── Post MW_Ch1-20_ep1.png
│           │   │   ├── Pre MF/
│           │   │   │   └── Pre MF_Ch1-20_ep1.png
│           │   │   ├── Pre MW/
│           │   │   │   └── Pre MW_Ch1-20_ep1.png
│           │   │   ├── pre_MW/
│           │   │   │   ├── Fz_psd/
│           │   │   │   │   ├── Fz_psd_ep1.jpg
│           │   │   │   │   ├── Fz_psd_ep10.jpg
│           │   │   │   │   ├── Fz_psd_ep11.jpg
│           │   │   │   │   ├── Fz_psd_ep12.jpg
│           │   │   │   │   ├── Fz_psd_ep13.jpg
│           │   │   │   │   ├── Fz_psd_ep14.jpg
│           │   │   │   │   ├── Fz_psd_ep15.jpg
│           │   │   │   │   ├── Fz_psd_ep16.jpg
│           │   │   │   │   ├── Fz_psd_ep17.jpg
│           │   │   │   │   ├── Fz_psd_ep18.jpg
│           │   │   │   │   ├── Fz_psd_ep19.jpg
│           │   │   │   │   ├── Fz_psd_ep2.jpg
│           │   │   │   │   ├── Fz_psd_ep20.jpg
│           │   │   │   │   ├── Fz_psd_ep21.jpg
│           │   │   │   │   ├── Fz_psd_ep22.jpg
│           │   │   │   │   ├── Fz_psd_ep23.jpg
│           │   │   │   │   ├── Fz_psd_ep3.jpg
│           │   │   │   │   ├── Fz_psd_ep4.jpg
│           │   │   │   │   ├── Fz_psd_ep5.jpg
│           │   │   │   │   ├── Fz_psd_ep6.jpg
│           │   │   │   │   ├── Fz_psd_ep7.jpg
│           │   │   │   │   ├── Fz_psd_ep8.jpg
│           │   │   │   │   └── Fz_psd_ep9.jpg
│           │   │   │   └── Fz_wave/
│           │   │   │       ├── Fz_wave_ep1.jpg
│           │   │   │       ├── Fz_wave_ep10.jpg
│           │   │   │       ├── Fz_wave_ep11.jpg
│           │   │   │       ├── Fz_wave_ep12.jpg
│           │   │   │       ├── Fz_wave_ep13.jpg
│           │   │   │       ├── Fz_wave_ep14.jpg
│           │   │   │       ├── Fz_wave_ep15.jpg
│           │   │   │       ├── Fz_wave_ep16.jpg
│           │   │   │       ├── Fz_wave_ep17.jpg
│           │   │   │       ├── Fz_wave_ep18.jpg
│           │   │   │       ├── Fz_wave_ep19.jpg
│           │   │   │       ├── Fz_wave_ep2.jpg
│           │   │   │       ├── Fz_wave_ep20.jpg
│           │   │   │       ├── Fz_wave_ep21.jpg
│           │   │   │       ├── Fz_wave_ep22.jpg
│           │   │   │       ├── Fz_wave_ep23.jpg
│           │   │   │       ├── Fz_wave_ep3.jpg
│           │   │   │       ├── Fz_wave_ep4.jpg
│           │   │   │       ├── Fz_wave_ep5.jpg
│           │   │   │       ├── Fz_wave_ep6.jpg
│           │   │   │       ├── Fz_wave_ep7.jpg
│           │   │   │       ├── Fz_wave_ep8.jpg
│           │   │   │       └── Fz_wave_ep9.jpg
│           │   │   └── sub-001/
│           │   │       ├── Post/
│           │   │       │   ├── MF/
│           │   │       │   │   └── wave/
│           │   │       │   │       ├── Post_MF_Ch01-20.png
│           │   │       │   │       ├── Post_MF_Ch21-40.png
│           │   │       │   │       ├── Post_MF_Ch41-60.png
│           │   │       │   │       └── Post_MF_Ch61-65.png
│           │   │       │   └── MW/
│           │   │       │       └── wave/
│           │   │       │           ├── Post_MW_Ch01-20.png
│           │   │       │           ├── Post_MW_Ch21-40.png
│           │   │       │           ├── Post_MW_Ch41-60.png
│           │   │       │           └── Post_MW_Ch61-65.png
│           │   │       └── Pre/
│           │   │           ├── MF/
│           │   │           │   └── wave/
│           │   │           │       ├── Pre_MF_Ch01-20.png
│           │   │           │       ├── Pre_MF_Ch21-40.png
│           │   │           │       ├── Pre_MF_Ch41-60.png
│           │   │           │       └── Pre_MF_Ch61-65.png
│           │   │           └── MW/
│           │   │               └── wave/
│           │   │                   ├── Pre_MW_Ch01-20.png
│           │   │                   ├── Pre_MW_Ch21-40.png
│           │   │                   ├── Pre_MW_Ch41-60.png
│           │   │                   └── Pre_MW_Ch61-65.png
│           │   ├── divide_epoches.m
│           │   ├── multi_wave.m
│           │   ├── plot_multichannel_wave.m
│           │   ├── plot_psd.m
│           │   ├── plot_wave.m
│           │   ├── sub01_wave_psd.m
│           │   ├── sub_001.m
│           │   ├── sub_001_test.m
│           │   └── test.m
│           ├── compare_fft_welch.m
│           ├── data_check.m
│           ├── EpilepsyEEGData.zip.html
│           ├── export2csv.m
│           ├── export_postMF_MW2csv.m
│           ├── export_preMF2csv.m
│           ├── export_preMW2csv.m
│           ├── fft_anaylisis.m
│           ├── MF_MW_psd.m
│           ├── plot_sub001_preica.m
│           ├── read_participants.m
│           ├── sub-001 ica check.m
│           ├── test.m
│           └── test_sub001_band_power.m
├── data/
│   ├── preprocessed/
│   │   ├── sub-001/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-001_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-001_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-001_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-001_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-001_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-001_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   ├── slMedita/
│   │   │   │   │   ├── sub-001_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-001_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   │   ├── sub-001_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-001_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-001_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-001_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-001_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-001_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-001_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-001_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-001_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-001_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       ├── slMedita/
│   │   │       │   ├── sub-001_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-001_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   │       ├── sub-001_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-001_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-001_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-001_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-002/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-002_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-002_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-002_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-002_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-002_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-002_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   ├── slMedita/
│   │   │   │   │   ├── sub-002_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-002_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   │   ├── sub-002_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-002_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-002_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-002_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-002_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-002_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-002_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-002_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-002_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-002_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       ├── slMedita/
│   │   │       │   ├── sub-002_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-002_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   │       ├── sub-002_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-002_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-002_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-002_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-003/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-003_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-003_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-003_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-003_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-003_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-003_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   ├── slMedita/
│   │   │   │   │   ├── sub-003_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-003_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   │   ├── sub-003_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-003_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-003_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-003_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-003_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-003_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-003_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-003_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-003_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-003_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       ├── slMedita/
│   │   │       │   ├── sub-003_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-003_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   │       ├── sub-003_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-003_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-003_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-003_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-004/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-004_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-004_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-004_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-004_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-004_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-004_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   ├── slMedita/
│   │   │   │   │   ├── sub-004_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-004_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   │   ├── sub-004_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-004_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-004_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-004_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-004_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-004_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-004_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-004_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-004_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-004_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       ├── slMedita/
│   │   │       │   ├── sub-004_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-004_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   │       ├── sub-004_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-004_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-004_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-004_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-005/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-005_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-005_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-005_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-005_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-005_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-005_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-005_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-005_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-005_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-005_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-005_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-005_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-005_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-005_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       ├── slMedita/
│   │   │       │   ├── sub-005_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-005_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   │       ├── sub-005_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       └── sub-005_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   ├── sub-006/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-006_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-006_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-006_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-006_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-006_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-006_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-006_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-006_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-006_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-006_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-006_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-006_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-006_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-006_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-006_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-006_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-007/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-007_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-007_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-007_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-007_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-007_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-007_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-007_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-007_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-007_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-007_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-007_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-007_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-007_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-007_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-007_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-007_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-008/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-008_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-008_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-008_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-008_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-008_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-008_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-008_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-008_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-008_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-008_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-008_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-008_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-008_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-008_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-008_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-008_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-009/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-009_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-009_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-009_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-009_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-009_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-009_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-009_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-009_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-009_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-009_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-009_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-009_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-009_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-009_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-009_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-009_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-010/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-010_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-010_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-010_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-010_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-010_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-010_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-010_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-010_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-010_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-010_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-010_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-010_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-010_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-010_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-010_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-010_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-011/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-011_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-011_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-011_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-011_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-011_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-011_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-011_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-011_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-011_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-011_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-011_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-011_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-011_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-011_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-011_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-011_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-012/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-012_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-012_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-012_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-012_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-012_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-012_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-012_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-012_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-012_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-012_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-012_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-012_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-012_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-012_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-012_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-012_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-013/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-013_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-013_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-013_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-013_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-013_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-013_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-013_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-013_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-013_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-013_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-013_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-013_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-013_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-013_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-013_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-013_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-014/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-014_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-014_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-014_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-014_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-014_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-014_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-014_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-014_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-014_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-014_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-014_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-014_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-014_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-014_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-014_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-014_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-015/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-015_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-015_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-015_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-015_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-015_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-015_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-015_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-015_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-015_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-015_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-015_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-015_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-015_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-015_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-015_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-015_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-016/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-016_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-016_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-016_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-016_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-016_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-016_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-016_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-016_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-016_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-016_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-016_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-016_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-016_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-016_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-016_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-016_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-017/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-017_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-017_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-017_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-017_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-017_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-017_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-017_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-017_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-017_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-017_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-017_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-017_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-017_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-017_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-017_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-017_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-018/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-018_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-018_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-018_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-018_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-018_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-018_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-018_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-018_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-018_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-018_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-018_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-018_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-018_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-018_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-018_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-018_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-019/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-019_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-019_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-019_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-019_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-019_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-019_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-019_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-019_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-019_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-019_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-019_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-019_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-019_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-019_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-019_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-019_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-020/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-020_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-020_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-020_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-020_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-020_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-020_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-020_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-020_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-020_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-020_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-020_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-020_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-020_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-020_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-020_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-020_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-021/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-021_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-021_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-021_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-021_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-021_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-021_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-021_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-021_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-021_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-021_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-021_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-021_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-021_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-021_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-021_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-021_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-022/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-022_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-022_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-022_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-022_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-022_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-022_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-022_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-022_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-022_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-022_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-022_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-022_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-022_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-022_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-022_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-022_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-023/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-023_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-023_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-023_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-023_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-023_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-023_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-023_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-023_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-023_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-023_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-023_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-023_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-023_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-023_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-023_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-023_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-024/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-024_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-024_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-024_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-024_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-024_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-024_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-024_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-024_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-024_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-024_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-024_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-024_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-024_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-024_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-024_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-024_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-025/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-025_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-025_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-025_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-025_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-025_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-025_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-025_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-025_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-025_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-025_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-025_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-025_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-025_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-025_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-025_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-025_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-026/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-026_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-026_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-026_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-026_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-026_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-026_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-026_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-026_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-026_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-026_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-026_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-026_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-026_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-026_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-026_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-026_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-027/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-027_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-027_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-027_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-027_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-027_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-027_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-027_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-027_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-027_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-027_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-027_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-027_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-027_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-027_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-027_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-027_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-028/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-028_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-028_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-028_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-028_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-028_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-028_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-028_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-028_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-028_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-028_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-028_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-028_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-028_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-028_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-028_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-028_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-029/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-029_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-029_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-029_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-029_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-029_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-029_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-029_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-029_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-029_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-029_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-029_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-029_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-029_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-029_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-029_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-029_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-030/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   ├── sub-030_ses-posmedita_task-Medita_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-030_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   ├── sub-030_ses-posmedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-030_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   ├── sub-030_ses-posmedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │   │   │   └── sub-030_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       ├── sub-030_ses-posmedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │   │       └── sub-030_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   ├── sub-030_ses-premedita_task-Medita_eeg_preproc_preica.fdt
│   │   │       │   └── sub-030_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   ├── sub-030_ses-premedita_task-restCE01_eeg_preproc_preica.fdt
│   │   │       │   └── sub-030_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   ├── sub-030_ses-premedita_task-restCE02_eeg_preproc_preica.fdt
│   │   │       │   └── sub-030_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           ├── sub-030_ses-premedita_task-slMedita_eeg_preproc_preica.fdt
│   │   │           └── sub-030_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-031/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-031_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-031_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-031_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-031_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-032/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-032_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-032_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-032_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-032_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-033/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-033_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-033_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-033_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-033_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-033_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-033_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-033_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-033_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-034/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-034_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-034_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-034_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-034_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-034_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-034_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-034_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-034_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-035/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-035_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-035_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-035_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-035_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-036/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-036_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-036_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-036_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-036_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-036_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-036_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-036_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-036_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-037/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-037_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-037_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-037_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-037_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-038/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-038_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-038_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-038_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-038_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-038_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-038_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-038_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-038_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-039/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-039_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-039_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-039_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-039_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-039_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-039_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-039_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-039_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-040/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-040_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-040_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-040_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-040_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-040_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-040_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-040_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-040_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-041/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-041_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-041_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-041_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-041_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-041_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-041_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-041_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-041_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-042/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-042_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-042_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-042_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-042_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-043/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-043_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-043_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-043_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-043_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-043_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-043_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-043_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-043_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-044/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-044_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-044_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-044_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-044_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-045/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-045_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-045_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-045_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-045_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-046/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-046_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-046_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-046_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-046_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-046_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-046_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-046_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-046_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-047/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-047_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-047_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-047_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-047_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-047_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-047_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-047_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-047_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-048/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-048_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-048_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-048_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-048_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-048_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-048_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-048_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-048_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-049/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-049_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-049_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-049_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-049_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-049_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-049_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-049_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-049_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-050/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-050_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-050_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-050_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-050_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-051/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-051_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-051_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-051_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-051_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-051_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-051_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-051_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-051_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-052/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-052_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-052_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-052_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-052_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-053/
│   │   │   ├── post/
│   │   │   │   ├── Medita/
│   │   │   │   │   └── sub-053_ses-posmedita_task-Medita_eeg_preproc_preica.set
│   │   │   │   ├── restCE01/
│   │   │   │   │   └── sub-053_ses-posmedita_task-restCE01_eeg_preproc_preica.set
│   │   │   │   ├── restCE02/
│   │   │   │   │   └── sub-053_ses-posmedita_task-restCE02_eeg_preproc_preica.set
│   │   │   │   └── slMedita/
│   │   │   │       └── sub-053_ses-posmedita_task-slMedita_eeg_preproc_preica.set
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-053_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-053_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-053_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-053_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-054/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-054_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-054_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-054_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-054_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-055/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-055_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-055_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-055_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-055_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-056/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-056_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-056_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-056_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-056_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-057/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-057_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-057_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-057_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-057_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-058/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-058_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-058_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-058_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-058_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-059/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-059_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-059_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-059_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-059_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-060/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-060_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-060_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-060_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-060_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-061/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-061_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-061_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-061_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-061_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-062/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-062_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-062_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-062_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-062_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-063/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-063_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-063_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-063_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-063_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-064/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-064_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-064_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-064_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-064_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-065/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-065_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-065_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-065_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-065_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-066/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-066_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-066_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-066_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-066_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-067/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-067_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-067_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-067_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-067_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-068/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-068_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-068_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-068_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-068_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-069/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-069_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-069_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-069_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-069_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-070/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-070_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-070_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-070_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-070_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-071/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-071_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-071_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-071_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-071_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-072/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-072_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-072_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-072_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-072_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-073/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-073_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-073_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-073_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       └── slMedita/
│   │   │           └── sub-073_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   ├── sub-074/
│   │   │   └── pre/
│   │   │       ├── Medita/
│   │   │       │   └── sub-074_ses-premedita_task-Medita_eeg_preproc_preica.set
│   │   │       ├── restCE01/
│   │   │       │   └── sub-074_ses-premedita_task-restCE01_eeg_preproc_preica.set
│   │   │       ├── restCE02/
│   │   │       │   └── sub-074_ses-premedita_task-restCE02_eeg_preproc_preica.set
│   │   │       ├── slMedita/
│   │   │       │   └── sub-074_ses-premedita_task-slMedita_eeg_preproc_preica.set
│   │   │       ├── sub-074_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-074_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-074_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-074_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   └── ica_processing_log.csv
│   ├── processed/
│   │   ├── sub-001/
│   │   │   ├── post/
│   │   │   │   ├── sub-001_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-001_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-001_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-001_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-001_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-001_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-001_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-001_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-002/
│   │   │   ├── post/
│   │   │   │   ├── sub-002_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-002_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-002_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-002_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-002_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-002_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-002_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-002_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-003/
│   │   │   ├── post/
│   │   │   │   ├── sub-003_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-003_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-003_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-003_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-003_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-003_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-003_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-003_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-004/
│   │   │   ├── post/
│   │   │   │   ├── sub-004_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-004_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-004_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-004_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-004_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-004_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-004_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-004_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-005/
│   │   │   ├── post/
│   │   │   │   ├── sub-005_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-005_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-005_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-005_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-005_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-005_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-005_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-005_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-006/
│   │   │   ├── post/
│   │   │   │   ├── sub-006_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-006_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-006_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-006_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-006_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-006_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-006_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-006_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-007/
│   │   │   ├── post/
│   │   │   │   ├── sub-007_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-007_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-007_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-007_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-007_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-007_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-007_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-007_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-008/
│   │   │   ├── post/
│   │   │   │   ├── sub-008_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-008_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-008_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-008_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-008_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-008_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-008_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-008_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-009/
│   │   │   ├── post/
│   │   │   │   ├── sub-009_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-009_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-009_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-009_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-009_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-009_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-009_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-009_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-010/
│   │   │   ├── post/
│   │   │   │   ├── sub-010_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-010_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-010_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-010_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-010_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-010_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-010_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-010_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-011/
│   │   │   ├── post/
│   │   │   │   ├── sub-011_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-011_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-011_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-011_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-011_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-011_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-011_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-011_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-012/
│   │   │   ├── post/
│   │   │   │   ├── sub-012_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-012_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-012_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-012_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-012_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-012_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-012_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-012_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-013/
│   │   │   ├── post/
│   │   │   │   ├── sub-013_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-013_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-013_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-013_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-013_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-013_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-013_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-013_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-014/
│   │   │   ├── post/
│   │   │   │   ├── sub-014_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-014_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-014_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-014_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-014_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-014_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-014_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-014_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-015/
│   │   │   ├── post/
│   │   │   │   ├── sub-015_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-015_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-015_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-015_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-015_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-015_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-015_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-015_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-016/
│   │   │   ├── post/
│   │   │   │   ├── sub-016_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-016_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-016_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-016_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-016_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-016_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-016_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-016_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-017/
│   │   │   ├── post/
│   │   │   │   ├── sub-017_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-017_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-017_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-017_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-017_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-017_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-017_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-017_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-018/
│   │   │   ├── post/
│   │   │   │   ├── sub-018_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-018_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-018_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-018_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-018_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-018_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-018_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-018_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-019/
│   │   │   ├── post/
│   │   │   │   ├── sub-019_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-019_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-019_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-019_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-019_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-019_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-019_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-019_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-020/
│   │   │   ├── post/
│   │   │   │   ├── sub-020_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-020_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-020_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-020_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-020_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-020_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-020_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-020_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-021/
│   │   │   ├── post/
│   │   │   │   ├── sub-021_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-021_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-021_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-021_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-021_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-021_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-021_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-021_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-022/
│   │   │   ├── post/
│   │   │   │   ├── sub-022_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-022_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-022_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-022_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-022_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-022_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-022_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-022_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-023/
│   │   │   ├── post/
│   │   │   │   ├── sub-023_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-023_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-023_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-023_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-023_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-023_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-023_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-023_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-024/
│   │   │   ├── post/
│   │   │   │   ├── sub-024_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-024_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-024_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-024_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-024_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-024_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-024_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-024_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-025/
│   │   │   ├── post/
│   │   │   │   ├── sub-025_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-025_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-025_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-025_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-025_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-025_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-025_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-025_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-026/
│   │   │   ├── post/
│   │   │   │   ├── sub-026_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-026_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-026_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-026_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-026_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-026_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-026_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-026_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-027/
│   │   │   ├── post/
│   │   │   │   ├── sub-027_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-027_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-027_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-027_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-027_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-027_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-027_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-027_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-028/
│   │   │   ├── post/
│   │   │   │   ├── sub-028_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-028_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-028_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-028_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-028_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-028_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-028_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-028_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-029/
│   │   │   ├── post/
│   │   │   │   ├── sub-029_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-029_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-029_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-029_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-029_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-029_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-029_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-029_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-030/
│   │   │   ├── post/
│   │   │   │   ├── sub-030_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-030_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-030_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-030_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-030_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-030_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-030_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-030_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-031/
│   │   │   └── pre/
│   │   │       ├── sub-031_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-031_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-031_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-031_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-032/
│   │   │   └── pre/
│   │   │       ├── sub-032_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-032_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-032_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-032_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-033/
│   │   │   ├── post/
│   │   │   │   ├── sub-033_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-033_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-033_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-033_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-033_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-033_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-033_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-033_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-034/
│   │   │   ├── post/
│   │   │   │   ├── sub-034_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-034_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-034_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-034_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-034_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-034_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-034_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-034_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-035/
│   │   │   └── pre/
│   │   │       ├── sub-035_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-035_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-035_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-035_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-036/
│   │   │   ├── post/
│   │   │   │   ├── sub-036_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-036_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-036_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-036_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-036_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-036_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-036_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-036_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-037/
│   │   │   └── pre/
│   │   │       ├── sub-037_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-037_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-037_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-037_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-038/
│   │   │   ├── post/
│   │   │   │   ├── sub-038_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-038_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-038_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-038_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-038_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-038_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-038_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-038_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-039/
│   │   │   ├── post/
│   │   │   │   ├── sub-039_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-039_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-039_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-039_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-039_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-039_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-039_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-039_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-040/
│   │   │   ├── post/
│   │   │   │   ├── sub-040_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-040_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-040_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-040_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-040_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-040_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-040_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-040_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-041/
│   │   │   ├── post/
│   │   │   │   ├── sub-041_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-041_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-041_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-041_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-041_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-041_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-041_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-041_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-042/
│   │   │   └── pre/
│   │   │       ├── sub-042_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-042_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-042_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-042_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-043/
│   │   │   ├── post/
│   │   │   │   ├── sub-043_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-043_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-043_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-043_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-043_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-043_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-043_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-043_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-044/
│   │   │   └── pre/
│   │   │       ├── sub-044_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-044_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-044_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-044_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-045/
│   │   │   └── pre/
│   │   │       ├── sub-045_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-045_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-045_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-045_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-046/
│   │   │   ├── post/
│   │   │   │   ├── sub-046_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-046_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-046_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-046_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-046_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-046_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-046_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-046_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-047/
│   │   │   ├── post/
│   │   │   │   ├── sub-047_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-047_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-047_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-047_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-047_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-047_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-047_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-047_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-048/
│   │   │   ├── post/
│   │   │   │   ├── sub-048_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-048_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-048_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-048_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-048_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-048_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-048_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-048_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-049/
│   │   │   ├── post/
│   │   │   │   ├── sub-049_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-049_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-049_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-049_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-049_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-049_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-049_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-049_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-050/
│   │   │   └── pre/
│   │   │       ├── sub-050_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-050_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-050_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-050_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-051/
│   │   │   ├── post/
│   │   │   │   ├── sub-051_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-051_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-051_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-051_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-051_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-051_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-051_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-051_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-052/
│   │   │   └── pre/
│   │   │       ├── sub-052_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-052_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-052_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-052_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-053/
│   │   │   ├── post/
│   │   │   │   ├── sub-053_ses-posmedita_task-Medita_eeg_preproc_icrm.set
│   │   │   │   ├── sub-053_ses-posmedita_task-restCE01_eeg_preproc_icrm.set
│   │   │   │   ├── sub-053_ses-posmedita_task-restCE02_eeg_preproc_icrm.set
│   │   │   │   └── sub-053_ses-posmedita_task-slMedita_eeg_preproc_icrm.set
│   │   │   └── pre/
│   │   │       ├── sub-053_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-053_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-053_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-053_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-054/
│   │   │   └── pre/
│   │   │       ├── sub-054_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-054_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-054_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-054_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-055/
│   │   │   └── pre/
│   │   │       ├── sub-055_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-055_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-055_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-055_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-056/
│   │   │   └── pre/
│   │   │       ├── sub-056_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-056_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-056_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-056_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-057/
│   │   │   └── pre/
│   │   │       ├── sub-057_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-057_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-057_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-057_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-058/
│   │   │   └── pre/
│   │   │       ├── sub-058_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-058_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-058_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-058_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-059/
│   │   │   └── pre/
│   │   │       ├── sub-059_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-059_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-059_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-059_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-060/
│   │   │   └── pre/
│   │   │       ├── sub-060_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-060_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-060_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-060_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-061/
│   │   │   └── pre/
│   │   │       ├── sub-061_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-061_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-061_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-061_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-062/
│   │   │   └── pre/
│   │   │       ├── sub-062_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-062_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-062_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-062_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-063/
│   │   │   └── pre/
│   │   │       ├── sub-063_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-063_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-063_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-063_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-064/
│   │   │   └── pre/
│   │   │       ├── sub-064_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-064_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-064_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-064_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-065/
│   │   │   └── pre/
│   │   │       ├── sub-065_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-065_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-065_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-065_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-066/
│   │   │   └── pre/
│   │   │       ├── sub-066_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-066_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-066_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-066_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-067/
│   │   │   └── pre/
│   │   │       ├── sub-067_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-067_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-067_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-067_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-068/
│   │   │   └── pre/
│   │   │       ├── sub-068_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-068_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-068_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-068_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-069/
│   │   │   └── pre/
│   │   │       ├── sub-069_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-069_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-069_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-069_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-070/
│   │   │   └── pre/
│   │   │       ├── sub-070_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-070_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-070_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-070_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-071/
│   │   │   └── pre/
│   │   │       ├── sub-071_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-071_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-071_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-071_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-072/
│   │   │   └── pre/
│   │   │       ├── sub-072_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-072_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-072_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-072_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-073/
│   │   │   └── pre/
│   │   │       ├── sub-073_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-073_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-073_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-073_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   ├── sub-074/
│   │   │   └── pre/
│   │   │       ├── sub-074_ses-premedita_task-Medita_eeg_preproc_icrm.set
│   │   │       ├── sub-074_ses-premedita_task-restCE01_eeg_preproc_icrm.set
│   │   │       ├── sub-074_ses-premedita_task-restCE02_eeg_preproc_icrm.set
│   │   │       └── sub-074_ses-premedita_task-slMedita_eeg_preproc_icrm.set
│   │   └── ica_processing_log.csv
│   └── raw/
├── docs/
│   └── remove_candidate_memo.md
├── figures/
│   ├── final/
│   ├── psd/
│   ├── qc/
│   ├── raw_eeg/
│   └── topoplot/
├── results/
│   ├── band_power/
│   │   ├── all_subjects/
│   │   │   ├── sub-001/
│   │   │   │   ├── sub-001_differences.csv
│   │   │   │   ├── sub-001_post_MF.mat
│   │   │   │   ├── sub-001_post_MW.mat
│   │   │   │   ├── sub-001_pre_MF.mat
│   │   │   │   └── sub-001_pre_MW.mat
│   │   │   ├── sub-002/
│   │   │   │   ├── sub-002_differences.csv
│   │   │   │   ├── sub-002_post_MF.mat
│   │   │   │   ├── sub-002_post_MW.mat
│   │   │   │   ├── sub-002_pre_MF.mat
│   │   │   │   └── sub-002_pre_MW.mat
│   │   │   ├── sub-003/
│   │   │   │   ├── sub-003_differences.csv
│   │   │   │   ├── sub-003_post_MF.mat
│   │   │   │   ├── sub-003_post_MW.mat
│   │   │   │   ├── sub-003_pre_MF.mat
│   │   │   │   └── sub-003_pre_MW.mat
│   │   │   ├── sub-004/
│   │   │   │   ├── sub-004_differences.csv
│   │   │   │   ├── sub-004_post_MF.mat
│   │   │   │   ├── sub-004_post_MW.mat
│   │   │   │   ├── sub-004_pre_MF.mat
│   │   │   │   └── sub-004_pre_MW.mat
│   │   │   ├── sub-005/
│   │   │   │   ├── sub-005_differences.csv
│   │   │   │   ├── sub-005_post_MF.mat
│   │   │   │   ├── sub-005_post_MW.mat
│   │   │   │   ├── sub-005_pre_MF.mat
│   │   │   │   └── sub-005_pre_MW.mat
│   │   │   ├── sub-006/
│   │   │   │   ├── sub-006_differences.csv
│   │   │   │   ├── sub-006_post_MF.mat
│   │   │   │   ├── sub-006_post_MW.mat
│   │   │   │   ├── sub-006_pre_MF.mat
│   │   │   │   └── sub-006_pre_MW.mat
│   │   │   ├── sub-007/
│   │   │   │   ├── sub-007_differences.csv
│   │   │   │   ├── sub-007_post_MF.mat
│   │   │   │   ├── sub-007_post_MW.mat
│   │   │   │   ├── sub-007_pre_MF.mat
│   │   │   │   └── sub-007_pre_MW.mat
│   │   │   ├── sub-008/
│   │   │   │   ├── sub-008_differences.csv
│   │   │   │   ├── sub-008_post_MF.mat
│   │   │   │   ├── sub-008_post_MW.mat
│   │   │   │   ├── sub-008_pre_MF.mat
│   │   │   │   └── sub-008_pre_MW.mat
│   │   │   ├── sub-009/
│   │   │   │   ├── sub-009_differences.csv
│   │   │   │   ├── sub-009_post_MF.mat
│   │   │   │   ├── sub-009_post_MW.mat
│   │   │   │   ├── sub-009_pre_MF.mat
│   │   │   │   └── sub-009_pre_MW.mat
│   │   │   ├── sub-010/
│   │   │   │   ├── sub-010_differences.csv
│   │   │   │   ├── sub-010_post_MF.mat
│   │   │   │   ├── sub-010_post_MW.mat
│   │   │   │   ├── sub-010_pre_MF.mat
│   │   │   │   └── sub-010_pre_MW.mat
│   │   │   ├── sub-011/
│   │   │   │   ├── sub-011_differences.csv
│   │   │   │   ├── sub-011_post_MF.mat
│   │   │   │   ├── sub-011_post_MW.mat
│   │   │   │   ├── sub-011_pre_MF.mat
│   │   │   │   └── sub-011_pre_MW.mat
│   │   │   ├── sub-012/
│   │   │   │   ├── sub-012_differences.csv
│   │   │   │   ├── sub-012_post_MF.mat
│   │   │   │   ├── sub-012_post_MW.mat
│   │   │   │   ├── sub-012_pre_MF.mat
│   │   │   │   └── sub-012_pre_MW.mat
│   │   │   ├── sub-013/
│   │   │   │   ├── sub-013_differences.csv
│   │   │   │   ├── sub-013_post_MF.mat
│   │   │   │   ├── sub-013_post_MW.mat
│   │   │   │   ├── sub-013_pre_MF.mat
│   │   │   │   └── sub-013_pre_MW.mat
│   │   │   ├── sub-014/
│   │   │   │   ├── sub-014_differences.csv
│   │   │   │   ├── sub-014_post_MF.mat
│   │   │   │   ├── sub-014_post_MW.mat
│   │   │   │   ├── sub-014_pre_MF.mat
│   │   │   │   └── sub-014_pre_MW.mat
│   │   │   ├── sub-015/
│   │   │   │   ├── sub-015_differences.csv
│   │   │   │   ├── sub-015_post_MF.mat
│   │   │   │   ├── sub-015_post_MW.mat
│   │   │   │   ├── sub-015_pre_MF.mat
│   │   │   │   └── sub-015_pre_MW.mat
│   │   │   ├── sub-016/
│   │   │   │   ├── sub-016_differences.csv
│   │   │   │   ├── sub-016_post_MF.mat
│   │   │   │   ├── sub-016_post_MW.mat
│   │   │   │   ├── sub-016_pre_MF.mat
│   │   │   │   └── sub-016_pre_MW.mat
│   │   │   ├── sub-017/
│   │   │   │   ├── sub-017_differences.csv
│   │   │   │   ├── sub-017_post_MF.mat
│   │   │   │   ├── sub-017_post_MW.mat
│   │   │   │   ├── sub-017_pre_MF.mat
│   │   │   │   └── sub-017_pre_MW.mat
│   │   │   ├── sub-018/
│   │   │   │   ├── sub-018_differences.csv
│   │   │   │   ├── sub-018_post_MF.mat
│   │   │   │   ├── sub-018_post_MW.mat
│   │   │   │   ├── sub-018_pre_MF.mat
│   │   │   │   └── sub-018_pre_MW.mat
│   │   │   ├── sub-019/
│   │   │   │   ├── sub-019_differences.csv
│   │   │   │   ├── sub-019_post_MF.mat
│   │   │   │   ├── sub-019_post_MW.mat
│   │   │   │   ├── sub-019_pre_MF.mat
│   │   │   │   └── sub-019_pre_MW.mat
│   │   │   ├── sub-020/
│   │   │   │   ├── sub-020_differences.csv
│   │   │   │   ├── sub-020_post_MF.mat
│   │   │   │   ├── sub-020_post_MW.mat
│   │   │   │   ├── sub-020_pre_MF.mat
│   │   │   │   └── sub-020_pre_MW.mat
│   │   │   ├── sub-021/
│   │   │   │   ├── sub-021_differences.csv
│   │   │   │   ├── sub-021_post_MF.mat
│   │   │   │   ├── sub-021_post_MW.mat
│   │   │   │   ├── sub-021_pre_MF.mat
│   │   │   │   └── sub-021_pre_MW.mat
│   │   │   ├── sub-022/
│   │   │   │   ├── sub-022_differences.csv
│   │   │   │   ├── sub-022_post_MF.mat
│   │   │   │   ├── sub-022_post_MW.mat
│   │   │   │   ├── sub-022_pre_MF.mat
│   │   │   │   └── sub-022_pre_MW.mat
│   │   │   ├── sub-023/
│   │   │   │   ├── sub-023_differences.csv
│   │   │   │   ├── sub-023_post_MF.mat
│   │   │   │   ├── sub-023_post_MW.mat
│   │   │   │   ├── sub-023_pre_MF.mat
│   │   │   │   └── sub-023_pre_MW.mat
│   │   │   ├── sub-024/
│   │   │   │   ├── sub-024_differences.csv
│   │   │   │   ├── sub-024_post_MF.mat
│   │   │   │   ├── sub-024_post_MW.mat
│   │   │   │   ├── sub-024_pre_MF.mat
│   │   │   │   └── sub-024_pre_MW.mat
│   │   │   ├── sub-025/
│   │   │   │   ├── sub-025_differences.csv
│   │   │   │   ├── sub-025_post_MF.mat
│   │   │   │   ├── sub-025_post_MW.mat
│   │   │   │   ├── sub-025_pre_MF.mat
│   │   │   │   └── sub-025_pre_MW.mat
│   │   │   ├── sub-026/
│   │   │   │   ├── sub-026_differences.csv
│   │   │   │   ├── sub-026_post_MF.mat
│   │   │   │   ├── sub-026_post_MW.mat
│   │   │   │   ├── sub-026_pre_MF.mat
│   │   │   │   └── sub-026_pre_MW.mat
│   │   │   ├── sub-027/
│   │   │   │   ├── sub-027_differences.csv
│   │   │   │   ├── sub-027_post_MF.mat
│   │   │   │   ├── sub-027_post_MW.mat
│   │   │   │   ├── sub-027_pre_MF.mat
│   │   │   │   └── sub-027_pre_MW.mat
│   │   │   ├── sub-028/
│   │   │   │   ├── sub-028_differences.csv
│   │   │   │   ├── sub-028_post_MF.mat
│   │   │   │   ├── sub-028_post_MW.mat
│   │   │   │   ├── sub-028_pre_MF.mat
│   │   │   │   └── sub-028_pre_MW.mat
│   │   │   ├── sub-029/
│   │   │   │   ├── sub-029_differences.csv
│   │   │   │   ├── sub-029_post_MF.mat
│   │   │   │   ├── sub-029_post_MW.mat
│   │   │   │   ├── sub-029_pre_MF.mat
│   │   │   │   └── sub-029_pre_MW.mat
│   │   │   ├── sub-030/
│   │   │   │   ├── sub-030_differences.csv
│   │   │   │   ├── sub-030_post_MF.mat
│   │   │   │   ├── sub-030_post_MW.mat
│   │   │   │   ├── sub-030_pre_MF.mat
│   │   │   │   └── sub-030_pre_MW.mat
│   │   │   ├── sub-033/
│   │   │   │   ├── sub-033_differences.csv
│   │   │   │   ├── sub-033_post_MF.mat
│   │   │   │   ├── sub-033_post_MW.mat
│   │   │   │   ├── sub-033_pre_MF.mat
│   │   │   │   └── sub-033_pre_MW.mat
│   │   │   ├── sub-034/
│   │   │   │   ├── sub-034_differences.csv
│   │   │   │   ├── sub-034_post_MF.mat
│   │   │   │   ├── sub-034_post_MW.mat
│   │   │   │   ├── sub-034_pre_MF.mat
│   │   │   │   └── sub-034_pre_MW.mat
│   │   │   ├── sub-036/
│   │   │   │   ├── sub-036_differences.csv
│   │   │   │   ├── sub-036_post_MF.mat
│   │   │   │   ├── sub-036_post_MW.mat
│   │   │   │   ├── sub-036_pre_MF.mat
│   │   │   │   └── sub-036_pre_MW.mat
│   │   │   ├── sub-038/
│   │   │   │   ├── sub-038_differences.csv
│   │   │   │   ├── sub-038_post_MF.mat
│   │   │   │   ├── sub-038_post_MW.mat
│   │   │   │   ├── sub-038_pre_MF.mat
│   │   │   │   └── sub-038_pre_MW.mat
│   │   │   ├── sub-039/
│   │   │   │   ├── sub-039_differences.csv
│   │   │   │   ├── sub-039_post_MF.mat
│   │   │   │   ├── sub-039_post_MW.mat
│   │   │   │   ├── sub-039_pre_MF.mat
│   │   │   │   └── sub-039_pre_MW.mat
│   │   │   ├── sub-040/
│   │   │   │   ├── sub-040_differences.csv
│   │   │   │   ├── sub-040_post_MF.mat
│   │   │   │   ├── sub-040_post_MW.mat
│   │   │   │   ├── sub-040_pre_MF.mat
│   │   │   │   └── sub-040_pre_MW.mat
│   │   │   ├── sub-041/
│   │   │   │   ├── sub-041_differences.csv
│   │   │   │   ├── sub-041_post_MF.mat
│   │   │   │   ├── sub-041_post_MW.mat
│   │   │   │   ├── sub-041_pre_MF.mat
│   │   │   │   └── sub-041_pre_MW.mat
│   │   │   ├── sub-043/
│   │   │   │   ├── sub-043_differences.csv
│   │   │   │   ├── sub-043_post_MF.mat
│   │   │   │   ├── sub-043_post_MW.mat
│   │   │   │   ├── sub-043_pre_MF.mat
│   │   │   │   └── sub-043_pre_MW.mat
│   │   │   ├── sub-046/
│   │   │   │   ├── sub-046_differences.csv
│   │   │   │   ├── sub-046_post_MF.mat
│   │   │   │   ├── sub-046_post_MW.mat
│   │   │   │   ├── sub-046_pre_MF.mat
│   │   │   │   └── sub-046_pre_MW.mat
│   │   │   ├── sub-047/
│   │   │   │   ├── sub-047_differences.csv
│   │   │   │   ├── sub-047_post_MF.mat
│   │   │   │   ├── sub-047_post_MW.mat
│   │   │   │   ├── sub-047_pre_MF.mat
│   │   │   │   └── sub-047_pre_MW.mat
│   │   │   ├── sub-048/
│   │   │   │   ├── sub-048_differences.csv
│   │   │   │   ├── sub-048_post_MF.mat
│   │   │   │   ├── sub-048_post_MW.mat
│   │   │   │   ├── sub-048_pre_MF.mat
│   │   │   │   └── sub-048_pre_MW.mat
│   │   │   ├── sub-049/
│   │   │   │   ├── sub-049_differences.csv
│   │   │   │   ├── sub-049_post_MF.mat
│   │   │   │   ├── sub-049_post_MW.mat
│   │   │   │   ├── sub-049_pre_MF.mat
│   │   │   │   └── sub-049_pre_MW.mat
│   │   │   ├── sub-051/
│   │   │   │   ├── sub-051_differences.csv
│   │   │   │   ├── sub-051_post_MF.mat
│   │   │   │   ├── sub-051_post_MW.mat
│   │   │   │   ├── sub-051_pre_MF.mat
│   │   │   │   └── sub-051_pre_MW.mat
│   │   │   ├── sub-053/
│   │   │   │   ├── sub-053_differences.csv
│   │   │   │   ├── sub-053_post_MF.mat
│   │   │   │   ├── sub-053_post_MW.mat
│   │   │   │   ├── sub-053_pre_MF.mat
│   │   │   │   └── sub-053_pre_MW.mat
│   │   │   ├── all_subjects_differences.csv
│   │   │   ├── all_subjects_differences_plot.csv
│   │   │   ├── EEG_QC.xlsx.csv
│   │   │   ├── processing_log.csv
│   │   │   └── 平均 t検定用.sav
│   │   ├── sub-001/
│   │   │   ├── 03_psd/
│   │   │   ├── 04_band_power_epochs/
│   │   │   └── 05_band_power_mean/
│   │   └── test_sub001/
│   │       ├── sub-001_differences.csv
│   │       ├── sub-001_post_MF.mat
│   │       ├── sub-001_post_MW.mat
│   │       ├── sub-001_pre_MF.mat
│   │       └── sub-001_pre_MW.mat
│   ├── preica_raw_waveform/
│   │   └── sub001/
│   │       ├── sub-001_ses-premedita_task-restCE01_eeg_preproc_preica_Ch01-20.png
│   │       ├── sub-001_ses-premedita_task-restCE01_eeg_preproc_preica_Ch21-40.png
│   │       ├── sub-001_ses-premedita_task-restCE01_eeg_preproc_preica_Ch41-60.png
│   │       └── sub-001_ses-premedita_task-restCE01_eeg_preproc_preica_Ch61-65.png
│   ├── psd/
│   │   ├── sub-001/
│   │   │   └── sub-001_Fz_psd.xlsx
│   │   ├── sub-002/
│   │   │   └── sub-002_Fz_psd.xlsx
│   │   └── sub-003/
│   │       └── sub-003_Fz_psd.xlsx
│   ├── qc/
│   ├── raw_waveform/
│   │   └── sub-001/
│   │       ├── sub-001_post_MF_Ch1-20.png
│   │       ├── sub-001_post_MW_Ch1-20.png
│   │       ├── sub-001_pre_MF_Ch1-20.png
│   │       └── sub-001_pre_MW_Ch1-20.png
│   └── statistics/
│       └── Fz_mean_psd_SPSS.xlsx
├── .gitignore
├── DIRECTORY_STRUCTURE.md
├── LICENSE
├── mome_remove.xlsx
├── participants.json
├── participants.tsv
├── participants_both_done.tsv
├── README.md
└── update_directory_structure.m
```
