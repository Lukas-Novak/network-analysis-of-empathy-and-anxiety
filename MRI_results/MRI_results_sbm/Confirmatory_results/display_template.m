%-----------------------------------------------------------------------
% Job saved on 07-Nov-2023 13:36:03 by cfg_util (rev $Rev: 7345 $)
% spm SPM - SPM12 (7771)
% cfg_basicio BasicIO - Unknown
%-----------------------------------------------------------------------
clear matlabbatch
matlabbatch{1}.spm.util.disp.data = {'C:\Program Files\MATLAB\R2021a\spm12\atlas\cat12_Schaefer2018_600Parcels_17Networks_order.nii,1'};
disp("Regression finishes")
spm_jobman('run', matlabbatch)
