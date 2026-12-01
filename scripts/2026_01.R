#----Script Header-------------------------####
# Date:         2026-12-01
# Author:       Turkuler  
# Filename:     2026_01.R
# Description:  day 1 script
#               
#               
# Project:      advent of code
#-------------------------------------------###

library(here)
library(tidyverse)

df <- read_delim(here("data", "day1_task1"), delim = "\t", col_names = FALSE)

res <- df %>% count(X1, sort = T) %>% 
  slice(1:3) %>% 
  pull(X1)

res[1]*res[2]*res[3]
