# Readme

This study combines R code with Matlab code in the one processing pipeline. These steps needed for reprodude the study results are as follows:

1. Download `Behavioral_data` and `MRI_data` folders from google drive and unzip them in [Data](Data) directiry. If you have an access to hard drive with raw MRI data to the following: 
  
   a) open [mri.std.prepar.script.Rmd](mri.std.prepar.script.Rmd) and run all code until the chunk named: `Extraction_of_MRI_data`. After running this chunk, you should have MRI data extracted in [Data](Data) directory.  It is necessary that sublolder of `MRI_data` consists of folders of individual subjects (e.g. 3458B, 2879B etc) and not another subfolder called `MRI_data`.
   Running code until this chunk will also select codes of respondents having some data in TEQ and age variables and save them for futher processing in MATLAB.

3. In the next step, run `Segment_smooth_normalization_2` script, which can be found in the [Matlab_scripts](Matlab_scripts) directory. This script will do for you:
   1. Segmentaion - Splits gray matter (GM), white matter (WM) and cerebrospinal fluid (CSF).
   <!-- 2. Run DARTEL - it will create sample template - this is alternative and is applicable only if DARTEL template is used, currently it is not -->
   2. Extraction of Additional surface parameters (sulcus depth and gyrification)
   3. Resampling and smoothing of GYRIFICATION (23 mm filter used for smoothing)
   4. Resampling and smoothing of SULCUS DEPTH (12 mm filter used for smoothing)

4. Quality control of images
   1. In order to perform the first step of image quliaty control, there is need to examine individual image qulity using pdf files resulting from the previous step. This can be done by running chunked named `quality_control_of_mages` in `mri.std.prepar.script.Rmd` file.
   
4. There is need to smooth VBM data separatelly. This can be done using the `smoothing_of_VBM_data_and_TIV_estimate` that will smooth estimated gray matter volumes and that will also create a file with estimated Total Intracranial Volume (TIV).
   - After that, there is need to go back to `mri.std.prepar.script.Rmd` scipt and run chunk named `merging_tiv_to_df` that will merge TIV data to main data frame
   - It also extctracts VBM ROIs into a *MRI_results* directory
6. Regression analysis this step has the primary aim of a quality check:
   - a)  it consists of definition of independent variables and extracts data from text files consisting of values of these independat variables.
   - b) Consists of quality check of images.
      - after the last low quality respondents are identified, they must be excluded in `mri.std.prepar.script.Rmd`. In this R script, there is need to add codes of subject that we want to remove. These codes should be added to **every** relevant filter function excluding respondents in Rmd file e.g. `  filter(!Kod.fMRI1 %in% "3995B" & !Kod.fMRI1 %in% "4045B" & !Kod.fMRI1 %in% "3993B" & !Kod.fMRI1 %in% "4000B" & !Kod.fMRI1 %in% "3429B" & !Kod.fMRI1 %in% "3175B")`
      - after these respondents are filtered out, there is need to knit `mri.std.prepar.script.Rmd` producing updated txt files files with filered codes
      - go back to `smoothing_of_VBM_data_and_TIV_estimate.m` script and rerun the code. Than, TIV values are estimated for reduced sampe.
   - c) after finish quality checking the regression analysis code in  `Regression_quality_check_VBM.m`  can be rurunned. Note that the step `b)`and `c)` can be repeated multiple simes untill all images of problematic subjects are removed.

- Results
   - 
   **VBM regression analyses**
   - [First regression (MRI_VBM_full_results) - whole brain](./neuroanatomical_bases_of_empathy/MRI_results/MRI_results_vbm/MRI_results_full/MRI_VBM_full_results.m):
      - Independent varibles: TEQ, Age, Gender, TIV
      - No significant relationship was found
      
  - **SBM regression analyses**
      - [First SBM regression (MRI_results_full) - whole brain](./neuroanatomical_bases_of_empathy/MRI_results/MRI_results_sbm/MRI_results_full/MRI_SBM_results_full.m):
        - Independent varibles: TEQ, Age, Gender
        - No significant relationship was found
      - [Second SBM rebression (MRI_results_full_no_FWE) - whole brain](./neuroanatomical_bases_of_empathy/MRI_results/MRI_results_sbm/MRI_results_full_no_FWE/MRI_SBM_results_full_no_FWE.m):
        - number of significant associations found
        - as this threshold was too high - likely producing a lot of false positives, we decreased it to `0.001` level
      - [Third SBM rebression (MRI_results_full_no_FWE_decreased_treshold) - whole brain](./neuroanatomical_bases_of_empathy/MRI_results/MRI_results_sbm/MRI_results_full_no_FWE_decreased_treshold/MRI_results_full_no_FWE_decreased_treshold.m):
        - only fiew areas remained significant
        - This is a final product of Exploratory analysis 
        - In order to make results more interpretable, there was need to convert results to correlation coefficient. For this               reason, unline in all other previous analyses, we did not use F-contrasts but T-contrasts instead. 
        - After switching to T-contrast assuming positive effect between empathy and cortical thickness
        (`matlabbatch{1}.spm.stats.con.consess{1}.tcon.weights = [0 0 0 1]`) no significant results were obtained.
        [MRI_results_full_t_plus_contrast](./neuroanatomical_bases_of_empathy/MRI_results/MRI_results_sbm/MRI_results_full_t_plus_contrast/MRI_results_full_t_plus_contrast.m)  As it was
        possible that instead of positive correlation there is a negative correlation between cortical thickness and empathy, we
        changed contrast assuming negative relationship (`matlabbatch{1}.spm.stats.con.consess{1}.tcon.weights = [0 0 0 -1]`).
        After this step, many significant associations emerged. 
  
 
