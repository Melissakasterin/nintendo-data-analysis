# Data

All data in this project comes from the official Nintendo Investor Relations website:
https://www.nintendo.co.jp/ir/en/

## Folders

- `raw/` – data entered manually from Nintendo reports (never changed by hand afterwards)
- `processed/` – cleaned data created by the code in `notebooks/`

## Data Dictionary

### nintendo_lifetime_sales.csv

| Column | Type | Description | Unit |
|---|---|---|---|
| platform | text | Name of the Nintendo console platform | – |
| hardware_million | number | Total hardware units shipped worldwide since launch (life-to-date, sell-in), as of Sep 30, 2026 | million units |
| software_million | number | Total software units shipped worldwide since launch (life-to-date, sell-in), as of Sep 30, 2026 | million units |

### nintendo_top_titles.csv

| Column | Type | Description | Unit |
|---|---|---|---|
| platform | text | Name of the Nintendo console platform the game was released for | – |
| rank | number | Position within the platform's top 5 (1 = best-selling) | – |
| title | text | Name of the video game title | – |
| units_million | number | Total units shipped worldwide since release (life-to-date), as of Sep 30, 2026 (Switch 2, Switch) and Mar 31, 2026 (Wii U) | million units |

### switch2_quarterly_hardware.csv

| Column | Type | Description | Unit |
|---|---|---|---|
| fiscal_year | text | Nintendo's fiscal year, which runs from April to March (e.g. FY26 = Apr 2025 – Mar 2026) | – |
| fiscal_quarter | text | Nintendo's fiscal quarter (Q1, Q2, Q3 or Q4) | – |
| months | text | Calendar months covered by the quarter (e.g. Apr-Jun 2025) | – |
| hardware_million | number | Switch 2 hardware units shipped in this quarter only, not cumulative (FY27/Q2 calculated as six-month figure minus FY27/Q1) | million units |

### launch_comparison_hardware.csv

| Column | Type | Description | Unit |
|---|---|---|---|
| platform | text | Name of the Nintendo console platform being compared | – |
| quarter_since_launch | number | Quarter counted from launch (1 = launch quarter); aligns both consoles so they can be compared over the same time on the market | – |
| months | text | Calendar months covered by the quarter (e.g. Jan-Mar 2017) | – |
| hardware_million | number | Hardware units shipped in this quarter only, not cumulative. Derived from fiscal year-to-date figures in Nintendo's earnings releases (see source_log.csv) | million units |