rm(list=ls())
#source("./R/include-v11.R")
#source("./R/TBVx-run-v1.R")
#source("./R/TBVx-optimization-fncs-v2.R")
taskenvvar="taskID"
require(endTB)

# Use countries/ETH/parameters/TIMERA/ETH_XMLinput_47hits.xml and
# countries/ETH/parameters/TIMERA/ETH_targets_2000_2024.csv as a targets file
# The XML is the result of optimizing parameter values to fit the targets for ETH.
# Run the model

paths = set.paths(countries   = "countries", 
                  countrycode = "ETH",
                  xml         = "TIMERA/ETH_XMLinput_47hits.xml",
                  targets     = "TIMERA/ETH_targets_2000_2024.csv",
                  lglevel     = "INFO")
baseline=run(paths,write.to.file = T)
# Compare the output of the model with the data in ETH_targets_2000_2024.csv 
# by checking that the model output hits most or all of the targets 
# (i.e. lies within the confidence interval of the targets): 
sum(baseline$hits$fit)
# Open the [hits].txt output to view targets and model output or use 
View(baseline$hits)



