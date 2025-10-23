### Homework 8 ###
## Cody Quiroz & Aubrey Wendorff ##
## 23-Oct-25 ##
# Package ID: knb-lter-ntl.433.1 Cataloging System:https://pasta.edirepository.org.
# Data set title: Greenhouse gas and water chemistry data from urban ponds in Madison, Wisconsin during the summer and under-ice period of 2021-2022.
# Data set creator:  Adrianna Gorsky - University of Wisconsin-Madison 
# Data set creator:  Emily Stanley - University of Wisconsin-Madison 
# Data set creator:  Hilary Dugan - University of Wisconsin-Madison 
# Metadata Provider:  NTL Information Manager - University of Wisconsin-Madison 
# Contact:  Adrianna Gorsky - Graduate Student University of Wisconsin-Madison  - agorsky@wisc.edu
# Stylesheet v2.15 for metadata conversion into program: John H. Porter, Univ. Virginia, jporter@virginia.edu      
# Uncomment the following lines to have R clear previous work, or set a working directory
# rm(list=ls())      
# setwd("C:/users/my_name/my_dir")       


## Objective 1 ##
options(HTTPUserAgent="EDI_CodeGen")
	      

inUrl1  <- "https://pasta.lternet.edu/package/data/eml/knb-lter-ntl/433/1/79746d457c961dc974af49843e51dffa" 
infile1 <- tempfile()
try(download.file(inUrl1,infile1,method="curl",extra=paste0(' -A "',getOption("HTTPUserAgent"),'"')))
if (is.na(file.size(infile1))) download.file(inUrl1,infile1,method="auto")

                   
urban.pond.data <-read.csv(infile1,header=F 
          ,skip=1
            ,sep=","  
                ,quot='"' 
        , col.names=c(
                    "sampledate",     
                    "name",     
                    "pond",     
                    "latitude",     
                    "longitude",     
                    "age",     
                    "area_ha",     
                    "perimeter_m",     
                    "depth_m",     
                    "secchi_m",     
                    "cl_mgL",     
                    "so4_mgL",     
                    "tss_gL",     
                    "om_perc",     
                    "chla_ugL",     
                    "dic_mgL",     
                    "doc_mgL",     
                    "tic_mgL",     
                    "toc_mgL",     
                    "avsnow_cm",     
                    "totice_cm",     
                    "blackice_cm",     
                    "whiteice_cm",     
                    "nh4_ugL",     
                    "no3no2_ugL",     
                    "srp_ugL",     
                    "openwater_perc",     
                    "emergent_perc",     
                    "floating_perc",     
                    "submergent_perc",     
                    "algae_perc",     
                    "emergent_type",     
                    "floating_type",     
                    "submergent_type",     
                    "algae_type"    ), check.names=TRUE)
               
unlink(infile1)
		    
# Fix any interval or ratio columns mistakenly read in as nominal and nominal columns read as numeric or dates read as strings
                                                   
# attempting to convert urban.pond.data$sampledate dateTime string to R date structure (date or POSIXct)                                
tmpDateFormat<-"%Y-%m-%d"
tmp1sampledate<-as.Date(urban.pond.data$sampledate,format=tmpDateFormat)
# Keep the new dates only if they all converted correctly
if(nrow(urban.pond.data[urban.pond.data$sampledate != "",]) == length(tmp1sampledate[!is.na(tmp1sampledate)])){urban.pond.data$sampledate <- tmp1sampledate } else {print("Date conversion failed for urban.pond.data$sampledate. Please inspect the data and do the date conversion yourself.")}                                                                    
                                
