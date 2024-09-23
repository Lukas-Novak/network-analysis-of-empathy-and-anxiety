
# Data Extraction and Mapping from XML and NIfTI Files

## Overview
This document outlines the procedures useing two Python scripts for extracting appropriate neuroanatomical labels based on intensities from XML files and mapping these intensities to MNI coordinates using NIfTI files.

## Table of Contents
1. [Extraction and Saving of Intensities from XML File](#extraction-and-saving-of-intensities-from-xml-file)
2. [Saving MNI Coordinates with Intensities](#saving-mni-coordinates-with-intensities)

## Extraction and Saving of Intensities from XML File
- In the first step, we coppied Schafer 2018 atlas as an [XML file](/Atlases/labels_cat12_Schaefer2018_600Parcels_17Networks_order.xml) from cat12 toolbox direcory in SPM to the present directory.
- Next we extracted from this [XML file](/Atlases/labels_cat12_Schaefer2018_600Parcels_17Networks_order.xml) the following infromation:  
  - intensities
  - anatomical name from Schafer Atlas.

  Next, these information were stored in [CSV file](/Atlases/Derivatives/XML_intensities.csv) for further processing.

## Saving MNI Coordinates with Intensities
- In the text step, we also loaded [NIfTI image file](/Atlases/cat12_Schaefer2018_600Parcels_17Networks_order.nii) containing informatin about MNI coordinates of each neural area depicted in Schafer atlas

### Spatial Mapping and Coordinate Transformation
- In the further step, we mapped intensity values to spatial indices from the NIfTI image.
- We transfored indices to MNI coordinates using the affine matrix.

### Data Compilation for Export
- Compiling intensity values and corresponding MNI coordinates into a list.

### CSV File Creation and Data Saving
- Creating and saving data to a new CSV file at [/Atlases/Derivatives/mni_coordinates.csv](./Atlases/Derivatives/mni_coordinates.csv).

### Final Confirmation
- Printing a confirmation message with the file path of the stored results.
