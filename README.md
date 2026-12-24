# Data analytics portfolio

Mohit Wani · University of Illinois Urbana Champaign · Global Career Accelerator

Eight SQL case studies and one Python notebook explore questions about customer behavior, sustainability and operations.

## Featured work

**[Intel device reuse](sql/intel.sql)**  
How does the environmental impact of repurposing devices vary by region, device type and age? The queries build a common dataset, then compare groups at different levels of detail.

**[Grammys website analytics](python/grammys.ipynb)**  
How did engagement change after the Recording Academy split its website? The analysis compares daily traffic, pages per session, bounce rates and audience segments. The original notebook reported a 41.58% bounce rate for the combined site, compared with 40.16% for Grammy.com and 33.67% for the Recording Academy in the periods studied. Differences in audience and timing limit causal conclusions.

## More SQL projects

| Project | Question |
| --- | --- |
| [GameJet](sql/gamejet.sql) | How much revenue comes from each player segment and when do players make their first purchase? |
| [FastKitchen](sql/fastkitchen.sql) | How do order values vary by order type and where are customers concentrated? |
| [Startup investments](sql/startups.sql) | Which companies raised the most funding across categories and business statuses? |
| [Construction demand](sql/construction.sql) | How do weekly job volumes line up with weather events by state? |
| [London transit](sql/london.sql) | How do journey patterns vary by time, travel purpose and entry zone? |
| [NBA performance](sql/nba.sql) | How do scoring and shooting patterns differ at home and away? |
| [YouTube trending](sql/youtube.sql) | How do engagement counts change across video rankings? |

## Working with the code

Open the repository folder in VS Code. The SQL files contain 75 numbered queries from course worksheets. Run individual statements in a compatible SQL client with the original course tables. The database and raw datasets are not included.

For Python, install the Python and Jupyter extensions, select a Python 3 kernel and run `%pip install pandas plotly nbformat` in a temporary notebook cell. Place these files in `python/datasets/` before running the notebook in order.

* grammy_live_web_analytics.csv
* ra_live_web_analytics.csv
* grammys_age_demographics.csv
* tra_age_demographics.csv
* desktop_users.csv
* mobile_users.csv

The notebook preserves the original code cells, including course starter code, with shorter section headings. Saved outputs and assignment instructions are omitted. The code has not been rerun against the course data.