if (class(urban.pond.data$name)!="factor") urban.pond.data$name<- as.factor(urban.pond.data$name)
if (class(urban.pond.data$pond)!="factor") urban.pond.data$pond<- as.factor(urban.pond.data$pond)
if (class(urban.pond.data$latitude)=="factor") urban.pond.data$latitude <-as.numeric(levels(urban.pond.data$latitude))[as.integer(urban.pond.data$latitude) ]               
if (class(urban.pond.data$latitude)=="character") urban.pond.data$latitude <-as.numeric(urban.pond.data$latitude)
if (class(urban.pond.data$longitude)=="factor") urban.pond.data$longitude <-as.numeric(levels(urban.pond.data$longitude))[as.integer(urban.pond.data$longitude) ]               
if (class(urban.pond.data$longitude)=="character") urban.pond.data$longitude <-as.numeric(urban.pond.data$longitude)
if (class(urban.pond.data$area_ha)=="factor") urban.pond.data$area_ha <-as.numeric(levels(urban.pond.data$area_ha))[as.integer(urban.pond.data$area_ha) ]               
if (class(urban.pond.data$area_ha)=="character") urban.pond.data$area_ha <-as.numeric(urban.pond.data$area_ha)
if (class(urban.pond.data$perimeter_m)=="factor") urban.pond.data$perimeter_m <-as.numeric(levels(urban.pond.data$perimeter_m))[as.integer(urban.pond.data$perimeter_m) ]               
if (class(urban.pond.data$perimeter_m)=="character") urban.pond.data$perimeter_m <-as.numeric(urban.pond.data$perimeter_m)
if (class(urban.pond.data$depth_m)=="factor") urban.pond.data$depth_m <-as.numeric(levels(urban.pond.data$depth_m))[as.integer(urban.pond.data$depth_m) ]               
if (class(urban.pond.data$depth_m)=="character") urban.pond.data$depth_m <-as.numeric(urban.pond.data$depth_m)
if (class(urban.pond.data$secchi_m)=="factor") urban.pond.data$secchi_m <-as.numeric(levels(urban.pond.data$secchi_m))[as.integer(urban.pond.data$secchi_m) ]               
if (class(urban.pond.data$secchi_m)=="character") urban.pond.data$secchi_m <-as.numeric(urban.pond.data$secchi_m)
if (class(urban.pond.data$cl_mgL)=="factor") urban.pond.data$cl_mgL <-as.numeric(levels(urban.pond.data$cl_mgL))[as.integer(urban.pond.data$cl_mgL) ]               
if (class(urban.pond.data$cl_mgL)=="character") urban.pond.data$cl_mgL <-as.numeric(urban.pond.data$cl_mgL)
if (class(urban.pond.data$so4_mgL)=="factor") urban.pond.data$so4_mgL <-as.numeric(levels(urban.pond.data$so4_mgL))[as.integer(urban.pond.data$so4_mgL) ]               
if (class(urban.pond.data$so4_mgL)=="character") urban.pond.data$so4_mgL <-as.numeric(urban.pond.data$so4_mgL)
if (class(urban.pond.data$tss_gL)=="factor") urban.pond.data$tss_gL <-as.numeric(levels(urban.pond.data$tss_gL))[as.integer(urban.pond.data$tss_gL) ]               
if (class(urban.pond.data$tss_gL)=="character") urban.pond.data$tss_gL <-as.numeric(urban.pond.data$tss_gL)
if (class(urban.pond.data$om_perc)=="factor") urban.pond.data$om_perc <-as.numeric(levels(urban.pond.data$om_perc))[as.integer(urban.pond.data$om_perc) ]               
if (class(urban.pond.data$om_perc)=="character") urban.pond.data$om_perc <-as.numeric(urban.pond.data$om_perc)
if (class(urban.pond.data$chla_ugL)=="factor") urban.pond.data$chla_ugL <-as.numeric(levels(urban.pond.data$chla_ugL))[as.integer(urban.pond.data$chla_ugL) ]               
if (class(urban.pond.data$chla_ugL)=="character") urban.pond.data$chla_ugL <-as.numeric(urban.pond.data$chla_ugL)
if (class(urban.pond.data$dic_mgL)=="factor") urban.pond.data$dic_mgL <-as.numeric(levels(urban.pond.data$dic_mgL))[as.integer(urban.pond.data$dic_mgL) ]               
if (class(urban.pond.data$dic_mgL)=="character") urban.pond.data$dic_mgL <-as.numeric(urban.pond.data$dic_mgL)
if (class(urban.pond.data$doc_mgL)=="factor") urban.pond.data$doc_mgL <-as.numeric(levels(urban.pond.data$doc_mgL))[as.integer(urban.pond.data$doc_mgL) ]               
if (class(urban.pond.data$doc_mgL)=="character") urban.pond.data$doc_mgL <-as.numeric(urban.pond.data$doc_mgL)
if (class(urban.pond.data$tic_mgL)=="factor") urban.pond.data$tic_mgL <-as.numeric(levels(urban.pond.data$tic_mgL))[as.integer(urban.pond.data$tic_mgL) ]               
if (class(urban.pond.data$tic_mgL)=="character") urban.pond.data$tic_mgL <-as.numeric(urban.pond.data$tic_mgL)
if (class(urban.pond.data$toc_mgL)=="factor") urban.pond.data$toc_mgL <-as.numeric(levels(urban.pond.data$toc_mgL))[as.integer(urban.pond.data$toc_mgL) ]               
if (class(urban.pond.data$toc_mgL)=="character") urban.pond.data$toc_mgL <-as.numeric(urban.pond.data$toc_mgL)
if (class(urban.pond.data$avsnow_cm)=="factor") urban.pond.data$avsnow_cm <-as.numeric(levels(urban.pond.data$avsnow_cm))[as.integer(urban.pond.data$avsnow_cm) ]               
if (class(urban.pond.data$avsnow_cm)=="character") urban.pond.data$avsnow_cm <-as.numeric(urban.pond.data$avsnow_cm)
if (class(urban.pond.data$totice_cm)=="factor") urban.pond.data$totice_cm <-as.numeric(levels(urban.pond.data$totice_cm))[as.integer(urban.pond.data$totice_cm) ]               
if (class(urban.pond.data$totice_cm)=="character") urban.pond.data$totice_cm <-as.numeric(urban.pond.data$totice_cm)
if (class(urban.pond.data$blackice_cm)=="factor") urban.pond.data$blackice_cm <-as.numeric(levels(urban.pond.data$blackice_cm))[as.integer(urban.pond.data$blackice_cm) ]               
if (class(urban.pond.data$blackice_cm)=="character") urban.pond.data$blackice_cm <-as.numeric(urban.pond.data$blackice_cm)
if (class(urban.pond.data$whiteice_cm)=="factor") urban.pond.data$whiteice_cm <-as.numeric(levels(urban.pond.data$whiteice_cm))[as.integer(urban.pond.data$whiteice_cm) ]               
if (class(urban.pond.data$whiteice_cm)=="character") urban.pond.data$whiteice_cm <-as.numeric(urban.pond.data$whiteice_cm)
if (class(urban.pond.data$nh4_ugL)=="factor") urban.pond.data$nh4_ugL <-as.numeric(levels(urban.pond.data$nh4_ugL))[as.integer(urban.pond.data$nh4_ugL) ]               
if (class(urban.pond.data$nh4_ugL)=="character") urban.pond.data$nh4_ugL <-as.numeric(urban.pond.data$nh4_ugL)
if (class(urban.pond.data$no3no2_ugL)=="factor") urban.pond.data$no3no2_ugL <-as.numeric(levels(urban.pond.data$no3no2_ugL))[as.integer(urban.pond.data$no3no2_ugL) ]               
if (class(urban.pond.data$no3no2_ugL)=="character") urban.pond.data$no3no2_ugL <-as.numeric(urban.pond.data$no3no2_ugL)
if (class(urban.pond.data$srp_ugL)=="factor") urban.pond.data$srp_ugL <-as.numeric(levels(urban.pond.data$srp_ugL))[as.integer(urban.pond.data$srp_ugL) ]               
if (class(urban.pond.data$srp_ugL)=="character") urban.pond.data$srp_ugL <-as.numeric(urban.pond.data$srp_ugL)
if (class(urban.pond.data$openwater_perc)=="factor") urban.pond.data$openwater_perc <-as.numeric(levels(urban.pond.data$openwater_perc))[as.integer(urban.pond.data$openwater_perc) ]               
if (class(urban.pond.data$openwater_perc)=="character") urban.pond.data$openwater_perc <-as.numeric(urban.pond.data$openwater_perc)
if (class(urban.pond.data$emergent_perc)=="factor") urban.pond.data$emergent_perc <-as.numeric(levels(urban.pond.data$emergent_perc))[as.integer(urban.pond.data$emergent_perc) ]               
if (class(urban.pond.data$emergent_perc)=="character") urban.pond.data$emergent_perc <-as.numeric(urban.pond.data$emergent_perc)
if (class(urban.pond.data$floating_perc)=="factor") urban.pond.data$floating_perc <-as.numeric(levels(urban.pond.data$floating_perc))[as.integer(urban.pond.data$floating_perc) ]               
if (class(urban.pond.data$floating_perc)=="character") urban.pond.data$floating_perc <-as.numeric(urban.pond.data$floating_perc)
if (class(urban.pond.data$submergent_perc)=="factor") urban.pond.data$submergent_perc <-as.numeric(levels(urban.pond.data$submergent_perc))[as.integer(urban.pond.data$submergent_perc) ]               
if (class(urban.pond.data$submergent_perc)=="character") urban.pond.data$submergent_perc <-as.numeric(urban.pond.data$submergent_perc)
if (class(urban.pond.data$algae_perc)=="factor") urban.pond.data$algae_perc <-as.numeric(levels(urban.pond.data$algae_perc))[as.integer(urban.pond.data$algae_perc) ]               
if (class(urban.pond.data$algae_perc)=="character") urban.pond.data$algae_perc <-as.numeric(urban.pond.data$algae_perc)
if (class(urban.pond.data$emergent_type)!="factor") urban.pond.data$emergent_type<- as.factor(urban.pond.data$emergent_type)
if (class(urban.pond.data$floating_type)!="factor") urban.pond.data$floating_type<- as.factor(urban.pond.data$floating_type)
if (class(urban.pond.data$submergent_type)!="factor") urban.pond.data$submergent_type<- as.factor(urban.pond.data$submergent_type)
if (class(urban.pond.data$algae_type)!="factor") urban.pond.data$algae_type<- as.factor(urban.pond.data$algae_type)
                
