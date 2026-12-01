############################################################################
# Organization: WHO LAB
# Project: K01 Aim 1: Surface level PFAS exposure map
# Author(s): Jordan Fischbach
# Purpose: Upload all raw data
################################################################################
source(here::here("R/0-config.R")) 
################################################################################
# Import UCMR3 data --------------------------------------------
# 
# 1. UCMR3 data downloaded from https://www.epa.gov/dwucmr/occurrence-data-unregulated-contaminant-monitoring-rule 
  ## downloaded 09/14/2026 
  ## last file update listed: 04/03/2024
# 2. Click "UCMR 3 Occurrence Data Text Files (zip)" under "UCMR 3 (2013-2015) Occurrence Data" to download
# 3. Save .txt file  to your project directory
# 4. Read in data, clean, filter to only PFAS data, save
ucmr3 <-  fread(file = here("data/raw/ucmr3/UCMR3_All.txt"),   
                quote = "", # Treat " " as normal character
                encoding = "Latin-1") %>% # EPA encoding type (R default - UTF-8)
  filter(Contaminant %in% pfas3) 
fwrite(ucmr3, here("data/intermediate/ucmr3_pfas_raw.csv"))


# Import UCMR5 data -------------------------------------------------------
# 1. UCMR5 data downloaded from https://www.epa.gov/dwucmr/occurrence-data-unregulated-contaminant-monitoring-rule
  ## downloaded 10/16/2026 - last file update 10/15/2026
# 2. Click "UCMR 5 Occurrence Data Text Files (zip)" under "UCMR 5 (2023-2025) Occurrence Data" to download
# 3. Save .txt file to your project directory
# 4. Read in data, clean, filter to only PFAS data, save
ucmr5 <- fread(file = here("data", "raw", "ucmr5", "UCMR5_All.txt"),   
               quote = "",
               encoding = "Latin-1") %>% 
  filter(Contaminant %in% pfas5)
fwrite(ucmr5, here("data", "intermediate", "ucmr5_pfas_raw.csv"))






# Import state data  ------------------------------------------------------
# 1. Dr. Jahred Liddie's PFAS state monitoring data received upon request
liddie_state_data <- read_csv(here("data/raw/Jahred_PFAS_SSD_112026(in).csv"))

