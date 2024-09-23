library("bootnet")
library("dplyr")
library("qgraph")
library("mice")
library("Cairo")

# Set to TRUE to enable bootstrapping (slow):
run_bootstraps <- FALSE

# Read data:
data <- read.csv("network.csv")

# Recode sex:
data$sex <- data$sex - 1

# Multiple imputation estimator function for mgm:
impute_estimator <- function(x, nImpute = 10, type, level){
        library("mice")
        library("bootnet")
        library("abind")
        library("mgm")
        
        # Impute missing data:
        miceres <- mice(x, m = nImpute, seed = 42, use.matcher = TRUE)
        
        # Results:
        graphs <- lapply(seq_len(nImpute), function(i){
                imp <- complete(miceres, i)
                
                # Estimate the network:
                net_dep <- estimateNetwork(imp, default = "mgm", type = type, level = level, 
                                           criterion  = "EBIC", rule="OR", tuning = 0.5,
                                           binarySign = TRUE)
                
                # Return graph:
                return(net_dep$graph)                
        })
        
        # Make array:
        array <- do.call(abind,c(graphs,list(along=3)))
        
        # Average and retain only edges included in all imputations:
        final <- apply(array,1:2,function(x){
                (mean(x!=0)>=0.9) * mean(x)
        })
        
        # Return:
        return(final)
}


#-----------------------------------------------------------------------------
# Network analysis 
#-----------------------------------------------------------------------------




# 1. Anxiety - COVID
# Variables to include:
anx <- c("diseaseseverity", "ICU", "chestdistress", "chestpain", "cough", "dizziness", "fatigue", 
         "dyspnea", "othersymptoms", 
         "A.Nervous",
         "A.Control.Worry", "A.Too.Much.Worry", "A.Relax", "A.Restless",
         "A.Irritable", "A.Afraid",
         "IMV", "corticosteroid","familyinfection", "familydeath",
         "age","sex")

# Create legend
groups_anx <- list(
        "COVID diseaseseverity" = 1,
        "ICU Admission" = 2,
        "COVID Symptoms" = 3:9,
        "Anxiety Symptoms" = 10:16,
        "Treatment" = 17:18,
        "Family" = 19:20,
        "Covariates" = 21:22)

# Create node names
names_anx <- c("COVID19\nseverity", "ICU", "Chest\ndistress", "Chest\npain", "Cough", "Dizziness", "Fatigue", "Dyspnea",
               "Other\nsymptoms",
               "Nervous", "Control", "Worry", "Relax", "Restless", "Irritable",
               "Afraid",
               "IMV", "Cortico-\nsteroids","Family\ninfection", "Family\ndeath",
               "Age","Sex")

# Arguments for analyses
cat_anx <- c("g",rep("c",8),rep("g",7),rep("c",4),"g","c")
lev_anx <- c(1,rep(2,8),rep(1,7),rep(2,4),1,2)

# Estimate network:
res_anxiety <- estimateNetwork(data[,anx], fun = impute_estimator,
                               type = cat_anx, level = lev_anx)

# Extract network:
graph <- res_anxiety$graph

# Dummy for layout:
graphdummy <- graph
graphdummy[abs(graphdummy) > 0.2] <- 0.2
dummy <- qgraph(graphdummy, layout="spring", DoNotPlot=TRUE, repulsion = 0.9)

# Layout:
Layout_anx <- dummy$layout

# Repriducible layout:
# dput(Layout_anx)
Layout_anx <- structure(c(-0.210209595171193, -0.618968883338537, -0.639905921531898, 
                          -0.336093245915288, -0.712472057446145, 0.431594546779061, 0.0128029971901336, 
                          -0.41485024456239, 0.00609595171193544, 0.598915183681967, 0.675332708918722, 
                          0.910896867520033, 0.417448641898221, 1, 0.579232802580916, 0.962565095223227, 
                          -0.7179061296701, -0.398021021958581, -0.0941742116765525, 0.200288895826828, 
                          -0.106617546050577, -1, 0.277680965880662, 0.333498100384463, 
                          -0.71938199390551, -0.819509580326167, -0.246387651222727, -0.799630570662576, 
                          -0.667578422701227, -0.512893764553015, -1, -0.294205210339319, 
                          0.541173462834835, -0.237658779051841, 0.370466154349182, 0.0665495470054067, 
                          0.138815565300221, 0.321030366702578, 0.674454070711806, 0.572175869109054, 
                          0.858366512960616, 1, -0.120585576697507, 0.152267849640072), .Dim = c(22L, 
                                                                                                 2L))

