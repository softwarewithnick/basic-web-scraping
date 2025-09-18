library(stringr)
library(dplyr)
library(rvest)

page = read_html("https://sports.yahoo.com/")

x = page %>%
  html_elements("._ys_1vbvpoy  ") %>%
  html_text()
x

info_1 = x[seq(1, length(x), 2)]
info_2 = x[seq(2, length(x), 2)]

team_1 = str_match(info_1, pattern = "([A-Z].*?)[A-Z]{2,}")[,2]
team_2 = str_match(info_2, pattern = "([A-Z].*?)[A-Z]{2,}")[,2]

team_1_slug = str_match(info_1, pattern = "[a-z]{2,}([A-Z]{2,})")[,2]
team_2_slug = str_match(info_2, pattern = "[a-z]{2,}([A-Z]{2,})")[,2]

team_1_record = str_match(info_1, pattern = "[A-Z]{2,}(\\d+.*?\\d+)[A-Z]")[,2]
team_2_record = str_match(info_2, pattern = "[A-Z]{2,}(\\d+.*?\\d+)[A-Z]")[,2]

team_1_live_score = str_match(info_1, pattern = "^(\\d+)[A-Za-z]")[,2]
team_2_live_score = str_match(info_2, pattern = "^(\\d+)[A-Za-z]")[,2]

df = data.frame(team_1 = team_1,
                team_1_slug = team_1_slug,
                team_1_record = team_1_record,
                team_1_live_score = team_1_live_score,
                team_2 = team_2,
                team_2_slug = team_2_slug,
                team_2_record = team_2_record,
                team_2_live_score = team_2_live_score)

scores_df = df %>%
  filter(!is.na(team_1_live_score)) %>%
  select(-team_1_record, -team_2_record)


