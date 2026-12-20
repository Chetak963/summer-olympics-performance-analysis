# Summer Olympics Performance Analysis

An end-to-end analysis of Summer Olympic medal results from **1976 to 2008** (127 countries, nine Games) using **Python, SQL Server and Power BI**.

The project covers data cleaning, exploratory analysis, SQL analysis and interactive dashboards.

![Olympics Dashboard](images/dashboard_athlete_records.png)
![Olympics Dashboard](images/dashboard_medals_awarded.png)

---

## Two Ways of Counting Medals

Every row in the dataset is **one athlete's medal**, not one medal. A team gold, such as a basketball team's, appears once for each team member. This project therefore reports two measures, and they give different answers:

| Measure | What it counts | Total |
|---|---|---:|
| **Athlete medal records** | One row per athlete and medal | 15,315 |
| **Medals awarded** | One per Games, event, medal type and country | about 7,130 |

Rankings can change a lot between the two. For example, **Australia is 3rd by athlete records (798) but 7th by medals awarded (273)**, because it wins many team-sport medals (hockey, water polo, softball), and the **United States leads on both** (1,992 records, 874 medals).

---

## Key Findings

- **United States dominates:** 874 medals awarded, including 341 golds. The next countries by medals awarded are the Soviet Union (451), China (384), East Germany (318), Russia (316), Germany (293), Australia (273), France (245), United Kingdom (235) and Italy (221).
- **Top sport depends on the measure.** Aquatics has the most athlete records (2,210), but **Athletics has the most medals awarded (1,156)**, followed by Aquatics (1,040), Wrestling (533), Gymnastics (444), Boxing (416) and Judo (396). Team sports are inflated in the records: Baseball has about 22 records per medal, Football 17 and Hockey 16.
- **More medals were awarded over time.** Medals awarded rose from 613 in 1976 to 956 in 2008 (+56%), and athlete records rose by the same proportion (1,305 to 2,042). The growth comes from more medal events, not larger teams.
- **Women's share increased strongly.** Women's events were 24.0% of medals awarded in 1976 and 41.3% in 2008. Women's share of athlete records rose from 29% to 46%.
- **Bronze is the most common medal** (35.7% of medals awarded), because several sports award two bronze medals per event, such as judo, boxing and wrestling.

---

## Data

| Item | Value |
|---|---|
| Period | 1976 to 2008 (Summer Games) |
| Records after cleaning | 15,315 athlete medal records |
| Countries | 127 (including Soviet Union, East Germany and Russia, listed separately) |
| Columns | City, Year, Sport, Discipline, Event, Athlete, Gender, Country_Code, Country, Event_gender, Medal |

---

## Workflow

### 1. Data cleaning (Python)
Removed completely empty rows and duplicate records, converted `Year` to integer, and saved a UTF-8 CSV (`Summer-Olympic-medals-1976-to-2008-clean.csv`).

### 2. Exploratory analysis (Python, Pandas, Matplotlib, Seaborn)
Medal distribution, trends by year, gender split, top countries and sports, country-sport performance, and a comparison of countries between an early period (1976 to 1992) and a recent period (1996 to 2008). A final section compares athlete records with medals awarded.

### 3. SQL analysis (SQL Server)

| Script | Content |
|---|---|
| `01_Data_Validation.sql` | Record counts and duplicate checks |
| `02_Medal_Analysis.sql` | Medals by country and type, top countries |
| `03_Country_Performance.sql` | Country performance by year, change from previous Games (`LAG`) |
| `04_Sport_Analysis.sql` | Sport rankings and medal types |
| `05_Time_Series_Analysis.sql` | Medals by year and change between Games |
| `06_Dashboard_Views.sql` | Views that feed the Power BI dashboard |
| `07_Distinct_Medals.sql` | Medals awarded (one per event, medal type and country), compared with athlete records |

SQL concepts used: `GROUP BY`, `CASE`, `SUM`, `COUNT`, `DISTINCT`, CTEs, `LAG()`, `RANK()`, window functions and views.

### 4. Power BI dashboard
Two pages: the first reports **athlete medal records** (KPI cards, medal trend, top sports and countries), and the second reports **medals awarded** with year and country slicers.

---

## Limitations

- **Athlete-level data.** The first dashboard page and `02` to `06` scripts count athlete records, which inflate team sports. Use the "medals awarded" measure for rankings.
- **Medals awarded is an estimate.** It counts one medal per Games, discipline, event, gender, medal type and country, so two medals of the same type won by one country in the same event would count once.
- **Countries change over time.** Soviet Union, East Germany, Russia and Germany are separate in the data, and the 1980 and 1984 Games had large boycotts, which affects trends.
- **The data ends in 2008,** and it covers medal winners only (no participation data).

---

## Project Structure

```text
summer-olympics-performance-analysis/
|
|-- data/
|   |-- Summer-Olympic-medals-1976-to-2008.csv
|   `-- Summer-Olympic-medals-1976-to-2008-clean.csv
|
|-- notebooks/
|   `-- 01_Summer_Olympics_EDA.ipynb
|
|-- sql/
|   |-- 01_Data_Validation.sql
|   |-- 02_Medal_Analysis.sql
|   |-- 03_Country_Performance.sql
|   |-- 04_Sport_Analysis.sql
|   |-- 05_Time_Series_Analysis.sql
|   |-- 06_Dashboard_Views.sql
|   `-- 07_Distinct_Medals.sql
|
|-- dashboard/
|   `-- dashboard.pbix
|
|-- images/
|   `-- dashboard.png
|
|-- README.md
|-- requirements.txt
`-- .gitignore
```

---

## How to Run

1. Create a database named `OlympicsAnalysis` and import the cleaned CSV into `dbo.Olympics`.
2. Run the SQL scripts in `sql/` in numeric order.
3. Run `notebooks/01_Summer_Olympics_EDA.ipynb` (install the libraries in `requirements.txt` first).
4. Open `dashboard/dashboard.pbix` in Power BI Desktop and refresh.

---

## Author

**Chetak Kumar Majhi**
GitHub: [Chetak963](https://github.com/Chetak963) | LinkedIn: [chetak-majhi](https://www.linkedin.com/in/chetak-majhi/)