# Convert Missing Values to NA for non-dates
                
urban.pond.data$secchi_m <- ifelse((trimws(as.character(urban.pond.data$secchi_m))==trimws("NA")),NA,urban.pond.data$secchi_m)               
suppressWarnings(urban.pond.data$secchi_m <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$secchi_m))==as.character(as.numeric("NA"))),NA,urban.pond.data$secchi_m))
urban.pond.data$cl_mgL <- ifelse((trimws(as.character(urban.pond.data$cl_mgL))==trimws("NA")),NA,urban.pond.data$cl_mgL)               
suppressWarnings(urban.pond.data$cl_mgL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$cl_mgL))==as.character(as.numeric("NA"))),NA,urban.pond.data$cl_mgL))
urban.pond.data$so4_mgL <- ifelse((trimws(as.character(urban.pond.data$so4_mgL))==trimws("NA")),NA,urban.pond.data$so4_mgL)               
suppressWarnings(urban.pond.data$so4_mgL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$so4_mgL))==as.character(as.numeric("NA"))),NA,urban.pond.data$so4_mgL))
urban.pond.data$tss_gL <- ifelse((trimws(as.character(urban.pond.data$tss_gL))==trimws("NA")),NA,urban.pond.data$tss_gL)               
suppressWarnings(urban.pond.data$tss_gL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$tss_gL))==as.character(as.numeric("NA"))),NA,urban.pond.data$tss_gL))
urban.pond.data$om_perc <- ifelse((trimws(as.character(urban.pond.data$om_perc))==trimws("NA")),NA,urban.pond.data$om_perc)               
suppressWarnings(urban.pond.data$om_perc <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$om_perc))==as.character(as.numeric("NA"))),NA,urban.pond.data$om_perc))
urban.pond.data$chla_ugL <- ifelse((trimws(as.character(urban.pond.data$chla_ugL))==trimws("NA")),NA,urban.pond.data$chla_ugL)               
suppressWarnings(urban.pond.data$chla_ugL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$chla_ugL))==as.character(as.numeric("NA"))),NA,urban.pond.data$chla_ugL))
urban.pond.data$dic_mgL <- ifelse((trimws(as.character(urban.pond.data$dic_mgL))==trimws("NA")),NA,urban.pond.data$dic_mgL)               
suppressWarnings(urban.pond.data$dic_mgL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$dic_mgL))==as.character(as.numeric("NA"))),NA,urban.pond.data$dic_mgL))
urban.pond.data$doc_mgL <- ifelse((trimws(as.character(urban.pond.data$doc_mgL))==trimws("NA")),NA,urban.pond.data$doc_mgL)               
suppressWarnings(urban.pond.data$doc_mgL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$doc_mgL))==as.character(as.numeric("NA"))),NA,urban.pond.data$doc_mgL))
urban.pond.data$tic_mgL <- ifelse((trimws(as.character(urban.pond.data$tic_mgL))==trimws("NA")),NA,urban.pond.data$tic_mgL)               
suppressWarnings(urban.pond.data$tic_mgL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$tic_mgL))==as.character(as.numeric("NA"))),NA,urban.pond.data$tic_mgL))
urban.pond.data$toc_mgL <- ifelse((trimws(as.character(urban.pond.data$toc_mgL))==trimws("NA")),NA,urban.pond.data$toc_mgL)               
suppressWarnings(urban.pond.data$toc_mgL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$toc_mgL))==as.character(as.numeric("NA"))),NA,urban.pond.data$toc_mgL))
urban.pond.data$avsnow_cm <- ifelse((trimws(as.character(urban.pond.data$avsnow_cm))==trimws("NA")),NA,urban.pond.data$avsnow_cm)               
suppressWarnings(urban.pond.data$avsnow_cm <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$avsnow_cm))==as.character(as.numeric("NA"))),NA,urban.pond.data$avsnow_cm))
urban.pond.data$totice_cm <- ifelse((trimws(as.character(urban.pond.data$totice_cm))==trimws("NA")),NA,urban.pond.data$totice_cm)               
suppressWarnings(urban.pond.data$totice_cm <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$totice_cm))==as.character(as.numeric("NA"))),NA,urban.pond.data$totice_cm))
urban.pond.data$blackice_cm <- ifelse((trimws(as.character(urban.pond.data$blackice_cm))==trimws("NA")),NA,urban.pond.data$blackice_cm)               
suppressWarnings(urban.pond.data$blackice_cm <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$blackice_cm))==as.character(as.numeric("NA"))),NA,urban.pond.data$blackice_cm))
urban.pond.data$whiteice_cm <- ifelse((trimws(as.character(urban.pond.data$whiteice_cm))==trimws("NA")),NA,urban.pond.data$whiteice_cm)               
suppressWarnings(urban.pond.data$whiteice_cm <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$whiteice_cm))==as.character(as.numeric("NA"))),NA,urban.pond.data$whiteice_cm))
urban.pond.data$nh4_ugL <- ifelse((trimws(as.character(urban.pond.data$nh4_ugL))==trimws("NA")),NA,urban.pond.data$nh4_ugL)               
suppressWarnings(urban.pond.data$nh4_ugL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$nh4_ugL))==as.character(as.numeric("NA"))),NA,urban.pond.data$nh4_ugL))
urban.pond.data$no3no2_ugL <- ifelse((trimws(as.character(urban.pond.data$no3no2_ugL))==trimws("NA")),NA,urban.pond.data$no3no2_ugL)               
suppressWarnings(urban.pond.data$no3no2_ugL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$no3no2_ugL))==as.character(as.numeric("NA"))),NA,urban.pond.data$no3no2_ugL))
urban.pond.data$srp_ugL <- ifelse((trimws(as.character(urban.pond.data$srp_ugL))==trimws("NA")),NA,urban.pond.data$srp_ugL)               
suppressWarnings(urban.pond.data$srp_ugL <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$srp_ugL))==as.character(as.numeric("NA"))),NA,urban.pond.data$srp_ugL))
urban.pond.data$openwater_perc <- ifelse((trimws(as.character(urban.pond.data$openwater_perc))==trimws("NA")),NA,urban.pond.data$openwater_perc)               
suppressWarnings(urban.pond.data$openwater_perc <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$openwater_perc))==as.character(as.numeric("NA"))),NA,urban.pond.data$openwater_perc))
urban.pond.data$openwater_perc <- ifelse((trimws(as.character(urban.pond.data$openwater_perc))==trimws("no survey")),NA,urban.pond.data$openwater_perc)               
suppressWarnings(urban.pond.data$openwater_perc <- ifelse(!is.na(as.numeric("no survey")) & (trimws(as.character(urban.pond.data$openwater_perc))==as.character(as.numeric("no survey"))),NA,urban.pond.data$openwater_perc))
urban.pond.data$emergent_perc <- ifelse((trimws(as.character(urban.pond.data$emergent_perc))==trimws("NA")),NA,urban.pond.data$emergent_perc)               
suppressWarnings(urban.pond.data$emergent_perc <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$emergent_perc))==as.character(as.numeric("NA"))),NA,urban.pond.data$emergent_perc))
urban.pond.data$emergent_perc <- ifelse((trimws(as.character(urban.pond.data$emergent_perc))==trimws("no survey")),NA,urban.pond.data$emergent_perc)               
suppressWarnings(urban.pond.data$emergent_perc <- ifelse(!is.na(as.numeric("no survey")) & (trimws(as.character(urban.pond.data$emergent_perc))==as.character(as.numeric("no survey"))),NA,urban.pond.data$emergent_perc))
urban.pond.data$floating_perc <- ifelse((trimws(as.character(urban.pond.data$floating_perc))==trimws("NA")),NA,urban.pond.data$floating_perc)               
suppressWarnings(urban.pond.data$floating_perc <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$floating_perc))==as.character(as.numeric("NA"))),NA,urban.pond.data$floating_perc))
urban.pond.data$floating_perc <- ifelse((trimws(as.character(urban.pond.data$floating_perc))==trimws("no survey")),NA,urban.pond.data$floating_perc)               
suppressWarnings(urban.pond.data$floating_perc <- ifelse(!is.na(as.numeric("no survey")) & (trimws(as.character(urban.pond.data$floating_perc))==as.character(as.numeric("no survey"))),NA,urban.pond.data$floating_perc))
urban.pond.data$submergent_perc <- ifelse((trimws(as.character(urban.pond.data$submergent_perc))==trimws("NA")),NA,urban.pond.data$submergent_perc)               
suppressWarnings(urban.pond.data$submergent_perc <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$submergent_perc))==as.character(as.numeric("NA"))),NA,urban.pond.data$submergent_perc))
urban.pond.data$submergent_perc <- ifelse((trimws(as.character(urban.pond.data$submergent_perc))==trimws("no survey")),NA,urban.pond.data$submergent_perc)               
suppressWarnings(urban.pond.data$submergent_perc <- ifelse(!is.na(as.numeric("no survey")) & (trimws(as.character(urban.pond.data$submergent_perc))==as.character(as.numeric("no survey"))),NA,urban.pond.data$submergent_perc))
urban.pond.data$algae_perc <- ifelse((trimws(as.character(urban.pond.data$algae_perc))==trimws("NA")),NA,urban.pond.data$algae_perc)               
suppressWarnings(urban.pond.data$algae_perc <- ifelse(!is.na(as.numeric("NA")) & (trimws(as.character(urban.pond.data$algae_perc))==as.character(as.numeric("NA"))),NA,urban.pond.data$algae_perc))
urban.pond.data$algae_perc <- ifelse((trimws(as.character(urban.pond.data$algae_perc))==trimws("no survey")),NA,urban.pond.data$algae_perc)               
suppressWarnings(urban.pond.data$algae_perc <- ifelse(!is.na(as.numeric("no survey")) & (trimws(as.character(urban.pond.data$algae_perc))==as.character(as.numeric("no survey"))),NA,urban.pond.data$algae_perc))
urban.pond.data$emergent_type <- as.factor(ifelse((trimws(as.character(urban.pond.data$emergent_type))==trimws("NA")),NA,as.character(urban.pond.data$emergent_type)))
urban.pond.data$floating_type <- as.factor(ifelse((trimws(as.character(urban.pond.data$floating_type))==trimws("NA")),NA,as.character(urban.pond.data$floating_type)))
urban.pond.data$submergent_type <- as.factor(ifelse((trimws(as.character(urban.pond.data$submergent_type))==trimws("NA")),NA,as.character(urban.pond.data$submergent_type)))
urban.pond.data$algae_type <- as.factor(ifelse((trimws(as.character(urban.pond.data$algae_type))==trimws("NA")),NA,as.character(urban.pond.data$algae_type)))


