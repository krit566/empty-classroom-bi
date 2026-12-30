# The Empty Classroom: Where Government Schools Are Losing Students

Government school enrolment in India fell from 13.62 crore students in 2022-23 to 12.16 crore in 2024-25. National totals hide which states drive the loss and why. This business intelligence project asks where education departments should act first.

It is written for state education departments and Samagra Shiksha planners.

**Status: Week 2 of 9.** The dataset is built, cleaned and explored for the first time. The three questions below are not answered yet.

## What the national totals show

Enrolment in crore (1 crore = 10 million):

| Management | 2022-23 | 2023-24 | 2024-25 | Change, 2022-23 to 2024-25 |
|---|---|---|---|---|
| Government | 13.62 | 12.75 | 12.16 | -1.46 |
| Government aided | 2.62 | 2.55 | 2.48 | -0.15 |
| Private unaided | 8.42 | 9.00 | 9.59 | +1.17 |
| Others | 0.52 | 0.50 | 0.47 | -0.05 |

Private schools grew while government schools shrank, but national totals alone can't show that students moved from one to the other. That is question 2 below.

## First look at the states (Week 2)

- 35 of the 36 states and union territories lost government school students between 2022-23 and 2024-25. The median change was -8.4%.
- Bihar (32.0 lakh) and Uttar Pradesh (31.3 lakh) lost the most. Together they make up 43% of the national net fall.

The cleaning steps, summary outputs and charts are in the [Week 2 notebook](notebooks/week2_eda.ipynb). The [SQL file](sql/week2_queries.sql) holds separate practice queries on two sample databases, not on this project's data.

## Questions

1. Which states and class levels lost the most government school students?
2. Does each state's loss look like a shift to private schools or an overall fall in enrolment?
3. Are bigger losses linked to fewer schools or teachers?

The full [topic brief](docs/topic_brief.md) has the audience, tools and expected output.

## Dataset

The data files are not stored in this repo, because UDISE+ limits passing its data on. Running the [notebook](notebooks/week1_dataset_check.ipynb) builds both from the public sources credited below.

| File | Rows | Covers |
|---|---|---|
| `state_enrolment_2022_2025.csv` | 2,160 | Enrolment by state, year, management and level |
| `state_schools_teachers_2022_2024.csv` | 288 | Schools and teachers by state, year and management |

The notebook stops with an error if the levels don't add up to the published totals, or if the 36 states and union territories don't add up to the published India figures for 2022-23 and 2023-24. For 2024-25 it checks the levels against the export's own total column. Neither file has missing values. See the [data notes](data/README.md) for column meanings and limits.

![Dataset check in Google Colab: 2,160 rows, 5 columns, no missing values](images/dataset_check_colab.png)

## Run it

Open [`week1_dataset_check.ipynb` in Colab](https://colab.research.google.com/github/krit566/empty-classroom-bi/blob/main/notebooks/week1_dataset_check.ipynb) and choose **Runtime > Run all**.

To run it on your own computer:

```bash
git clone https://github.com/krit566/empty-classroom-bi.git
cd empty-classroom-bi
pip install -r requirements.txt
jupyter notebook notebooks/week1_dataset_check.ipynb
```

The notebook downloads its source tables, so it needs an internet connection. It saves the two CSV files in `data/`, or in the session's own files if you use Colab. The Week 2 notebook uses those files, and builds them first if they are missing.

## Plan

- [x] **Week 1:** topic brief, dataset and data checks
- [x] **Week 2:** SQL practice, data cleaning and a first look at how enrolment changed in each state
- [ ] **Later weeks (planned):** answer the three questions, build a Looker Studio dashboard, rank states by urgency and recommend a first action for each priority state

## Data credit

Source: UDISE+, Department of School Education and Literacy, Ministry of Education, Government of India. The tables were read from [gsidhu/udise-csv-data](https://github.com/gsidhu/udise-csv-data) (2022-23 and 2023-24) and [avantifellows/India-education-data](https://github.com/avantifellows/India-education-data) (2024-25). The analysis is my own, and the Government of India has no role in it.

Built for the AI-Enabled Business Intelligence program, with help from Claude.
