################################################################################
# Organization: WHO LAB
# Project: K01 Aim 1: Surface level PFAS exposure map
# Author(s): Jordan Fischbach
# Purpose: Configuration file for global variables, data upload, and file path specifications
################################################################################
# Restore r environment 
renv::restore()
################################################################################

# Load libraries ----------------------------------------------------------
library(here)
library(renv)
library(tidyverse)
library(data.table)
library(lubridate)
library(readxl)
library(sf)
library(terra)
library(tidyterra)
library(tigris)
  options(tigris_use_cache = TRUE)
library(ggplot2)
library(fs)


# Global variables --------------------------------------------------------
# PFAS included in UCMR3, UCMR5, and state data 
pfas3 <- c("PFBS","PFHpA","PFHxS","PFNA","PFOA","PFOS")
pfas5 <- c("PFOS", "PFOA", "HFPO-DA", "PFHxS", "PFNA", "PFBS", "PFBA", "PFHxA", "PFDA", "6:2 FTS", "8:2 FTS", "4:2 FTS", "ADONA", "11Cl-PF3OUdS", "9Cl-PF3ONS", "NFDHA", "PFEESA", "PFMPA", "PFMBA", "PFDoA", "PFHpS", "PFHpA", "PFPeS", "PFPeA", "PFUnA", "NEtFOSAA", "NMeFOSAA", "PFTA", "PFTrDA")
pfas_liddie <- c("PFBS", "PFHxS", "PFOS", "PFOA", "PFNA")



################################################################################
# Import EPA PWIS Map
################################################################################
## Version 3.0 downloaded from github (https://github.com/USEPA/ORD_SAB_Model/tree/main/Output_Data) (last updated: 03/17/2026; accessed: 10/09/2026)
pws <- read_sf(here("data", "raw", "EPA_CWS_V1")) %>% 
  select(PWSID, geometry)
saveRDS(pws, here("data", "intermediate", "epa_pws.rds"))

###############################################################################
# Import PWIS ZIP codes served, add geometries
################################################################################
# Shape files of ZCTAs to merge
zcta3 <- tigris::zctas(year = 2013) %>% 
  rename(ZIP = matches("^ZCTA5CE")) %>% 
  select(ZIP)
zcta5 <- tigris::zctas(year = 2023) %>% 
  rename(ZIP = matches("^ZCTA5CE")) %>% 
  select(ZIP)

# Shape files of UCMR 3 and 5 ZIP codes corresponding to PWSID
## Read in UCMR ZIP files and join ZCTA geometry
zip3 <- fread(here("data/raw/ucmr3/UCMR3_ZIPCodes.txt"),
              colClasses = list(character = "ZIPCODE")) %>% 
  rename(ZIP = "ZIPCODE") %>% 
  left_join(zcta3, by = "ZIP") 
saveRDS(zip3, here("data/intermediate/zip3"))

zip5 <- fread(here("data/raw/ucmr5/UCMR5_ZIPCodes.txt"), 
              colClasses = list(character = "ZIPCODE")) %>% 
  rename(ZIP = "ZIPCODE") %>% 
  left_join(zcta5, by = "ZIP") 
saveRDS(zip5, here("data/intermediate/zip5"))





