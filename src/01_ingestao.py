#%%
import pandas as pd 
import json
# %%

with open("ingestoes.json", "r") as open_file:
    ingestoes = json.load(open_file)


for i in ingestoes:
    path = i['path']
    df=  pd.read_csv(path, encoding= 'latin-1', sep = ';' )
    df.to_sql(i["table"], engine, if_exists="replace", index= False)



