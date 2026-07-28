# Cyclistic Bike-Share Analysis

**Business task:** How do annual members and casual riders use Cyclistic bikes differently?

Capstone case study for the Google Data Analytics Professional Certificate. The analysis compares rider behavior across the Divvy 2019-Q1 and 2020-Q1 trip datasets, cleaned and analyzed in R, with findings delivered as a stakeholder presentation.

## Repository contents

| File | Description |
|---|---|
| [`analysis/cycling_report_final.Rmd`](analysis/cycling_report_final.Rmd) | R Markdown report: data preparation, summary statistics, and visualizations |
| [`presentation/Cyclistic_Presentation_Draft2.pdf`](presentation/Cyclistic_Presentation_Draft2.pdf) | Final stakeholder deck (PDF, viewable in browser) |
| [`presentation/Cyclistic_Presentation_Draft2.pptx`](presentation/Cyclistic_Presentation_Draft2.pptx) | Final stakeholder deck (original PowerPoint) |
| [`documentation/Data_Journal_Final.pdf`](documentation/Data_Journal_Final.pdf) | Data journal documenting the day-by-day prep and cleaning process (PDF) |
| [`documentation/Data_Journal_Final.docx`](documentation/Data_Journal_Final.docx) | Data journal (original Word document) |

## Data

Divvy public trip data for 2019-Q1 and 2020-Q1, provided by Motivate International Inc. under the [Divvy data license](https://divvybikes.com/data-license-agreement). The raw trip files are not included in this repository; they can be downloaded from the [Divvy trip data portal](https://divvy-tripdata.s3.amazonaws.com/index.html). To re-run the report, place the prepared Excel files in `analysis/data/`.

Rider age and gender fields were excluded from the core analysis since the business question concerns usage behavior, not demographics.

## Tools

- **R / RStudio** with `tidyverse`, `lubridate`, `scales`, and `readxl` for cleaning, transformation, and visualization
- **Excel** for initial data inspection and formatting checks
- **PowerPoint** for the stakeholder presentation
- **Word** for process documentation

## Process

1. **Prepare:** Verified data validity, licensing, and fitness for the business task. Compared the 2019 and 2020 schemas.
2. **Clean:** Standardized column names and data types across years, normalized datetimes to the America/Chicago timezone, removed duplicates, and filtered out rides with non-positive durations or durations over 24 hours.
3. **Transform:** Derived `ride_length` (minutes) and `day_of_week`, then merged both quarters into a single `all_trips` table.
4. **Analyze:** Built summary statistics and weekly usage tables grouped by user type, then visualized ride counts, ride length distributions, and average ride length by day.
5. **Share:** Compiled findings and recommendations into the stakeholder presentation.

## Key findings

- Members take shorter rides, averaging about 12 minutes, clustered in the 5 to 20 minute band, and ride mostly on weekdays. This is consistent with commuting behavior.
- Casual riders average about 28 minutes per ride with a flatter, wider distribution, and their usage surges on weekends.
- Casual riders show a strong weekend effect: average trip length rises markedly on Saturday and Sunday after mid-week lows.

## Recommendations

1. **Incentivize short trips:** Members value quick rides, so keep docking stations plentiful and accessible to encourage repeat use.
2. **Weekend campaigns:** Run promotions and events on Saturday and Sunday to capture tourists and occasional riders when casual usage peaks.
3. **Membership offers:** Target long-riding casual users with discounts or loyalty programs designed to convert them into members.

## Next steps

Planned deeper analysis includes significance testing (for example, a t-test on ride length by user type), modeling the drivers of ride time and frequency, and predicting membership conversion potential among casual riders.

## Author

Marvyn Whittaker
