rm(list=ls())
require(endTB)

# a.
# set paths to countries/ETH and countries/ETH/parameters/TIMERA/SIR.xml
# inspect the SIR.xml file (e.g. with Visual Studio Code) 
# derive the differential equations from the transition rates
# what are the values of the parameters?
# what are the initial conditions?
# now run the model
paths = set.paths(countries   = "countries", countrycode = "ETH", xml = "TIMERA/SIR.xml")
output=run(paths,write.to.file = T)
# the output is in countries/ETH/output
# as tab delimited files with filename ending in
# [stocks].txt : state variables over time
# [flows].txt :  in- and outflows into the various states over time
# Inspect both the ‘stocks’ and ‘flows’ output e.g. by using Excel.
# Read the documentation on EndTB output files in vignettes/E_Output-and-evaluation-of-targets.html
# Calculate the R0 from the parameters in the XML.
# Compare your output with the output of https://roelb54.shinyapps.io/shinySIR/ with the same parameter values
# Do you see any differences?
  


# b.
# now check the TIMERA/SEIR-SES.xml 
# this is an XML for an SEIR model with two different SES classes ("high" and "low")
# what is the effect of SES on progression and or transmission?
# now run the model 
paths = set.paths(countries   = "countries", countrycode = "ETH", xml = "TIMERA/SEIR-SES.xml")
output=run(paths,write.to.file = T)
# check the inflow into I for the two different SES classes
# what differences do you see?

# c.
# Now run ("SEIR-SES-Iinci.xml") to produce as extra output the cumulative flow into I 
# i.e. the incidence (the Icount state is reset to zero at the start of every year).
paths = set.paths(countries   = "countries", countrycode = "ETH", xml = "TIMERA/SEIR-SES-Iinci.xml")
output=run(paths,write.to.file = T)
# what is the cumulative disease incidence at the end of 2020 for the two different SES classes?

# d.
# Now edit the XML to add an intervention to reduce the contact rate (as was done for Covid-19) 
# by adding a multiplier as the last element of the transmission matrix:
# <multiplier name="mult" times="2020+(0:50)*0.02" values="1-0.5/(1+exp(-10*(x-2020.5)))" />
# First, evaluate in R what this expression does e.g. with 
x = 2020+(0:50)*0.02
y = 1-0.5/(1+exp(-10*(x-2020.5)))
plot(x,y,type="l",ylim=c(0,1))
# run your model
# what is the effect of your intervention? 
# is this what you expect?


