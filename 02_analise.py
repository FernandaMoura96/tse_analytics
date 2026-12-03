#%% 
import sqlalchemy
import pandas as pd

with open("src/partidos.sql", "r", encoding="utf-8") as open_file:
    query = open_file.read()

engine = sqlalchemy.create_engine("sqlite:///data/database.db")

df = pd.read_sql_query(query, engine)
df.head()
# %%