# Here is the structure of the input data frame:
str(urban.pond.data)                            
attach(urban.pond.data)                            
# The analyses below are basic descriptions of the variables. After testing, they should be replaced.                 

summary(sampledate)
summary(name)
summary(pond)
summary(latitude)
summary(longitude)
summary(age)
summary(area_ha)
summary(perimeter_m)
summary(depth_m)
summary(secchi_m)
summary(cl_mgL)
summary(so4_mgL)
summary(tss_gL)
summary(om_perc)
summary(chla_ugL)
summary(dic_mgL)
summary(doc_mgL)
summary(tic_mgL)
summary(toc_mgL)
summary(avsnow_cm)
summary(totice_cm)
summary(blackice_cm)
summary(whiteice_cm)
summary(nh4_ugL)
summary(no3no2_ugL)
summary(srp_ugL)
summary(openwater_perc)
summary(emergent_perc)
summary(floating_perc)
summary(submergent_perc)
summary(algae_perc)
summary(emergent_type)
summary(floating_type)
summary(submergent_type)
summary(algae_type) 
                # Get more details on character variables
                 
summary(as.factor(urban.pond.data$name)) 
summary(as.factor(urban.pond.data$pond)) 
summary(as.factor(urban.pond.data$emergent_type)) 
summary(as.factor(urban.pond.data$floating_type)) 
summary(as.factor(urban.pond.data$submergent_type)) 
summary(as.factor(urban.pond.data$algae_type))
detach(urban.pond.data)               

