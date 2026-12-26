# Data

The data files are not stored in this repo, because UDISE+ limits passing its data on. Run [`notebooks/week1_dataset_check.ipynb`](../notebooks/week1_dataset_check.ipynb) to build both of them in this folder.

They are state-level tables that cover all 36 states and union territories and contain no school-level or personal records.

## state_enrolment_2022_2025.csv

2,160 rows: 36 states × 3 years × 4 management types × 5 levels.

| Column | Meaning |
|---|---|
| `year` | 2022-23, 2023-24 or 2024-25 |
| `state` | State or union territory |
| `management` | Government, Government aided, Private unaided or Others |
| `level` | Pre-primary, Primary, Upper primary, Secondary or Higher secondary |
| `enrolment` | Number of students |

## state_schools_teachers_2022_2024.csv

288 rows: 36 states × 2 years × 4 management types. It stops at 2023-24.

| Column | Meaning |
|---|---|
| `year` | 2022-23 or 2023-24 |
| `state`, `management` | As above |
| `schools` | Number of schools |
| `teachers` | Number of teachers |

## Things to know before using the data

- The 2022-23 and 2023-24 figures come from published UDISE+ report tables. The 2024-25 figures come from a dashboard export with more detailed management types, which this project grouped into the same four. The grouping is in the notebook (`MGMT_MAP` and `OTHERS`).
- If the 2024-25 export has no row for a state and management type, enrolment is recorded as 0.
- UDISE+ changed how it collects data in 2022-23, so these years should not be compared with earlier ones.

## Source and credit

Source: UDISE+, Department of School Education and Literacy (DoSEL), Ministry of Education, Government of India. The rights to the underlying data belong to them.

- 2022-23 and 2023-24 report tables, converted to CSV by [gsidhu/udise-csv-data](https://github.com/gsidhu/udise-csv-data)
- 2024-25 dashboard export, from [avantifellows/India-education-data](https://github.com/avantifellows/India-education-data)

The cleaning, grouping and any conclusions are this project's own. DoSEL and the Government of India have no role in them.