# Curve some edges:
curve_anx <- matrix(0, ncol(graph), ncol(graph))
ind <- anx %in% c("corticosteroid", "cough")
curve_anx[ind, ind] <- -0.5
ind <- anx %in% c("A.Relax", "A.Nervous")
curve_anx[ind, ind] <- 0.5
ind <- anx %in% c("chestdistress", "othersymptoms")
curve_anx[ind, ind] <- -1
ind <- anx %in% c("A.Control.Worry", "A.Restless")
curve_anx[ind, ind] <- -0.5

ind <- anx %in% c("A.Afraid", "A.Too.Much.Worry")
curve_anx[ind, ind] <- 1

ind <- anx %in% c("A.Control.Worry", "A.Nervous")
curve_anx[ind, ind] <- -0.5


ind <- anx %in% c("A.Relax", "A.Too.Much.Worry")
curve_anx[ind, ind] <- -0.9

### Save as pdf ###
pdf("figure1_anxiety.pdf", height = 7, width=7)

qgraph(graph, groups=groups_anx, layout=Layout_anx, palette = "pastel",  esize = 25,
       legend.cex=0.35, theme="colorblind", legend = FALSE, labels = names_anx, vsize = 8, cut = 0.2,
       curve = curve_anx, vTrans = 254)

dev.off()

### Save as png ###
CairoPNG("figure1_anxiety.png", width = 1200, height = 1200)

qgraph(graph, groups=groups_anx, layout=Layout_anx, palette = "pastel",  esize = 25,
       legend.cex=0.35, theme="colorblind", legend = FALSE, labels = names_anx, vsize = 8, cut = 0.2,
       curve = curve_anx, vTrans = 254)

dev.off()

# Black and white versions:
### Save as pdf ###
pdf("figure1_anxiety_blackwhite.pdf", height = 7, width=7)

qgraph(graph, groups=groups_anx, layout=Layout_anx, esize = 25,label.color.split = 0.5,
       legend.cex=0.35, theme="gray", legend = FALSE, labels = names_anx, vsize = 8, cut = 0.2,
       curve = curve_anx, vTrans = 254)

dev.off()

### Save as png ###
CairoPNG("figure1_anxiety_blackwhite.png", width = 1200, height = 1200)

qgraph(graph, groups=groups_anx, layout=Layout_anx,  esize = 25,label.color.split = 0.5,
       legend.cex=0.35, theme="gray", legend = FALSE, labels = names_anx, vsize = 8, cut = 0.2,
       curve = curve_anx, vTrans = 254)

dev.off()

# Bootstrapping (slow):
if (run_bootstraps){
        # Bootstrap:
        boots_anx <- bootnet(res_anxiety, nCores = 24, nBoots = 1000)
        
        # Save results:
        save(res_anxiety, boots_anx, file="MGM_results_anxiety.RData")
        
} else {
        load("MGM_results_anxiety.RData")
}

# Plot stabilty
pdf("figureS1_anxiety_bootstraps.pdf", height=40, width=15)
plot(boots_anx, order = "sample")
plot(boots_anx, order = "sample", split0=TRUE, plot="interval")
dev.off()


#-----------------
#-----------------
#-----------------


# 2. Depression - COVID
# Variables to include:
dep <- c("diseaseseverity", "ICU", "chestdistress", "chestpain", "cough", "dizziness", "fatigue", 
         "dyspnea", "othersymptoms", 
         "D.Anhedonia", "D.Sad.Mood", "D.Sleep", "D.Energy", "D.Appetite", 
         "D.Guilt", "D.Concentration", "D.Motor", "D.Suicide",
         "IMV", "corticosteroid","familyinfection", "familydeath",
         "age","sex")

# Create legend
groups_dep <- list(
        "COVID diseaseseverity" = 1,
        "ICU Admission" = 2,
        "COVID Symptoms" = 3:9,
        "Depression Symptoms" = 10:18,
        "Treatment" = 19:20,
        "Family" = 21:22,
        "Covariates" = 23:24)

