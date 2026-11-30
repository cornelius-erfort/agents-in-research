# Rebuild the analysis files from data/raw. Does not download.

args <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)
script <- sub("^--file=", "", args[[1]])
root <- normalizePath(file.path(dirname(script), ".."))
setwd(root)

library(dplyr)
library(ggplot2)
library(readr)

ches <- read_csv(
  "data/raw/CHES_2024_final_v2.csv",
  show_col_types = FALSE
)
parties <- read_csv(
  "data/raw/view_party.csv",
  show_col_types = FALSE
)
elections <- read_csv(
  "data/raw/view_election.csv",
  show_col_types = FALSE,
  col_types = cols(
    election_date = col_date(),
    party_id = col_double(),
    vote_share = col_double()
  )
)

xwalk <- parties %>%
  filter(!is.na(chess)) %>%
  transmute(
    pg_party_id = party_id,
    chess = as.integer(chess),
    country_name,
    pg_short = party_name_short,
    pg_english = party_name_english
  )

latest <- elections %>%
  filter(election_type == "parliament", !is.na(vote_share)) %>%
  group_by(party_id) %>%
  slice_max(election_date, n = 1, with_ties = FALSE) %>%
  ungroup() %>%
  transmute(
    pg_party_id = party_id,
    election_date,
    vote_share
  )

cross <- xwalk %>%
  left_join(latest, by = "pg_party_id") %>%
  group_by(chess) %>%
  mutate(n_parlgov_parties = n()) %>%
  arrange(desc(!is.na(vote_share)), desc(election_date), desc(vote_share)) %>%
  mutate(kept = row_number() == 1) %>%
  ungroup()

ambiguous <- cross %>%
  filter(n_parlgov_parties > 1, !kept) %>%
  count(chess, name = "dropped")

kept <- cross %>% filter(kept)

joined <- ches %>%
  mutate(party_id = as.integer(party_id)) %>%
  left_join(kept, by = c("party_id" = "chess"))

country_lookup <- joined %>%
  filter(!is.na(country_name)) %>%
  distinct(country, country_name)

joined <- joined %>%
  left_join(country_lookup, by = "country", suffix = c("", ".lookup")) %>%
  mutate(country_name = coalesce(country_name, country_name.lookup)) %>%
  select(-country_name.lookup)

joined <- joined %>%
  mutate(
    reason = case_when(
      is.na(pg_party_id) ~ "No ParlGov party carries this CHES id",
      is.na(vote_share) ~ "ParlGov has the party and no parliamentary vote share",
      is.na(lrgen) ~ "CHES left-right score is missing",
      election_date < as.Date("2019-01-01") ~
        "Latest ParlGov parliamentary election is before 2019",
      TRUE ~ NA_character_
    )
  )

matched <- joined %>% filter(is.na(reason))
unmatched <- joined %>% filter(!is.na(reason))

plot_df <- matched %>%
  transmute(
    country = country_name,
    party,
    pg_short,
    pg_english,
    lrgen,
    ches_vote = vote,
    vote_share,
    vote_gap = round(vote - vote_share, 2),
    election_date
  ) %>%
  arrange(country, desc(vote_share))

dir.create("data/analysis", showWarnings = FALSE)
dir.create("output", showWarnings = FALSE)

write_csv(plot_df, "data/analysis/merged.csv")
write_csv(plot_df, "output/table.csv")
unmatched_out <- unmatched %>%
  transmute(
    country = coalesce(as.character(country_name), paste("code", country)),
    country_code = country,
    party,
    reason
  ) %>%
  arrange(country, party)

write_csv(unmatched_out, "output/unmatched.csv")

counts <- tibble(
  n_ches = nrow(ches),
  n_xwalk = n_distinct(xwalk$chess),
  n_ambiguous = n_distinct(ambiguous$chess),
  n_matched = nrow(plot_df),
  n_unmatched = nrow(unmatched),
  n_countries = n_distinct(plot_df$country),
  n_vote_gap = sum(abs(plot_df$vote_gap) > 2, na.rm = TRUE),
  earliest_election = as.character(min(plot_df$election_date)),
  latest_election = as.character(max(plot_df$election_date))
)
write_csv(counts, "output/counts.csv")

examples <- unmatched_out %>%
  group_by(reason) %>%
  slice_head(n = 2) %>%
  ungroup() %>%
  slice_head(n = 5) %>%
  transmute(line = sprintf("- %s, %s. %s.", party, country, reason)) %>%
  pull(line)

merge_md <- c(
  "# Merge log",
  "",
  "Rule. Keep a CHES party when three things are true: ParlGov has its id, a parliamentary vote share, and a CHES left-right score. Drop the row if that election is before 2019, so the vote share is from the same period as the 2024 expert score. Do not impute.",
  "",
  sprintf("- Rows in the CHES file: %s", counts$n_ches),
  sprintf("- Distinct CHES ids in the ParlGov party file: %s", counts$n_xwalk),
  sprintf("- CHES ids that match more than one ParlGov party: %s. The kept row is the one with a vote share, then the latest election, then the higher share.", counts$n_ambiguous),
  sprintf("- Parties in the figure: %s, across %s countries", counts$n_matched, counts$n_countries),
  sprintf("- Parties left out: %s", counts$n_unmatched),
  sprintf("- Parliamentary elections in the figure run from %s to %s", counts$earliest_election, counts$latest_election),
  sprintf("- Parties where the CHES vote and the ParlGov vote differ by more than 2 points: %s. The figure uses the ParlGov share.", counts$n_vote_gap),
  "",
  "Five parties left out:",
  "",
  examples,
  ""
)
writeLines(merge_md, "data/MERGE.md")

figure <- ggplot(plot_df, aes(lrgen, vote_share)) +
  geom_point(color = "#1f4e79", alpha = 0.85, size = 2.2) +
  geom_text(
    data = plot_df %>% filter(vote_share >= 30),
    aes(label = party),
    size = 3,
    color = "#5d6570",
    vjust = -0.7,
    check_overlap = TRUE
  ) +
  scale_x_continuous(limits = c(0, 10), breaks = seq(0, 10, 2)) +
  labs(
    x = "Expert left-right (0 left, 10 right)",
    y = "Latest parliamentary vote share (%)",
    title = "Where experts place parties, and how large they were",
    subtitle = "CHES 2024 positions. ParlGov vote share from each party's latest parliamentary election."
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(color = "#1f4e79", face = "bold"),
    plot.subtitle = element_text(color = "#5d6570", size = 10),
    panel.grid.minor = element_blank()
  )

ggsave(
  "output/figure.png",
  figure,
  width = 9,
  height = 6.2,
  dpi = 140,
  bg = "white"
)

message("Wrote ", counts$n_matched, " parties, left out ", counts$n_unmatched)
