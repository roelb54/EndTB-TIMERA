rm(list=ls())
#source("./R/include-v11.R")
#source("./R/TBVx-run-v1.R")
#source("./R/TBVx-optimization-fncs-v2.R")
taskenvvar="taskID"
require(endTB)

# Use countries/MOZ/parameters/TIMERA/MOZ_XMLinput_ag_optim_57of63.xml.xml and
# countries/MOZ/parameters/TIMERA/MOZ_targets_from2010thru2050.csv as a targets file
paths = set.paths(countries   = "countries", 
                  countrycode = "MOZ",
                  xml         = "TIMERA/MOZ_XMLinput_ag_optim_57of63.xml",
                  targets     = "TIMERA/MOZ_targets_from2010thru2050.csv",
                  lglevel     = "INFO")
baseline=run(paths,write.to.file = F)
sel = baseline$hits$type == "e_inc_100k_ALL"
inciper100Kbase = baseline$hits$model[sel]
year = baseline$hits$year[sel]
plot(year,inciper100Kbase,type="b",col="blue",lwd=2, ylim=c(0,500))