# Create node names
names_dep <- c("COVID19\nseverity", "ICU", "Chest\ndistress", "Chest\npain", "Cough", "Dizziness", "Fatigue", "Dyspnea",
               "Other\nsymptoms",
               "Anhedonia", "Sad\nmood", "Sleep", "Energy", "Appetite", "Guilt",
               "Concen-\ntration", "Motor", "Suicidal\nthought",
               "IMV", "Cortico-\nsteroids","Family\ninfection", "Family\ndeath","Age","Sex")

# Arguments for analyses
cat_dep <- c("g",rep("c",8),rep("g",9),rep("c",4),"g","c")
lev_dep <- c(1,rep(2,8),rep(1,9),rep(2,4),1,2)

# Estimate network:
res_depression <- estimateNetwork(data[,dep], fun = impute_estimator,
                                  type = cat_dep, level = lev_dep)

# Extract network:
graph <- res_depression$graph

# Dummy for layout:
graphdummy <- graph
graphdummy[abs(graphdummy) > 0.2] <- 0.2
dummy <- qgraph(graphdummy, layout="spring", DoNotPlot=TRUE, repulsion = 0.9)

# Reproducible layout:
Layout_dep <- dummy$layout
dput(Layout_dep)

Layout_dep <- structure(c(-0.441330981374562, -0.655618389748228, 0.898256783498739, 
                          0.607008441852019, 1, 0.296438709486151, 0.320887469149068, 0.715634843577446, 
                          0.613240885542124, 0.113168251521239, -0.224413924979434, 0.582382544117757, 
                          0.0737731891523303, 0.393790532377726, -0.3692424568087, 0.102412487122282, 
                          -0.165137893465163, -0.491066015431025, -0.65692876677809, -0.721700525484907, 
                          -0.838178071937327, -1, -0.0934318092541673, -0.259511721500411, 
                          0.391348725557835, 0.602495644750233, 0.419385350609421, 0.563543330403582, 
                          -0.032942384692203, 0.774432714935122, 0.26363988621221, 0.250958469976343, 
                          -0.0586887626680279, -0.561743738048658, -0.401306732444326, 
                          -0.607124968103506, -0.210711394215472, -0.909183197714162, -0.72248080697344, 
                          -0.855772714242061, -1, -0.359894843951321, 0.902249451065264, 
                          0.196917932288074, -0.150653838762825, -0.421700799853827, 0.595861961421781, 
                          1), .Dim = c(24L, 2L))

curve_dep <- matrix(0, ncol(graph), ncol(graph))

ind <- dep %in% c("chestpain", "othersymptoms")
curve_dep[ind, ind] <- -0.5

ind <- dep %in% c("chestdistress", "othersymptoms")
curve_dep[ind, ind] <- 0.75

ind <- dep %in% c("D.Guilt", "D.Energy")
curve_dep[ind, ind] <- 0.5

ind <- dep %in% c("D.Anhedonia", "D.Suicide")
curve_dep[ind, ind] <- 1

ind <- dep %in% c("D.Energy", "D.Concentration")
curve_dep[ind, ind] <- -1


ind <- dep %in% c("D.Motor", "D.Appetite")
curve_dep[ind, ind] <- 0.5


ind <- dep %in% c("D.Sad.Mood", "D.Appetite")
curve_dep[ind, ind] <- -0.22


ind <- dep %in% c("D.Guilt", "D.Sleep")
curve_dep[ind, ind] <- 0.25


### Save as pdf ###
pdf("figure2_depression.pdf", height = 7, width=7)

qgraph(graph, groups=groups_dep, layout=Layout_dep, palette = "pastel",  esize = 25,
       legend.cex=0.35, theme="colorblind", legend = FALSE, labels = names_dep, vsize = 8, cut = 0.2,
       curve = curve_dep, vTrans = 254)

dev.off()

### Save as png ###
CairoPNG("figure2_depression.png", width = 1200, height = 1200)

qgraph(graph, groups=groups_dep, layout=Layout_dep, palette = "pastel",  esize = 25,
       legend.cex=0.35, theme="colorblind", legend = FALSE, labels = names_dep, vsize = 8, cut = 0.2,
       curve = curve_dep, vTrans = 254)

