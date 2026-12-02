#----Script Header-------------------------####
# Date:         2026-12-02
# Author:       Turkuler  
# Filename:     2026_02.R
# Description:  day 2 script
#               
#               
# Project:      advent of code
#-------------------------------------------###

library(here)
library(tidyverse)

pat <- c("r", "o", "y", "g", "b", "v")

task <- read_file(here("data", "day2_task1")) %>% 
  str_split(pattern="") %>% 
  unlist() %>% 
  tibble() %>% 
  rename(pattern = 1)

first_letter <- "r"
first_pos <- which(str_detect(pat, first_letter))

df <- bind_rows(bind_cols(pattern = first_letter,
                            loc = first_pos),
                  task) %>% 
  rowwise() %>% 
  mutate(loc = which(str_detect(pat, pattern))) %>% 
  ungroup() %>% 
  mutate(loc_new = loc + 6 * cumsum(c(0, diff(loc) <= 0)))

df %>% 
  summarise(sum(diff(loc_new)))
