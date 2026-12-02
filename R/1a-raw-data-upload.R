############################################################################
# Organization: WHO LAB
# Project: K01 Aim 1: Surface level PFAS exposure map
# Author(s): Jordan Fischbach
# Purpose: Upload all raw data + light processing
################################################################################
source(here::here("R/0-config.R")) 
################################################################################
# PFAS SAMPLING DATA
################################################################################
# Import UCMR3 data --------------------------------------------
# 1. Go to UCMR Occurrence Data website https://www.epa.gov/dwucmr/occurrence-data-unregulated-contaminant-monitoring-rule 
# 2. Click "UCMR 3 Occurrence Data Text Files (zip)" under "UCMR 3 (2013-2015) Occurrence Data" to download
# 3. Save UCMR3_All.txt file to your project directory
  ## downloaded 09/14/2026 
  ## last listed update (date listed in file download): 04/03/2024
# 4. Read in data, clean, filter to only PFAS data, save
ucmr3_samples_raw <-  fread(file = here("data/raw/ucmr3/UCMR3_All.txt"),   
                quote = "", # Treat " " as normal character
                encoding = "Latin-1") %>% # EPA encoding type (R default - UTF-8)
  filter(Contaminant %in% pfas3) 
fwrite(ucmr3_samples_raw, here("data/intermediate/ucmr3_samples_raw.csv"))


# Import UCMR5 data -------------------------------------------------------
# 1. Go to UCMR Occurrence Data website (https://www.epa.gov/dwucmr/occurrence-data-unregulated-contaminant-monitoring-rule)
# 2. Click "UCMR 5 Occurrence Data Text Files (zip)" under "UCMR 5 (2023-2025) Occurrence Data" to download
# 3. Save UCMR5_All.txt file to your project directory
  ## downloaded 10/16/2026  
  ## last file update 10/15/2026
# 4. Read in data, clean, filter to only PFAS data, save
ucmr5_samples_raw <- fread(file = here("data", "raw", "ucmr5", "UCMR5_All.txt"), 
                           quote = "",
                           encoding = "Latin-1") %>% 
  filter(Contaminant %in% pfas5)

fwrite(ucmr5_samples_raw, here("data", "intermediate", "ucmr5_samples_raw.csv"))

# Import state data  ------------------------------------------------------
# Dr. Jahred Liddie's PFAS state monitoring data 
## Received upon request
liddie_state_data <- read_csv(here("data/raw/Jahred_PFAS_SSD_112026(in).csv"))

# EPA PFAS state state monitoring data
## 1. EPA state data uploaded from EPA site "PFAS  Analytic Tools (https://awsedap.epa.gov/public/extensions/PFAS_Tools/PFAS_Tools.html)
## 2. Select "Drinking Water - State" tab
## 3. Under left column "Scope of Drinking Water Samples for Public Water Systems (PWSs):", select "All samples at PWS"
## 4. Scroll to bottom data table and download full data table (download button located in top right corner of data table)
## 5. Save .xlsx file to your project directory
## 6. Read in data, clean, filter to only PFAS data, save
epa_state_data <- read_excel(here("data/raw/EPA_state_PFAS_data_112026.xlsx"))

################################################################################
# SPATIAL FILES
################################################################################
# Import EPA PWSID shape file ---------------------------------------------
# Version 3.0 downloaded from github (https://github.com/USEPA/ORD_SAB_Model/tree/main/Output_Data) 
## accessed: 10/09/2026
## last updated: 03/17/2026
# 1. Go to git repo USEPA/ORD_SAB_Model (https://github.com/USEPA/ORD_SAB_Model)
# 2. Select "Output_Data" Folder
# 3. Download EPA_CWS_V1.zip, save all contents to project directory
# 4. Read in shape file, select relevant variables
epa_pws_2026_sf <- read_sf(here("data", "raw", "EPA_CWS_V1")) %>% 
  select(PWSID, geometry)
saveRDS(pws, here("data", "intermediate", "epa_pws_2026_sf.rds"))


# Import ZCTAs shape files -----------------------------------------------------
# 1. Download ZCTAs from "tigris" package
# 2. Select relevant columns, rename for join with UCMR ZIP code files
  ## 2013 (UCMR3 start date) returns 2010 ZCTA files
  ## 2023 (UCMR5 start date) returns 2020 ZCTA files
census_zcta_2010_sf <- tigris::zctas(year = 2013) %>% 
  rename(ZIP = matches("^ZCTA5CE")) %>% 
  select(ZIP)
census_zcta_2020_sf <- tigris::zctas(year = 2023) %>% 
  rename(ZIP = matches("^ZCTA5CE")) %>% 
  select(ZIP)

# Import shape files of UCMR3 ZIP codes corresponding to PWSID -----------------
# 1. Go to UCMR Occurrence Data website (https://www.epa.gov/dwucmr/occurrence-data-unregulated-contaminant-monitoring-rule)
# 2. 
# Read in UCMR ZIP files and join ZCTA geometry
ucmr3_zip_2013 <- fread(here("data/raw/ucmr3/UCMR3_ZIPCodes.txt"),
                        colClasses = list(character = "ZIPCODE")) %>% 
  rename(ZIP = "ZIPCODE") %>% 
  left_join(zcta3, by = "ZIP") 
saveRDS(zip_2013, here("data/intermediate/ucmr3_zip_2013"))


# # Shape files of UCMR 5 ZIP codes corresponding to PWSID ----------------
zip5 <- fread(here("data/raw/ucmr5/UCMR5_ZIPCodes.txt"),  
              colClasses = list(character = "ZIPCODE")) %>% 
  rename(ZIP = "ZIPCODE") %>% 
  left_join(zcta5, by = "ZIP") 
saveRDS(zip5, here("data/intermediate/zip5"))