dev.off()

# Black and white version:
### Save as pdf ###
pdf("figure2_depression_blackwhite.pdf", height = 7, width=7)

qgraph(graph, groups=groups_dep, layout=Layout_dep,   esize = 25,label.color.split = 0.5,
       legend.cex=0.35, theme="gray", legend = FALSE, labels = names_dep, vsize = 8, cut = 0.2,
       curve = curve_dep, vTrans = 254)

dev.off()

### Save as png ###
CairoPNG("figure2_depression_blackwhite.png", width = 1200, height = 1200)

qgraph(graph, groups=groups_dep, layout=Layout_dep, esize = 25,label.color.split = 0.5,
       legend.cex=0.35, theme="gray", legend = FALSE, labels = names_dep, vsize = 8, cut = 0.2,
       curve = curve_dep, vTrans = 254)

dev.off()


# Bootstrapping (slow):
if (run_bootstraps){
        # Bootstrap:
        boots_dep <- bootnet(res_depression, nCores = 24, nBoots = 1000)
        
        # Save results:
        save(res_depression, boots_dep, file="MGM_results_depression.RData")
        
    
} else {
        load("MGM_results_depression.RData")
}

# Plot stabilty
pdf("FigureS2_depression_bootstraps.pdf", height=40, width=15)
plot(boots_dep, order = "sample")
plot(boots_dep, order = "sample", split0=TRUE, plot="interval")
dev.off()

#-----------------
#-----------------
#-----------------

# 3. PTSD - COVID
# Variables to include:
ptsd <- c("diseaseseverity", "ICU", "chestdistress", "chestpain", "cough", "dizziness", "fatigue", 
          "dyspnea", "othersymptoms", 
          "B1", "B2", "B3", "B4", "B5", "C1",
          "C2", "D1", "D2", "D3", "D4", "D5", "D6", "D7", "E1", "E2", "E3",
          "E4", "E5", "E6",
          "IMV", "corticosteroid","familyinfection", "familydeath","age","sex")

# Create legend
groups_ptsd <- list(
        "COVID diseaseseverity" = 1,
        "ICU Admission" = 2,
        "COVID Symptoms" = 3:9,
        "PTSD Symptoms" = 10:29,
        "Treatment" = 30:31,
        "Family" = 32:33,
        "Covariates" = 34:35)

# Create node names
names_ptsd <- c("COVID19\nseverity", "ICU", "Chest\ndistress", "Chest\npain", "Cough", "Dizziness", "Fatigue", "Dyspnea",
                "Other\nsymptoms",
                "Intrusive\nthoughts", "Nightmares", "Reliving\ntrauma", "Emotional\nreactivity",
                "Physiological\nreactivity", "Avoidance\nthoughts", "Avoidance\nactivities", 
                "Trauma\namnesia",
                "Negative\nbeliefs", "Blame", "Negative\nemotions", "Loss\ninterest", "Feeling\ndetached",
                "Restricted\naffect", "Irritable/\nangry", "Reckless\nbehavior", "Overly\nalert", 
                "Easily\nstartled",
                "Difficulty\nconcentrating", "Difficulty\nsleeping",
                "IMV", "Cortico-\nsteroids","Family\ninfection", "Family\ndeath","Age","Sex")

# Arguments for analyses
cat_ptsd <- c("g",rep("c",8),rep("g",20),rep("c",4),"g","c")
lev_ptsd <- c(1,rep(2,8),rep(1,20),rep(2,4),1,2)

# Estimate network:
res_PTSD <- estimateNetwork(data[,ptsd], fun = impute_estimator,
                            type = cat_ptsd, level = lev_ptsd)

# Extract network:
graph <- res_PTSD$graph

# Dummy for layout:
graphdummy <- graph
graphdummy[abs(graphdummy) > 0.2] <- 0.2

