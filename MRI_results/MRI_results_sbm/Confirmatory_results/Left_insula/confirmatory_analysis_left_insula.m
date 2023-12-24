% Setting environmental variables
path_to_removal = regexprep(pwd,'MRI_results_full_t_minus_contrast','');
directories.rdir_perp = regexprep(path_to_removal, '\\MRI_results.*', '');
directories.rdir = regexprep(directories.rdir_perp, '\\+$', '\');
directories.wdir = 'Data\MRI_data'; % directory where subject data kept
%-----------------------------------------------------------------------

% Label of Left_insula (281 intensity) in Schaffer atlass - 600 parcelations is: 17Networks_LH_DefaultB_PFCv_7

% Reading data from study subjects who have valid both MRI and behavioral data
subs_behavioral = importdata(fullfile(directories.rdir, 'Data/MRI_data/codes_to_process.txt'))';%

% Initialize a cell array to store paths for all subjects
all_subject_paths = cell(numel(subs_behavioral), 1);

for subIdx = 1:numel(subs_behavioral) % subject loop
    sub = subs_behavioral{subIdx}; % Use curly braces {} to access cell elements
    directories.sdir = sub; % Set the subject directory
    path_to_smwp1_images =spm_select('FPList', fullfile(directories.rdir, directories.wdir, directories.sdir, 'derivatives\CAT12.8.1_2000\surf'), '^s12.mesh.thickness.resampled_32k.ANAT-HiRes.*(gii)$');
    
    % Store the path in the cell array
    all_subject_paths{subIdx} = path_to_smwp1_images;
end

% Create a new cell array for transposed data
path_to_smwp1_images = cell(numel(subs_behavioral), 1);

% Transpose the data from the original cell array to the new one
for subIdx = 1:numel(subs_behavioral)
    path_to_smwp1_images{subIdx} = all_subject_paths{subIdx};
end

% Install cat12 atlases in SPM
cat_install_atlases

% Path to the Schaefer atlas
atlas_file = 'C:\Program Files\MATLAB\R2021a\spm12\atlas\cat12_Schaefer2018_600Parcels_17Networks_order.nii';

% Load the atlas
atlas_nii = spm_vol(atlas_file);
atlas_data = spm_read_vols(atlas_nii);

% Define the codes for your selected parcels
parcel_codes = [281]; % Parcel codes

% Create the mask
mask = ismember(atlas_data, parcel_codes);
%mask = ~mask;  % Invert the mask data, not the file name

% Save the mask
mask_nifti = atlas_nii; % Copy the header information
mask_nifti.fname = fullfile(directories.rdir, '\MRI_results\MRI_results_sbm\Confirmatory_results\Left_insula\schafer_mask.nii'); % Specify path for mask as a string
mask_file=mask_nifti.fname;
% Invert the mask: 1 for regions outside the specified parcels, 0 for the specified parcels
spm_write_vol(mask_nifti, mask);

clear matlabbatch
matlabbatch{1}.spm.stats.factorial_design.dir = {fullfile(directories.rdir,'\MRI_results\MRI_results_sbm\Confirmatory_results\Left_insula')};
matlabbatch{1}.spm.stats.factorial_design.des.mreg.scans = all_subject_paths;

% Applying the mask
matlabbatch{1}.spm.stats.factorial_design.masking.tm.tm_none = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.im = 1;
matlabbatch{1}.spm.stats.factorial_design.masking.em = {mask_file};

% Empathy as a main predictor
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov.c = importdata(fullfile(directories.rdir, 'Data/Behavioral_data/aggregated_data/TEQ.txt'));
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov.cname = 'Empathy';
matlabbatch{1}.spm.stats.factorial_design.des.mreg.mcov.iCC = 1;
matlabbatch{1}.spm.stats.factorial_design.des.mreg.incint = 1;

% Gender as a covariabe
matlabbatch{1}.spm.stats.factorial_design.cov(1).c = importdata(fullfile(directories.rdir, 'Data/Behavioral_data/aggregated_data/Gender.txt'));
matlabbatch{1}.spm.stats.factorial_design.cov(1).cname = 'Gender';
matlabbatch{1}.spm.stats.factorial_design.cov(1).iCFI = 1;
matlabbatch{1}.spm.stats.factorial_design.cov(1).iCC = 1;

% Age as a covariate
matlabbatch{1}.spm.stats.factorial_design.cov(2).c = importdata(fullfile(directories.rdir, 'Data/Behavioral_data/aggregated_data/age.txt'));
matlabbatch{1}.spm.stats.factorial_design.cov(2).cname = 'Age';
matlabbatch{1}.spm.stats.factorial_design.cov(2).iCFI = 1;
matlabbatch{1}.spm.stats.factorial_design.cov(2).iCC = 1;

matlabbatch{1}.spm.stats.factorial_design.multi_cov = struct('files', {}, 'iCFI', {}, 'iCC', {});
matlabbatch{1}.spm.stats.factorial_design.globalc.g_omit = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.gmsca.gmsca_no = 1;
matlabbatch{1}.spm.stats.factorial_design.globalm.glonorm = 1;
disp("Regression finishes")
spm_jobman('run', matlabbatch)

%%
% model estimation
%-----------------------------------------------------------------------
% Job saved on 26-Jul-2023 15:41:19 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
clear matlabbatch
matlabbatch{1}.spm.tools.cat.stools.SPM.spmmat = {fullfile(directories.rdir,'\MRI_results\MRI_results_sbm\Confirmatory_results\Left_insula\SPM.mat')};
spm_jobman('run', matlabbatch);
clear matlabbatch

%% All covariates FWE correction - no significnat results
%-----------------------------------------------------------------------
% Job saved on 26-Jul-2023 17:02:41 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
clear matlabbatch

%-----------------------------------------------------------------------
% Results Report (previously F contrastrast were used, however, now t
% contrasts are used. For this reason, we everywhere changed "f.con" for
% "t.con". 
%-----------------------------------------------------------------------
matlabbatch{1}.spm.stats.con.spmmat = {fullfile(directories.rdir,'\MRI_results\MRI_results_sbm\Confirmatory_results\Left_insula\SPM.mat')};
matlabbatch{1}.spm.stats.con.consess{1}.tcon.name = 'empathy';
matlabbatch{1}.spm.stats.con.consess{1}.tcon.weights = [0 0 0 -1];
matlabbatch{1}.spm.stats.con.consess{1}.tcon.sessrep = 'none';
matlabbatch{1}.spm.stats.con.delete = 1;
matlabbatch{2}.spm.stats.results.spmmat = {fullfile(directories.rdir,'\MRI_results\MRI_results_sbm\Confirmatory_results\Left_insula\SPM.mat')};
matlabbatch{2}.spm.stats.results.conspec.titlestr = '';
matlabbatch{2}.spm.stats.results.conspec.contrasts = 1;
matlabbatch{2}.spm.stats.results.conspec.threshdesc = 'none';
matlabbatch{2}.spm.stats.results.conspec.thresh = 0.001;
matlabbatch{2}.spm.stats.results.conspec.extent = 23; % expected vertices per cluster this was set after this script was runned first time 
matlabbatch{2}.spm.stats.results.conspec.conjunction = 1;
matlabbatch{2}.spm.stats.results.conspec.mask.none = 1;
matlabbatch{2}.spm.stats.results.units = 1;
matlabbatch{2}.spm.stats.results.export{1}.xls = true;
matlabbatch{2}.spm.stats.results.export{2}.csv = true;
matlabbatch{2}.spm.stats.results.export{3}.pdf = true;
spm_jobman('run', matlabbatch);
clear matlabbatch

% Transfrorm SPM_T surfaces
clear matlabbatch
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.data_T2x = {fullfile(directories.rdir,'\MRI_results\MRI_results_sbm\Confirmatory_results\Left_insula\spmT_0001.gii')};
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.conversion.sel = 3;
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.conversion.threshdesc.uncorr.thresh001 = 0.001; % change this if chaning threshold aboew
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.conversion.inverse = 1; 
matlabbatch{1}.spm.tools.cat.tools.T2x_surf.conversion.cluster.none = 1;
spm_jobman('run', matlabbatch);
clear matlabbatch
