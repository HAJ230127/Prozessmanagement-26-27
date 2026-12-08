library(tidyverse)

daten <- read_csv("data/betriebsdaten.csv")

daten <- daten |>
  mutate(iok = if_else(
    is.na(masse_mm),
    NA_character_,
    if_else(
      round(abs(masse_mm - 10), 10) > 0.15,
      "ausserhalb",
      "in_Toleranz"
    )
  ))

tab <- table(maschine = daten$maschine, iok = daten$iok)

tab