# Increase strength of edges between clusters for layout:
graphdummy[groups_ptsd$`COVID Symptoms`,groups_ptsd$`PTSD Symptoms`] <- ifelse(
        graphdummy[groups_ptsd$`COVID Symptoms`,groups_ptsd$`PTSD Symptoms`]!=0,0.15,0
)
graphdummy[groups_ptsd$`PTSD Symptoms`,groups_ptsd$`COVID Symptoms`] <- ifelse(
        graphdummy[groups_ptsd$`PTSD Symptoms`,groups_ptsd$`COVID Symptoms`]!=0,0.15,0
)

graphdummy[groups_ptsd$Family,groups_ptsd$`PTSD Symptoms`] <- ifelse(
        graphdummy[groups_ptsd$Family,groups_ptsd$`PTSD Symptoms`]!=0,0.15,0
)
graphdummy[groups_ptsd$`PTSD Symptoms`,groups_ptsd$Family] <- ifelse(
        graphdummy[groups_ptsd$`PTSD Symptoms`,groups_ptsd$Family]!=0,0.15,0
)


dummy <- qgraph(graphdummy, layout="spring", DoNotPlot=TRUE, repulsion = 0.85)

# Reproducible layout:
Layout_ptsd <- dummy$layout
dput(Layout_ptsd)
Layout_ptsd <- structure(c(0.661828537587419, 0.899537238263169, 0.44706415729219, 
                           0.291138632258401, 0.791760026634307, -0.130421677630647, 0.0988992130460695, 
                           0.513534478105171, 0.0673879812998184, -0.351760388581321, -0.499249427983311, 
                           -0.467195275717819, -0.307469307049325, -0.643943362781051, -0.714240337184846, 
                           -0.95784003751768, -0.455149304702908, -0.991214672333427, -0.225557577813147, 
                           -0.753744981495459, -0.161370643413856, -1, 0.111515562629469, 
                           -0.77329823279371, 0.0646072297667717, -0.594596879954345, 0.00782211177984671, 
                           -0.258839853735964, 0.176183012890619, 1, 0.619287906695054, 
                           0.480135505473045, 0.384064159476353, 0.631110469036527, 0.855113858857512, 
                           -0.0911163898460506, -0.244286916978852, 0.531189499281738, 0.776757709195953, 
                           0.625812387918167, 1, 0.699510204337116, 0.820465008559687, 0.433551472360189, 
                           0.459930959154486, -0.769182620234663, 0.667209979938722, -0.1420250938123, 
                           0.23386757051962, -0.502730024004682, 0.0634355801340134, -0.501021216132898, 
                           0.325138566792167, -0.84846003862031, 0.46467243154597, -0.528414720785174, 
                           -0.210066318019786, -0.540036492124148, -0.243388071519555, -0.857626259306899, 
                           -0.0633773679977213, -0.099448862516077, 0.198734355488372, 0.17621376998695, 
                           0.0627282713812238, -0.394119948297607, -0.73949568259989, -1, 
                           0.257181844072846, -0.597148231258665), .Dim = c(35L, 2L))


# Curve some edges:
curve_ptsd <- matrix(0, ncol(graph), ncol(graph))


ind <- ptsd %in% c("fatigue", "age")
curve_ptsd[ind, ind] <- -0.3

ind <- ptsd %in% c("fatigue", "dyspnea")
curve_ptsd[ind, ind] <- 1.75


ind <- ptsd %in% c("age", "corticosteroid")
curve_ptsd[ind, ind] <- 0.6


ind <- names_ptsd %in% c("Fatigue", "Difficulty\nsleeping")
curve_ptsd[ind, ind] <- 0.3

ind <- names_ptsd %in% c("Loss\ninterest", "Difficulty\nsleeping")
curve_ptsd[ind, ind] <- -0.5

ind <- names_ptsd %in% c("Easily\nstartled", "Reckless\nbehavior")
curve_ptsd[ind, ind] <- 0.3

ind <- names_ptsd %in% c("Easily\nstartled", "Blame")
curve_ptsd[ind, ind] <- -0.5

ind <- names_ptsd %in% c("Emotional\nreactivity", "Nightmares")
curve_ptsd[ind, ind] <- -0.65

ind <- names_ptsd %in% c("Emotional\nreactivity", "Intrusive\nthoughts")
curve_ptsd[ind, ind] <- -0.4



ind <- names_ptsd %in% c("Physiological\nreactivity", "Trauma\namnesia")
curve_ptsd[ind, ind] <- 0.75

