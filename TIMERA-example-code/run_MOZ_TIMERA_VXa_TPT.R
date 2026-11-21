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

# now implement a TB vaccine (from Rebecca Clark, LSHTM, work on TB vaccine in LMIC countries)
# the vaccine protects against progression, not infection
paths = set.paths(countries   = "countries", 
                  countrycode = "MOZ",
                  xml         = "TIMERA/MOZ_XMLinputVx_epi_adoadu_10y_75.xml",
                  targets     = "TIMERA/MOZ_targets_from2010thru2050.csv",
                  lglevel     = "INFO")
vacc=run(paths,write.to.file = F) 
sel = vacc$hits$type == "e_inc_100k_ALL"
inciper100K = vacc$hits$model[sel]
year = vacc$hits$year[sel]
lines(year,inciper100K,type="b",col="darkgreen",lwd=2,ylim=c(0,500))


paths = set.paths(countries   = "countries", 
                  countrycode = "MOZ",
                  xml         = "TIMERA/MOZ_XMLinput_ag_optim_35of38_TPTall_60_2010thru2050.xml",
                  targets     = "TIMERA/MOZ_targets_from2010thru2050.csv",
                  lglevel     = "INFO")
TPT=run(paths,write.to.file = F) 

sel = TPT$hits$type == "e_inc_100k_ALL"
inciper100KTPT = TPT$hits$model[sel]
#year = baseline$hits$year[sel]
lines(year,inciper100KTPT,type="b",col="purple",lwd=2)


