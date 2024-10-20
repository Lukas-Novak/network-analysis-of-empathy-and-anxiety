# Use an RStudio image with the specific R version
FROM rocker/rstudio@sha256:7dcbb1850849e0640b8b0a9181789889d93da548f752a184831b678373631f30
LABEL maintainer="Lukas Novak <lukasjirinovak@gmail.com>"

# Note that conda and python environemnt can be successfully reproduced only on Windows machine as some pacages are only availible for Windows
## This is the reason, why lines related to python environemt are commented in this dockerfile

# Add rstudio user to sudoers with NOPASSWD
RUN echo "rstudio ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

# install necessary libraries
RUN apt-get update && apt-get install -y sudo \
    # Install pip
    #python3-pip \
    # Install Python tkinter for python
    #python3-tk \
    # Install python venv
    #python3-venv \
    # libgmp3-dev: Necessary for the 'gmp' R package
    # Dependency for high precision arithmetic (gmp package in R)
    libgmp3-dev \
    # libmpfr-dev: Necessary for the 'Rmpfr' R package
    # Dependency for multiple-precision floating-point computations (Rmpfr package in R)
    libmpfr-dev \
    # libcurl4-openssl-dev: Necessary for R packages like 'RCurl', 'httr'
    # Dependency for URL transfer library (RCurl, httr package in R)
    libcurl4-openssl-dev \
    # libblas-dev: Necessary for linear algebra operations
    # Dependency for Basic Linear Algebra Subprograms (used by packages like lme4)
    libblas-dev \
    # liblapack-dev: Necessary for linear algebra routines
    # Dependency for LAPACK (Linear Algebra PACKage) used in many R packages including lme4
    liblapack-dev \
    # build-essential: Provides compiler and related tools
    # Includes g++ (C++ compiler), make, and other utilities essential for building R packages
    build-essential \
    # cmake: Necessary for building and managing software (used by nloptr package)
    cmake \
    # libssl-dev: Necessary for R packages like 'openssl', 'httr'
    # Dependency for Secure Sockets Layer toolkit (openssl, httr package in R)
    libssl-dev \
    # libxml2-dev: Necessary for the 'XML', 'xml2' R packages
    # Dependency for XML processing (XML, xml2 package in R)
    libxml2-dev \
    # libudunits2-dev: Necessary for the 'units' R package
    # Dependency for unit conversion (units package in R)
    libudunits2-dev \
    # libgdal-dev: Necessary for the 'rgdal' R package
    # Dependency for Geospatial Data Abstraction Library (rgdal package in R)
    libgdal-dev \
    # libproj-dev: Necessary for the 'rgdal', 'proj4' R packages
    # Dependency for Cartographic projections library (rgdal, proj4 package in R)
    libproj-dev \
    # libgeos-dev: Necessary for the 'rgeos' R package
    # Dependency for Geometry Engine - Open Source (rgeos package in R)
    libgeos-dev \
    # libcairo2-dev: Necessary for R packages like 'Cairo', 'grDevices'
    # Dependency for 2D graphics library (Cairo, grDevices package in R)
    libcairo2-dev \
    # libxt-dev: Necessary for R packages that need X11 graphics capabilities
    # Dependency for X11 toolkit intrinsics library (Graphics related packages in R)
    libxt-dev \
    # zlib1g-dev: Necessary for R packages like 'zlibbioc', 'Rsamtools'
    # Dependency for compression library (zlibbioc, Rsamtools package in R)
    zlib1g-dev \
    # libbz2-dev: Necessary for R packages that handle bzip2-compressed files
    # Dependency for bzip2 compression library (File compression related packages in R)
    libbz2-dev \
    # liblzma-dev: Necessary for R packages that handle LZMA/XZ compression
    # Dependency for LZMA compression library (File compression related packages in R)
    liblzma-dev \
    # libmagick++-dev: Necessary for the 'magick' R package
    # Dependency for image processing and 2D rendering (magick package in R)
    libmagick++-dev \
    # libnlopt-dev: Necessary for the 'nloptr' R package
    # Dependency for nonlinear optimization (nloptr package in R)
    libnlopt-dev \
    # Install RCP eigen
    libgmp3-dev \
    # libharfbuzz-dev: Necessary for the 'textshaping' R package
    # Dependency for text shaping and rendering
    libharfbuzz-dev \
    # libfribidi-dev: Necessary for the 'textshaping' R package
    # Dependency for bidirectional text handling
    libfribidi-dev \
    # A system library needed by Miniconda
    #libglib2.0-0 \
    # A system library needed by Miniconda
    #libxext6 \
    # A system library needed by Miniconda
    #libsm6 \
    # A system library needed by Miniconda
    #libxrender1 \
    # 'wget' is used for downloading files from the internet.
    #wget \
    # 'bzip2' is a compression tool for bzip2 compressed file formats.
    #bzip2 \
    libncurses5 \
    # libncurses5: A library for terminal-based user interfaces
    # Dependency for text-based user interfaces, used in a variety of applications and tools
    libncurses5-dev \ 
    # libncurses5-dev: Development files for libncurses5
    # Necessary for compiling applications that use libncurses5 for terminal interfaces
    libncursesw5-dev \ 
    # libncursesw5-dev: Development files for wide-character handling in libncurses
    # Essential for compiling applications that need wide-character support in terminal interfaces
    libreadline-dev \
    # libreadline-dev: Development files for the readline library
    # Required for compiling applications that use readline for line-editing and history capabilities
    libglpk-dev \
    # libglpk necessary for installation of the igraph package in R - necessary for compiling parts of this R package
    # OpenGL libraries necessary for the 'rgl' package
    # libglu1-mesa-dev: Development files for the Mesa OpenGL Utility Library (GLU)
    # Required for the 'rgl' package in R, enabling 3D visualizations by providing essential GLU functionalities
    libglu1-mesa-dev \
    # freeglut3-dev: Development files for the FreeGLUT library
    # A free-software/open-source alternative to the OpenGL Utility Toolkit (GLUT), necessary for creating applications with a graphical user interface for OpenGL, which is used by the 'rgl' package
    freeglut3-dev \
    # mesa-common-dev: Common development files for the Mesa 3D Graphics Library
    # Provides the base for building applications that use Mesa's OpenGL implementation, crucial for any software requiring 3D graphics rendering, including the 'rgl' R package
    mesa-common-dev \
    # libglpk-dev: Development files for the GNU Linear Programming Kit (GLPK)
    # Essential for the 'igraph' package in R for solving linear programming (LP), mixed integer programming (MIP), and other related mathematical problems
    libglpk-dev \
    # GLPK (GNU Linear Programming Kit) necessary for 'igraph' package
    libglpk-dev \    
    git \
    # git: Distributed version control system
    tk-dev \
    # tk-dev: Development files for the Tk toolkit
    # Necessary for building applications with Tk graphical user interface components
    # Ends the current list of package installations and clears the local repository of retrieved package files to keep the Docker image size down
    && rm -rf /var/lib/apt/lists/*
#
# Downloads the Miniconda installer script for Linux.
# Miniconda is a minimal installer for Conda, a package manager and environment management system.
#&& wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh \
#
# Executes the downloaded Miniconda installer script.
# '-b' flag stands for batch mode, which allows for non-interactive installation.
# '-p' specifies the installation path for Miniconda.
#&& bash Miniconda3-latest-Linux-x86_64.sh -b -p /home/rstudio/miniconda \
#
# Removes the downloaded Miniconda installer script after installation.
# This is done to reduce the Docker image size.
#&& rm Miniconda3-latest-Linux-x86_64.sh

# Add app user to sudoers
#RUN adduser app sudo
#RUN echo "app ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

# Set the working directory to /home/app
WORKDIR /home/rstudio/

# Change ownership of all copied files
RUN sudo chown -R rstudio:rstudio /home/rstudio/ && chmod -R 777 /home/
RUN sudo chmod -R 777 /tmp/
#RUN sudo find . -type d \( -path './sys' -o -path './proc' -o -path './usr/share' -o -path './dev' \) -prune -o -exec chmod 777 {} +

# Change ownership of the /home/app directory to user 'app'
# RUN chown app:app -R /home/app

# Create a directory for R packages
# RUN mkdir -p /packages

# Set custom library path for R packages and install lme4 package
# RUN R -e '.libPaths("/home/app/packages")'

# install lme4 package separately as there are problems using instalation throuh renv
# RUN R -e 'install.packages("lme4", version = "1.1-34", repos="https://cloud.r-project.org", dependencies=TRUE)'

RUN ulimit -n 4096

# install remotes
# RUN R -e "install.packages('remotes',dependencies=TRUE, version = '2.4.2', upgrade = FALSE, repos='http://cran.rstudio.com/')"

# Define environment variables for renv and project
ENV RENV_VERSION 1.0.3
ENV RETICULATE_VERSION 1.34.0
ENV RSTUDIOAPI_VERSION 0.15.0
ENV RENV_WATCHDOG_ENABLED FALSE
ENV NAME neural_bases_of_empathy
# Set custom library path for renv
ENV RENV_PATHS_LIBRARY renv/library
# the path to an renv cache on the host machine
#ENV RENV_PATHS_CACHE_HOST=/renv_cache/cache

# the path to the cache within the container
#ENV RENV_PATHS_CACHE_CONTAINER=/renv/cache

# ENV RENV_PATHS_RENV = ~/renv/library/R-4.3/x86_64-pc-linux-gnu

# Provide consent for sharing anonymous data to improve renv package
# RUN sudo cd /home/rstudio/ R  -e "renv::consent(provided = TRUE)"

# Copy renv.lock
COPY renv.lock /home/rstudio/
# COPY environment.yml /home/app/environment.yml

# Change ownership of copied files
RUN chown -R rstudio:rstudio /home/rstudio/renv.lock

# renv activate
#RUN sudo cd /home/rstudio/ Rscript -e "renv::activate()"

# Restore the R packages using renv
# this currently does not wkrd as packages are not installed in image for a some reason (despite they are successfully insalled during image build)
#RUN sudo -u rstudio cd /home/rstudio/ Rscript -e "renv::restore()"

# Non-interactive renv::snapshot to save the 'lme4' package
# RUN Rscript -e "renv::snapshot(confirm = FALSE)"

# # Set PATH to include conda
# ENV PATH="/home/rstudio/miniconda/bin:${PATH}"

# # Create the Conda environment from the environment.yml file
# RUN conda env create -f /home/app/environment.yml

# RUN Rscript -e "reticulate::conda_create('r-reticulate', environment = '/home/app/environment.yml')"

# # Activate the Conda environment
# RUN echo "source activate r-reticulate" > ~/.bashrc
# ENV PATH="/home/app/miniconda/envs/r-reticulate/bin:${PATH}"

RUN sudo R -e "setwd('/home/rstudio')"

# Install renv from Cran at the specified version
RUN sudo cd /home/rstudio/ sudo -u rstudio Rscript -e "install.packages('renv', version = '${RENV_VERSION}')"

# Change ownership of the /home/rstudio directory to rstudio using R
RUN sudo R -e "system('sudo chown -R rstudio:rstudio /home/rstudio')"

# force = TRUE, restart = TRUE - this needs to be tested and thinked about
RUN sudo R -e "renv::init(load = TRUE)"

RUN chown -R rstudio:rstudio /home/rstudio/renv && chmod -R u+rwX /home/rstudio/renv

RUN sudo cd /home/rstudio/ sudo -u rstudio Rscript -e "renv::install('reticulate@${RETICULATE_VERSION}'); \
 reticulate::install_python(version = '3.10.13')"

RUN sudo cd /home/rstudio/ sudo -u rstudio Rscript -e "renv::install('rstudioapi@${RSTUDIOAPI_VERSION}'); \
    renv::isolate()"

# force = TRUE, restart = TRUE - this needs to be tested and thinked about
# RUN sudo R -e "renv::init(bare = FALSE)"
# if there is need to set condition on whether BiocManager is already installed, it is possible to use this: renv:::renv_bioconductor_init()
# https://github.com/rstudio/renv/issues/1300

# Change ownership and permissions of the renv library directory

# COPY environment.yml /home/rstudio/environment.yml

# RUN sudo R -e "setwd('/home/rstudio'); renv::init(bare = FALSE)"

# Installing miniconda in docker currently not work, there seems to be problems with paths and there is no easy way how to change them
# 7.445   Supplied path is not a conda binary: ÔÇś/home/rstudio/home/rstudio/miniconda3ÔÇÖ
# RUN sudo R -e "setwd('/home/rstudio'); reticulate::install_miniconda(path = './home/rstudio/miniconda3')"
# RUN sudo R -e "reticulate::conda_create(conda = './home/rstudio/miniconda3', envname = 'r-reticulate')"
# RUN sudo R -e "reticulate::py_config()"
#..................

# RUN sudo R -e "renv::init(bare = FALSE); \
#  reticulate::install_python(version = '3.10.13'); \
#  reticulate::install_miniconda(); \
#  reticulate::conda_create('r-reticulate', environment = 'environment.yml')"


# RUN sudo R -e "system("sudo RENV_PATHS_LIBRARY='/home/rstudio/renv/library/R-4.3/x86_64-pc-linux-gnu' Rscript -e 'renv::install(\"BiocManager\", version = \"1.30.22\")' && renv::isolate()")"
# Copy the current directory contents into the container at /home/app
# RUN sudo R -e "system('sudo RENV_PATHS_LIBRARY=\"/home/rstudio/renv/library/R-4.3/x86_64-pc-linux-gnu\" Rscript -e \"renv::install('BiocManager', version = '1.30.22')" && renv::isolate()')"

ENV R_LIBS_SITE /home/rstudio/renv/library/R-4.3/x86_64-pc-linux-gnu

# COPY . /home/rstudio/

# Expose the port RStudio will run on
EXPOSE 8583
