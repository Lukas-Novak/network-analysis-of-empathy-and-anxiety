% Setting environmental variables
path_to_removal = regexprep(pwd,'MRI_VBM_full_results','');
directories.rdir_perp = regexprep(path_to_removal, '\\MRI_results.*', '');
directories.rdir = regexprep(directories.rdir_perp, '\\+$', '\');
directories.wdir = 'Data\MRI_data'; % directory where subject data kept
%-----------------------------------------------------------------------

% Reading data from study subjects who have valid both MRI and behavioral data
subs_behavioral = importdata(fullfile(directories.rdir, 'Data/MRI_data/codes_to_process.txt'))';%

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

clear matlabbatch
matlabbatch{1}.spm.tools.cat.factorial_design.dir = {fullfile(directories.rdir,'\MRI_results\MRI_results_vbm\MRI_results_full')};
matlabbatch{1}.spm.tools.cat.factorial_design.des.mreg.scans = all_subject_paths(~cellfun(@(x) contains(x, '3429B') || contains(x, '3175B'), all_subject_paths));
% Age as a covariate
matlabbatch{1}.spm.tools.cat.factorial_design.des.mreg.mcov.c = importdata(fullfile(directories.rdir, 'Data/Behavioral_data/aggregated_data/age.txt'));
matlabbatch{1}.spm.tools.cat.factorial_design.des.mreg.mcov.cname = 'Age';
matlabbatch{1}.spm.tools.cat.factorial_design.des.mreg.mcov.iCC = 1;
% Empathy as a main predictor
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
matlabbatch{1}.spm.tools.cat.stools.SPM.spmmat = {fullfile(directories.rdir,'\MRI_results\MRI_results_vbm\MRI_results_full\SPM.mat')};
spm_jobman('run', matlabbatch);


%% All covariates FWE correction - no significnat results
%-----------------------------------------------------------------------
% Job saved on 26-Jul-2023 17:02:41 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
clear matlabbatch
matlabbatch{1}.spm.stats.con.spmmat = {fullfile(directories.rdir,'\MRI_results\MRI_results_vbm\MRI_results_full\SPM.mat')};
matlabbatch{1}.spm.stats.con.consess{1}.fcon.name = 'TEQ';
matlabbatch{1}.spm.stats.con.consess{1}.fcon.weights = [0 1 0 0]; % in contrast matrix 1 is indicating regressor to which we want to see an effect; all zeros here indicates that these variables are controlled
matlabbatch{1}.spm.stats.con.consess{1}.fcon.sessrep = 'none';
matlabbatch{1}.spm.stats.con.delete = 0;
matlabbatch{2}.spm.stats.results.spmmat = {fullfile(directories.rdir,'\MRI_results\MRI_results_vbm\MRI_results_full\SPM.mat')};
matlabbatch{2}.spm.stats.results.conspec.titlestr = '';
matlabbatch{2}.spm.stats.results.conspec.contrasts = 1;
matlabbatch{2}.spm.stats.results.conspec.threshdesc = 'FWE';
matlabbatch{2}.spm.stats.results.conspec.thresh = 0.001;
% Expected Number of Voxels per Cluster
matlabbatch{1}.spm.stats.results.conspec.extent = 3;
matlabbatch{2}.spm.stats.results.conspec.conjunction = 1;
matlabbatch{2}.spm.stats.results.conspec.mask.none = 1;
matlabbatch{2}.spm.stats.results.units = 1;
matlabbatch{2}.spm.stats.results.print = 'pdf';
matlabbatch{2}.spm.stats.results.export{1}.ps = true;
matlabbatch{2}.spm.stats.results.export{2}.tspm.basename = 'results_regression_full';
matlabbatch{2}.spm.stats.results.export{3}.jpg = true;
spm_jobman('run', matlabbatch);
clear matlabbatch

promptMessage = sprintf('Type "cancel" if you want to avoid problems and run lines below in command window');
button = questdlg(promptMessage, 'Continue', 'Continue', 'Cancel', 'Continue');
if strcmpi(button, 'Cancel')
  return; % Or break or continue
end

%%
%% Regression analysis with all covariates but no FWE correction was applyed!!!
%----------------------------------------------------------------------
% these files should be runned from matlab_scripts_dir !!!!

clear matlabbatch
run(fullfile(regexprep(pwd,'Matlab_scripts',''),"/MRI_results/MRI_results_not_corrected/MRI_results_not_corrected.m"))
spm_jobman('run', matlabbatch);
%-------------------------------------------------------------------------------------------------------------

%%
%% Regression analysis using only Allocentric memory performance as a covariate however, code errors occured 
%----------------------------------------------------------------------
% these files should be runned from matlab_scripts_dir !!!!!
% regression with allocentric memory as a single perdictor 
% hyppocampus is related to allocentric memory performance however, there
% are errors which are provided in code:

clear matlabbatch
run(fullfile(regexprep(pwd,'Matlab_scripts',''),"/MRI_results/MRI_results_allo_alone/allocentric_allone.m"))
spm_jobman('run', matlabbatch);
%-------------------------------------------------------------------------------------------------------------

%%
%% Regression analysis using only Allocentric memory performance and TIV as a covariates however, no results were signnificant
%----------------------------------------------------------------------
% these files should be runned from matlab_scripts_dir !!!!!
% regression with allocentric memory as a single perdictor 
% hyppocampus is related to allocentric memory performance however, there
% are errors which are provided in code:

clear matlabbatch
run(fullfile(regexprep(pwd,'Matlab_scripts',''),"/MRI_results/MRI_results_TIV_and_allo/MRI_results_TIV_and_allo.m"))
spm_jobman('run', matlabbatch);
%-