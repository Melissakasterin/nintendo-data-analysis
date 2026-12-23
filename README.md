# Nintendo Sales Analysis: Switch 2 vs. Switch

Exploratory data analysis of Nintendo's console and software sales with Python, pandas and matplotlib. The core of the project compares the first six quarters of the **Nintendo Switch 2** (launched June 2025) with the first six quarters of the original **Nintendo Switch** (launched March 2017).

All figures come from Nintendo's official Investor Relations publications. Each value was checked against the original source, and the checks are documented in a [source log](data/raw/source_log.csv).

---

**Interactive dashboard:** [View on Tableau Public](https://public.tableau.com/app/profile/melissa.kasterin/viz/nintendo_dashboard_17980656019720/NintendoDashboard)

## Key Findings

| | Result |
|---|---|
| **Launch comparison** | After 6 quarters on the market, the Switch 2 reached **26.35 million** units, compared to **19.67 million** for the Switch. |
| **Quarter by quarter** | The Switch 2 outsold the Switch in **5 of the first 6 quarters**. The exception is quarter 4, the Switch's holiday quarter. |
| **Switch 2 seasonality** | The strongest Switch 2 quarter was the holiday quarter Oct–Dec 2025 (**7.01 million**), higher than the launch quarter. Jul–Sep 2026 (**2.67 million**) was below the same quarter a year earlier (**4.54 million**). |
| **Software per console** | Life-to-date, the Switch has the highest software-to-hardware ratio (**10.14**) of the four consoles analyzed. The Switch 2 (2.78) is not directly comparable because it has been on the market for a much shorter time. |

Data as of **September 30, 2026** (Wii U top titles: March 31, 2026).

![Cumulative hardware sales after launch: Switch vs. Switch 2](reports/figures/launch_comparison_cumulative.png)

---

## What This Project Demonstrates

- **Data collection from primary sources:** figures transcribed from Nintendo earnings releases and IR pages, with document, page and table recorded for every value.
- **Data validation:** quarterly values reconciled against Nintendo's official life-to-date totals; rounding differences identified and documented.
- **Consistent derivation method:** quarterly figures calculated from fiscal year-to-date numbers using the same rule for both consoles.
- **Fair comparison design:** consoles aligned by *quarter since launch* instead of calendar date.
- **Analysis with pandas:** data inspection, quality checks (missing values, duplicates), grouping, aggregation, derived ratios and cumulative sums.
- **Visualization with matplotlib:** bar and line charts exported for reporting.
- **Careful interpretation:** results are stated together with their limitations; hypotheses are labeled as such.
- **Documentation and version control:** data dictionary, source log, reproducible notebooks and Git history.

---

## Research Questions

1. How many software units were sold per hardware unit on each console, and how far can this ratio be compared?
2. What are the best-selling games on the Switch 2, Switch and Wii U?
3. How did Switch 2 hardware sales develop quarter by quarter since launch?
4. How do Switch 2 sales compare with the Switch over the same time on the market?

---

## Data

All data was entered manually from official Nintendo Investor Relations publications. Units are **million units, worldwide, sell-in** (shipped to retailers).

| File | Content | Period / cut-off | Source |
|---|---|---|---|
| [`nintendo_lifetime_sales.csv`](data/raw/nintendo_lifetime_sales.csv) | Life-to-date hardware and software units for Switch 2, Switch, Wii U and Wii | as of Sep 30, 2026 | [Dedicated Video Game Sales Units](https://www.nintendo.co.jp/ir/en/finance/hard_soft/index.html) |
| [`nintendo_top_titles.csv`](data/raw/nintendo_top_titles.csv) | Top 5 titles per platform (Switch 2, Switch, Wii U) | Sep 30, 2026 (Switch 2, Switch); Mar 31, 2026 (Wii U) | [Top Selling Title Sales Units](https://www.nintendo.co.jp/ir/en/finance/software/index.html) |
| [`switch2_quarterly_hardware.csv`](data/raw/switch2_quarterly_hardware.csv) | Switch 2 hardware units per quarter | Apr–Jun 2025 to Jul–Sep 2026 | Nintendo earnings releases |
| [`launch_comparison_hardware.csv`](data/raw/launch_comparison_hardware.csv) | Hardware units per quarter for the first 6 quarters of Switch and Switch 2, aligned by quarter since launch | Switch: Jan–Mar 2017 to Apr–Jun 2018; Switch 2: Apr–Jun 2025 to Jul–Sep 2026 | Nintendo earnings releases |

**Documentation**

- [Data dictionary](data/README.md): column names, types, descriptions and units for every CSV file.
- [Source log](data/raw/source_log.csv): for each value the reported figures, source document, URL, page, table, verification status and calculation notes.

---

## Methodology

1. **Collection:** figures taken from Nintendo IR web pages and quarterly earnings releases (PDF) and stored as CSV files in `data/raw/`.
2. **Verification:** every value compared with the original document; the result is recorded in `source_log.csv`.
3. **Deriving quarterly values:** Nintendo reports fiscal year-to-date figures (fiscal year starts in April). The first quarter of each fiscal year is taken as reported; later quarters are the difference between two consecutive year-to-date figures. The same rule is applied to both consoles.
4. **Validation:** the six derived quarters add up to the official life-to-date totals (Switch 2: 26.35 million; Switch: 19.67 million as of June 2018).
5. **Analysis:** data quality checks (missing values, duplicates), software-to-hardware ratio, grouping by platform, cumulative sums per console with `groupby().cumsum()`.
6. **Alignment:** for the launch comparison, both consoles are indexed by quarter since launch (1 = launch quarter).
7. **Visualization and interpretation:** charts created with matplotlib and interpreted in each notebook.

---

## Notebooks

| Notebook | Content |
|---|---|
| [`01_data_overview.ipynb`](notebooks/01_data_overview.ipynb) | Lifetime sales: data inspection, quality checks, software-to-hardware ratio |
| [`02_top_selling_titles.ipynb`](notebooks/02_top_selling_titles.ipynb) | Top 5 games per platform: combined sales and best-selling title per platform |
| [`03_quarterly_sales.ipynb`](notebooks/03_quarterly_sales.ipynb) | Switch 2 hardware sales per quarter since launch |
| [`04_launch_comparison.ipynb`](notebooks/04_launch_comparison.ipynb) | Switch vs. Switch 2: quarterly and cumulative sales after launch |
| [`00_pandas_practice.ipynb`](notebooks/00_pandas_practice.ipynb) | Learning notebook with pandas basics (filtering, sorting, grouping); not part of the analysis |

---

## Results

### 1. Launch Comparison: Switch vs. Switch 2

| Quarter since launch | Switch 2 | Switch |
|---:|---|---|
| 1 | 5.82 (Apr–Jun 2025) | 2.74 (Jan–Mar 2017) |
| 2 | 4.54 (Jul–Sep 2025) | 1.97 (Apr–Jun 2017) |
| 3 | 7.01 (Oct–Dec 2025) | 2.92 (Jul–Sep 2017) |
| 4 | 2.49 (Jan–Mar 2026) | 7.24 (Oct–Dec 2017) |
| 5 | 3.82 (Apr–Jun 2026) | 2.92 (Jan–Mar 2018) |
| 6 | 2.67 (Jul–Sep 2026) | 1.88 (Apr–Jun 2018) |
| **Total** | **26.35** | **19.67** |

*Hardware units in millions.*

![Quarterly hardware sales after launch](reports/figures/launch_comparison_hardware.png)

- The Switch 2 sold more consoles in 5 of 6 quarters. The holiday season falls into different launch quarters: quarter 3 for the Switch 2, quarter 4 for the Switch.
- The cumulative view is the fairer comparison, because both consoles had exactly one holiday season within their first six quarters.
- Both consoles launched in the last month of a fiscal quarter, so quarter 1 covers only about four weeks for each.

### 2. Switch 2 Quarterly Hardware Sales

![Switch 2 quarterly hardware sales](reports/figures/switch2_quarterly_hardware.png)

- Highest: **Oct–Dec 2025** with 7.01 million units (holiday quarter).
- Lowest: **Jan–Mar 2026** with 2.49 million units, directly after the holiday season.
- Jul–Sep 2026: 2.67 million units, compared to 4.54 million in Jul–Sep 2025.

Possible reasons for the decline (for example, the end of the launch period) are hypotheses only. The data shows *what* happened, not *why*.

### 3. Software-to-Hardware Ratio

| Platform | Hardware (millions) | Software (millions) | Software per hardware unit |
|---|---:|---:|---:|
| Switch | 157.20 | 1,593.87 | 10.14 |
| Wii | 101.63 | 921.85 | 9.07 |
| Wii U | 13.56 | 103.60 | 7.64 |
| Switch 2 | 26.35 | 73.21 | 2.78 |

![Software-to-hardware ratio](reports/figures/software_hardware_ratio.png)

The ratios are life-to-date. The Switch has been on the market since 2017, the Switch 2 only since 2025, so the Switch 2 value mainly reflects its shorter time on the market.

### 4. Best-Selling Games

| Platform | Best-selling title | Units (millions) | Combined top 5 (millions) |
|---|---|---:|---:|
| Switch | Mario Kart 8 Deluxe | 72.00 | 226.47 |
| Switch 2 | Mario Kart World | 16.48 | 32.03 |
| Wii U | Mario Kart 8 | 8.46 | 30.76 |

![Best-selling game per platform](reports/figures/top_selling_games.png)

A Mario Kart title is the best-selling game on all three platforms. The combined values cover only the five listed titles per platform, not total software sales.

#### Share of the top five in all software sales

| Platform | Top five (millions) | All software (millions) | Share |
|---|---:|---:|---:|
| Switch 2 | 32.03 | 73.21 | 43.8% |
| Wii U | 30.76 | 103.60 | 29.7% |
| Switch | 226.47 | 1,593.87 | 14.2% |

The top five games of the Switch sold far more units than those of the other two consoles, but they make up only 14.2% of all Switch software sales. On the Switch 2, the share is 43.8%, so sales are concentrated on a few big titles. One possible reason is that the Switch 2 has only been on the market since June 2025 and Mario Kart World was also sold in a bundle with the console.

The shares were calculated with SQL (SQLite), see [`top_titles_analysis.sql`](sql/top_titles_analysis.sql). For the Wii U, the top titles are as of March 31, 2026, while total software sales are as of September 30, 2026.
---

## Limitations

- **Sell-in, not sell-through:** Nintendo reports units shipped to retailers, not units sold to consumers.
- **Different market conditions:** the launch comparison aligns time on the market, but prices, game libraries and market environment differed between 2017 and 2025.
- **Short launch quarter:** quarter 1 covers only about four weeks for both consoles.
- **Life-to-date ratios:** consoles released in different years had different amounts of time to accumulate sales. A ratio is not the number of games owned by each user.
- **Bundles:** software figures include units bundled with hardware (for example, Mario Kart World in a Switch 2 bundle).
- **Title-specific reporting:** Pokémon Legends: Z-A – Nintendo Switch 2 Edition counts only the Switch 2 Edition (13.31 million combined with the Switch version, according to Nintendo). Pokémon Pokopia includes only units sold outside Japan.
- **Different cut-off dates:** Wii U top titles are as of March 31, 2026; Switch and Switch 2 as of September 30, 2026. The Wii is not part of the top-title comparison because Nintendo does not publish such a list for it.
- **Rounding:** Nintendo rounds each figure to 10,000 units. Quarterly values derived from year-to-date figures can differ by 0.01 million from values derived from life-to-date totals (e.g. Jul–Sep 2017: 2.92 vs. 2.93), and cumulative sums can differ from official totals by 0.01 million at single points (e.g. Dec 2017: 14.87 vs. 14.86). Details are in the source log.

---

## Tech Stack

Python · pandas · matplotlib · SQL (SQLite) · Tableau Public · Jupyter Notebook · Git / GitHub

## How to Run

```bash
git clone https://github.com/Melissakasterin/nintendo-data-analysis.git
cd nintendo-data-analysis

python3 -m venv .venv
source .venv/bin/activate      # Windows: .venv\Scripts\activate
pip install -r requirements.txt

jupyter notebook
```

Open the notebooks from the `notebooks/` folder. They use relative paths (`../data/raw/`) and save charts to `reports/figures/`.

## Project Structure

```text
nintendo-data-analysis/
├── data/
│   ├── raw/
│   │   ├── launch_comparison_hardware.csv
│   │   ├── nintendo_lifetime_sales.csv
│   │   ├── nintendo_top_titles.csv
│   │   ├── source_log.csv
│   │   └── switch2_quarterly_hardware.csv
│   ├── nintendo.db            # SQLite database for the SQL queries
│   └── README.md              # data dictionary
├── notebooks/
│   ├── 00_pandas_practice.ipynb
│   ├── 01_data_overview.ipynb
│   ├── 02_top_selling_titles.ipynb
│   ├── 03_quarterly_sales.ipynb
│   └── 04_launch_comparison.ipynb
├── reports/
│   └── figures/               # charts used in this README
├── sql/
│   └── top_titles_analysis.sql
├── .gitignore
├── LICENSE
├── README.md
└── requirements.txt
```

## Next Steps

- Extend the launch comparison to the Wii U and Wii.
- Explore regional sales data.
- Calculate the share of the holiday quarter in yearly sales.

## Author

**Melissa Kasterin** – Data and Information Science student at TH Köln
[LinkedIn](https://www.linkedin.com/in/melissa-kasterin-aa24713ba/) · [GitHub](https://github.com/Melissakasterin)

## License

This project is licensed under the [MIT License](LICENSE).