8. Results reporting
   - a) after all previous steps are finished, the following file can be runned: `asd_allocentric_memory_vmb.R` and all tables and statistical calculations should be performed. However, it is important to note, that the only procedure which is not automated is **creation of figures**. This has to be done manually inside cat12 toolbox under: Results presentation → Surface overlay. 


# Regions of Interest Analysis (ROI) Notes

- It was critical to test our hypotheses in regions as similar as possible to those found in past research.
- For this reason, the following steps took place: 
   1) We extracted MNI coordinates from [previous studies](https://doi.org/10.1016/j.neubiorev.2010.10.009) examining the neural bases of empathy (bilateral insula (left: x = -42, y = 18, z = 0; right: x = 38, y = 24, z = -2) and the left ACC (x = -2, y = 24, z = 38)).
   2) Next, using the SPM12 Display function, we opened the Schaefer 2018 600 parcels atlas and wrote MNI coordinates in the mm window. After that, intensity values were displayed (see Figure below):
   <br>
   <br>

   ![](/Supplementary_materials/Figures/display_SPM.png)

   3) In the next step, we extracted the intensity value displayed in the figure above.
   4) Consequently, the [XML file](/Atlases/labels_cat12_Schaefer2018_600Parcels_17Networks_order.xml) containing a list of intensities was opened. 
   5) In this [XML file](/Atlases/labels_cat12_Schaefer2018_600Parcels_17Networks_order.xml), we found the corresponding intensity (e.g., 281) and also the corresponding name of the region in the Schaefer atlas (e.g., `17Networks_LH_DefaultB_PFCv_7`).
   6) Consequently, cortical measures of this anatomical region (e.g., `17Networks_LH_DefaultB_PFCv_7`) were used in further ROI analyses. 
   
   This approach provided a relative certainty that the analyzed region of interest (e.g., `17Networks_LH_DefaultB_PFCv_7`) in fact represents MNI coordinates from the [previous studies](https://doi.org/10.1016/j.neubiorev.2010.10.009) examining the neural bases of empathy.

# Labeling Regions in Exploratory Analyses 

## Overview
This part outlines the procedures using two Python scripts for extracting appropriate neuroanatomical labels based on intensities from XML files and mapping these intensities to MNI coordinates using NIfTI files.

## Table of Contents
1. [Extraction and Saving of Intensities from XML File](#extraction-and-saving-of-intensities-from-xml-file)
2. [Saving MNI Coordinates with Intensities](#saving-mni-coordinates-with-intensities)

## Extraction and Saving of Intensities from XML File
- In the first step, we copied the Schaefer 2018 atlas as an [XML file](/Atlases/labels_cat12_Schaefer2018_600Parcels_17Networks_order.xml) from the CAT12 toolbox directory in SPM to the present directory.
- Next, we extracted the following information from this [XML file](/Atlases/labels_cat12_Schaefer2018_600Parcels_17Networks_order.xml):
  - Intensities
  - Anatomical names from the Schaefer Atlas.

  Next, these pieces of information were stored in a [CSV file](/Atlases/Derivatives/XML_intensities.csv) for further processing.

## Saving MNI Coordinates with Intensities
- In the next step, we also loaded a [NIfTI image file](/Atlases/cat12_Schaefer2018_600Parcels_17Networks_order.nii) containing information about MNI coordinates of each neural area depicted in the Schaefer atlas.

### Spatial Mapping and Coordinate Transformation
- In the following step, we mapped intensity values to spatial indices from the NIfTI image.
- Next, we transformed indices to MNI coordinates using the affine matrix.
- Finally, intensity values and corresponding MNI coordinates were saved in a [CSV file](./Atlases/Derivatives/mni_coordinates.csv).

### Mapping MNI Coordinates to AAL 3 Atlas
- Based on intensity values, MNI coordinates and intensities from the [CSV file](./Atlases/Derivatives/mni_coordinates.csv) were merged with names of Schaefer cortical regions into a single file.
- In the last step, we used `label4MRI` in R to extract AAL 3 labels based on MNI coordinates and we relabeled names of regions using AAL 3.
