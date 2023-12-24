#source("= ~/renv/library/R-4.3/x86_64-pc-linux-gnu/activate.R")
# make sure we have latest version of BiocManager
# renv::install("BiocManager", version =  '1.30.22')
system('sudo chown -R rstudio:rstudio /home/rstudio')

source("renv/activate.R")
setHook("rstudio.sessionInit", function(newSession) {
  if (is.null(rstudioapi::getActiveProject()))
    rstudioapi::openProject(stringr::str_subset(list.files(), "Rproj")) 
  else (message("Welcome to Project template created by Lukas Novak"))
}, action = "append")

# if you want to add credentials very time when push or pull type this command:
# system("git config --global --add safe.directory /home/rstudio")
# system("git switch master")
# system("git rebase")
# system("git remote set-url origin https://gitlab.com/lukas.novak/neuroanatomical_bases_of_empathy.git")
# system("git config --global user.email \"lukasjirinovak@gmail.com\"")
# system("git config --global user.name \"lukas.novak\"")

# if(!file.exists("Packages")) {
#   dir.create("Packages")
#   .libPaths(new = "Packages")
# } else {
#   print("Package file exists")
# }
# .libPaths(new = "Packages")