## Objective 2 ##
library(ggplot2)
doc_bp <- ggplot(urban.pond.data, aes(x=pond, y=doc_mgL)) +
  geom_boxplot() +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1, vjust = 1)) +
  labs(x="Pond", y="Dissolved Organic Carbon (mg/L)")
doc_bp #HP-UW has lower DOC than every other pond

urban.pond.data$log_cl <- log(urban.pond.data$cl_mgL) #log values for better comparison
urban.pond.data$log_no3no2 <- log(urban.pond.data$no3no2_ugL)

no3.cl <- ggplot(urban.pond.data, aes(x=log_no3no2, y=log_cl)) + 
  geom_point() +
  theme_bw() +
  geom_smooth(method = "lm") +
  labs(x="Log NO3 and NO2", y="Log Chloride")
no3.cl #no visual correlation
  
no3.cl.lm <- lm(log_no3no2 ~ log_cl, data=urban.pond.data)
summary(no3.cl.lm) #allegedly a significant relationship (p=0.001), but R^2 is only 0.08

hist_cl <- ggplot(urban.pond.data, aes(x = cl_mgL)
) +
  geom_histogram(fill = "grey",
                 color = "black",
                 binwidth = 20
  ) +
  labs(x = "Pond", y = "Count") +
  theme_bw()
hist_cl #bulk data is right skewed
hist_cl_by_pond <-  hist_cl + facet_wrap(~name)
hist_cl_by_pond #none of the ponds are normal, many are right skewed