ind <- names_ptsd %in% c("Reliving\ntrauma", "Easily\nstartled")
curve_ptsd[ind, ind] <- 0.75

ind <- names_ptsd %in% c("Reliving\ntrauma", "Difficulty\nconcentrating")
curve_ptsd[ind, ind] <- -1

ind <- names_ptsd %in% c("Overly\nalert", "Nightmares")
curve_ptsd[ind, ind] <- 0.25

ind <- names_ptsd %in% c("Overly\nalert", "Easily\nstartled")
curve_ptsd[ind, ind] <- 0.5


ind <- names_ptsd %in% c("Overly\nalert", "Negative\nemotions")
curve_ptsd[ind, ind] <- -0.75

ind <- names_ptsd %in% c("Negative\nbeliefs", "Feeling\ndetached")
curve_ptsd[ind, ind] <- -0.75

ind <- names_ptsd %in% c("Avoidance\nactivities", "Avoidance\nthoughts")
curve_ptsd[ind, ind] <- 0.4

ind <- names_ptsd %in% c("Difficulty\nconcentrating", "Irritable/\nangry")
curve_ptsd[ind, ind] <- -0.75

ind <- names_ptsd %in% c("Negative\nbeliefs", "Irritable/\nangry")
curve_ptsd[ind, ind] <- 0.5

ind <- names_ptsd %in% c("Nightmares", "Reckless\nbehavior")
curve_ptsd[ind, ind] <- 0.75

ind <- names_ptsd %in% c("Avoidance\nactivities", "Intrusive\nthoughts")
curve_ptsd[ind, ind] <- -0.6



ind <- names_ptsd %in% c("Feeling\ndetached", "Intrusive\nthoughts")
curve_ptsd[ind, ind] <- 0.25

ind <- names_ptsd %in% c("Reliving\ntrauma", "Negative\nbeliefs")
curve_ptsd[ind, ind] <- -1


### Save as pdf ###
pdf("figure3_PTSD.pdf", height = 7, width=7)

qgraph(graph, groups=groups_ptsd, layout=Layout_ptsd, palette = "pastel",  esize = 25,
       legend.cex=0.35, theme="colorblind", legend = FALSE, labels = names_ptsd, vsize = 7, cut = 0.2,
       curve = curve_ptsd, vTrans = 254)

dev.off()

# Save as png:
CairoPNG("figure3_PTSD.png", width = 1200, height = 1200)

qgraph(graph, groups=groups_ptsd, layout=Layout_ptsd, palette = "pastel",  esize = 25,
       legend.cex=0.35, theme="colorblind", legend = FALSE, labels = names_ptsd, vsize = 7, cut = 0.2,
       curve = curve_ptsd, vTrans = 254)

dev.off()

# Black & white versions:

### Save as pdf ###
pdf("figure3_PTSD_blackwhite.pdf", height = 7, width=7)

qgraph(graph, groups=groups_ptsd, layout=Layout_ptsd,   esize = 25, label.color.split = 0.5,
       legend.cex=0.35, theme="gray", legend = FALSE, labels = names_ptsd, vsize = 7, cut = 0.2,
       curve = curve_ptsd, vTrans = 254)

dev.off()

# Save as png:
CairoPNG("figure3_PTSD_blackwhite.png", width = 1200, height = 1200)

qgraph(graph, groups=groups_ptsd, layout=Layout_ptsd,  esize = 25,label.color.split = 0.5,
       legend.cex=0.35, theme="gray", legend = FALSE, labels = names_ptsd, vsize = 7, cut = 0.2,
       curve = curve_ptsd, vTrans = 254)

dev.off()


# Bootstrapping (slow):
if (run_bootstraps){
        # Bootstrap:
        boots_ptsd <- bootnet(res_PTSD, nCores = 24, nBoots = 1000)
        
        # Save results:
        save(res_PTSD, boots_ptsd, file="MGM_results_PTSD.RData")
        

} else {
        load("MGM_results_PTSD.RData")
}

# Plot stabilty
pdf("figureS3_PTSD_bootstraps.pdf", height=60, width=15)
plot(boots_ptsd, order = "sample")
plot(boots_ptsd, order = "sample", split0=TRUE, plot="interval")
dev.off()

