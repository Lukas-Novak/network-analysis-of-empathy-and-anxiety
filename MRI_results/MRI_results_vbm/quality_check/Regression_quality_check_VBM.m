% Setting environmental variables
path_to_removal = regexprep(pwd,'quality_check','');
directories.rdir_perp = regexprep(path_to_removal, '\\MRI_results.*', '');
directories.rdir = regexprep(directories.rdir_perp, '\\+$', '\');
directories.wdir = 'Data\MRI_data'; % directory where subject data kept
%-----------------------------------------------------------------------
% Reading data from study subjects who have valid both MRI and behavioral data
subs_behavioral = importdata(fullfile(directories.rdir, 'Data/MRI_data/codes_to_process.txt'))';

% Initialize a cell array to store paths for all subjects
all_subject_paths = cell(numel(subs_behavioral), 1);

for subIdx = 1:numel(subs_behavioral) % subject loop
    sub = subs_behavioral{subIdx}; % Use curly braces {} to access cell elements
    directories.sdir = sub; % Set the subject directory
    path_to_smwp1_images = spm_select('FPList', fullfile(directories.rdir, directories.wdir, directories.sdir, 'derivatives\CAT12.8.1_2000\mri'), '^smwp1.*');
    
    % Store the path in the cell array
    all_subject_paths{subIdx} = path_to_smwp1_images;
end

% Create a new cell array for transposed data
path_to_smwp1_images = cell(numel(subs_behavioral), 1);

% Transpose the data from the original cell array to the new one
for subIdx = 1:numel(subs_behavioral)
    path_to_smwp1_images{subIdx} = all_subject_paths{subIdx};
end

% all_subject_paths(~cellfun(@(x) contains(x, '3933B') || contains(x, '3743B'), all_subject_paths));

clear matlabbatch
matlabbatch{1}.spm.tools.cat.factorial_design.dir = {fullfile(directories.rdir,'\MRI_results\MRI_results_vbm\quality_check')};
matlabbatch{1}.spm.tools.cat.factorial_design.des.mreg.scans = all_subject_paths(~cellfun(@(x) contains(x, '3429B') || contains(x, '3175B'), all_subject_paths));
% Age as a covariate
matlabbatch{1}.spm.tools.cat.factorial_design.des.mreg.mcov.c = importdata(fullfile(directories.rdir, 'Data/Behavioral_data/aggregated_data/age.txt'));
matlabbatch{1}.spm.tools.cat.factorial_design.des.mreg.mcov.cname = 'Age';
matlabbatch{1}.spm.tools.cat.factorial_design.des.mreg.mcov.iCC = 1;
% Empathy as a main effect variable
matlabbatch{1}.spm.tools.cat.factorial_design.cov(1).c = importdata(fullfile(directories.rdir, 'Data/Behavioral_data/aggregated_data/TEQ.txt'));
matlabbatch{1}.spm.tools.cat.factorial_design.cov(1).cname = 'Empathy';
matlabbatch{1}.spm.tools.cat.factorial_design.cov(1).iCFI = 1;
matlabbatch{1}.spm.tools.cat.factorial_design.cov(1).iCC = 1;
% Gender as a covariabe
matlabbatch{1}.spm.tools.cat.factorial_design.cov(1).c = importdata(fullfile(directories.rdir, 'Data/Behavioral_data/aggregated_data/Gender.txt'));
matlabbatch{1}.spm.tools.cat.factorial_design.cov(1).cname = 'Gender';
matlabbatch{1}.spm.tools.cat.factorial_design.cov(1).iCFI = 1;
matlabbatch{1}.spm.tools.cat.factorial_design.cov(1).iCC = 1;

matlabbatch{1}.spm.tools.cat.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
matlabbatch{1}.spm.tools.cat.factorial_design.masking.tm.tma.athresh = 0.1;
matlabbatch{1}.spm.tools.cat.factorial_design.masking.im = 1;
matlabbatch{1}.spm.tools.cat.factorial_design.masking.em = {''};
% Adding TIV as a covariate
matlabbatch{1}.spm.tools.cat.factorial_design.globals.g_ancova.global_uval = importdata(fullfile(directories.rdir, 'Data/MRI_data/aggregated_MRI_data/TIV_empathy_structural.txt'));
matlabbatch{1}.spm.tools.cat.factorial_design.check_SPM.check_SPM_zscore.do_check_zscore.use_unsmoothed_data = 1;
matlabbatch{1}.spm.tools.cat.factorial_design.check_SPM.check_SPM_zscore.do_check_zscore.adjust_data = 1;
matlabbatch{1}.spm.tools.cat.factorial_design.check_SPM.check_SPM_ortho = 1;
disp("Regression finishes")
spm_jobman('run', matlabbatch);

%%
% model estimation
%-----------------------------------------------------------------------
% Job saved on 26-Jul-2023 15:41:19 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
clear matlabbatch
matlabbatch{1}.spm.tools.cat.stools.SPM.spmmat = {fullfile(directories.rdir,'\MRI_results\MRI_results_vbm\quality_check\SPM.mat')};
spm_jobman('run', matlabbatch);


%%
%% Quality check prior analysis
% additonal quality check indicated that these two subjects have a very low
% image quliaty Raionale behind this check is depicted here: https://neuro-jena.github.io/cat12-help/#naming:~:text=Check%20design%20orthogonality%20and,for%20a%20detailed%20description.
% These two sbjects have to be removed: 3429B, 3175B.
% Thus R script was rerunned and these subjects were removed. Consequently, regression analysis was rerunned 

%uiwait(msgbox('This message will pause execution until you click OK'));

