#%% 
import sqlalchemy
import pandas as pd
import seaborn as sn 
import matplotlib.pyplot as plt 
from adjustText import adjust_text
from sklearn import cluster
#%%


with open("partidos.sql", "r", encoding="utf-8") as open_file:
    query = open_file.read()

engine = sqlalchemy.create_engine("sqlite:///../data/database.db")

df = pd.read_sql_query(query, engine)
df.head()
# %%
txGenFeminino = df["TotalFeminino"].sum() / df["TotalCandidaturas"].sum()
txCorRacaPreta = df["TotalCorPreta"].sum() / df["TotalCandidaturas"].sum()
txCorRacaNaoBranca = df["TotalCorNaoBranca"].sum() / df["TotalCandidaturas"].sum()
txCorRacaPretaParda = df["TotalCorPretaParda"].sum() / df["TotalCandidaturas"].sum()


# %%
# Filtrando ruídos e garantindo que não haja siglas duplicadas antes de plotar
df_plot = df[df["TotalCandidaturas"] > 10].copy()

# Recalculando a média geral com base nos partidos válidos
txCorRacaPreta = df_plot["TotalCorPreta"].sum() / df_plot["TotalCandidaturas"].sum()


plt.figure(dpi=360, figsize=(6, 5.5))

sn.scatterplot(
    data=df_plot,
    x="txGenFeminino_BR",
    y="txCorPreta_BR",
    size= 'TotalCandidaturas',
    sizes=(10,300),
    legend= False
)

texts = []
for i in df_plot["SG_PARTIDO"]:
    data = df_plot[df_plot["SG_PARTIDO"] == i]
    x = data["txGenFeminino_BR"].values[0]
    y = data["txCorPreta_BR"].values[0]
    texts.append(plt.text(x, y, i, fontsize=9))

adjust_text(
    texts,
    force_points=0.0002,
    force_text=0.4,
    expand_points=(0.5, 0.75),
    expand_text=(0.5, 0.75),
    arrowprops=dict(arrowstyle="-", color="black", lw=0.2),
    pull_threshold=1000,
)

plt.grid(True)
plt.title("Partidos: Cor vs Genero - Eleições 2024")
plt.xlabel("Taxa de Mulheres")
plt.ylabel("Taxa de Pessoas Pretas")

plt.hlines(
    y=txCorRacaPreta,
    xmin=0.3,
    xmax=0.55,
    linestyles="--",
    colors="dimgray",
    label=f"Taxa Pretos: {txCorRacaPreta:.0%}"
)

plt.vlines(
    x=txGenFeminino,
    ymin=0.05,
    ymax=0.35,
    linestyles="--",
    colors="lightcoral",
    label=f"Taxa Mulheres: {txGenFeminino:.0%}"
)

# Legenda
plt.legend(loc="lower right")

# Marca d'água
plt.text(
    0.5, 0.9, "FernandaMoura",
    transform=plt.gca().transAxes,
    fontsize=32,
    color="gray",
    alpha=0.15,
    ha="center",
    va="center",
    rotation=0,
    zorder=0
)


plt.tight_layout()
plt.show()

plt.savefig("../partidos_cor_genero.png")
# %%
# %%
model = cluster.KMeans(n_clusters=6)


X = df_plot[["txGenFeminino_BR", "txCorPreta_BR"]]

model.fit(X)


df_plot["clusterBR"] = model.labels_
df_plot.groupby(["clusterBR"])["txGenFeminino_BR"].count()
# %%

plt.figure(dpi=360, figsize=(6, 5.5))

sn.scatterplot(
    data=df_plot,
    x="txGenFeminino_BR",
    y="txCorPreta_BR",
    #size= 'TotalCandidaturas',
    #sizes=(10,300),
    hue='clusterBR',
    palette= 'viridis'
)

texts = []
for i in df_plot["SG_PARTIDO"]:
    data = df_plot[df_plot["SG_PARTIDO"] == i]
    x = data["txGenFeminino_BR"].values[0]
    y = data["txCorPreta_BR"].values[0]
    texts.append(plt.text(x, y, i, fontsize=9))

adjust_text(
    texts,
    force_points=0.0002,
    force_text=0.4,
    expand_points=(0.5, 0.75),
    expand_text=(0.5, 0.75),
    arrowprops=dict(arrowstyle="-", color="black", lw=0.2),
    pull_threshold=1000,
)

plt.grid(True)
plt.title("Partidos: Cor vs Genero - Eleições 2024")
plt.xlabel("Taxa de Mulheres")
plt.ylabel("Taxa de Pessoas Pretas")

plt.hlines(
    y=txCorRacaPreta,
    xmin=0.3,
    xmax=0.55,
    linestyles="--",
    colors="dimgray",
    label=f"Pessoas  Pretas em Geral: {txCorRacaPreta:.0%}"
)

plt.vlines(
    x=txGenFeminino,
    ymin=0.05,
    ymax=0.35,
    linestyles="--",
    colors="lightcoral",
    label=f"Mulheres em Geral : {txGenFeminino:.0%}"
)

# Legenda


handles, labels = plt.gca().get_legend_handles_labels()
handles = handles[6:]
labels =  labels[6:]
plt.legend(handles=handles, labels=labels, loc="lower right")

# Marca d'água
plt.text(
    0.5, 0.9, "FernandaMoura",
    transform=plt.gca().transAxes,
    fontsize=32,
    color="black",
    alpha=0.25,
    ha="center",
    va="center",
    rotation=0,
    zorder=0
)


plt.tight_layout()
plt.show()
plt.savefig("../partidos_cor_genero_clusterBR.png")

# %%
plt.figure(dpi=360, figsize=(6, 5.5))

sn.scatterplot(
    data=df_plot,
    x="txGenFeminino_BR",
    y="txCorPreta_BR",
    size= 'TotalCandidaturas',
    sizes=(10,300),
    hue='clusterBR',
    palette= 'viridis',
    alpha = 0.6
)

texts = []
for i in df_plot["SG_PARTIDO"]:
    data = df_plot[df_plot["SG_PARTIDO"] == i]
    x = data["txGenFeminino_BR"].values[0]
    y = data["txCorPreta_BR"].values[0]
    texts.append(plt.text(x, y, i, fontsize=9))

adjust_text(
    texts,
    force_points=0.0002,
    force_text=0.4,
    expand_points=(0.5, 0.75),
    expand_text=(0.5, 0.75),
    arrowprops=dict(arrowstyle="-", color="black", lw=0.2),
    pull_threshold=1000,
)

plt.grid(True)
plt.suptitle("Partidos: Cor vs Genero - Eleições 2024")
plt.title("Quanto maior a bolha,maior o partido",fontdict= {"size":11})
plt.xlabel("Taxa de Mulheres")
plt.ylabel("Taxa de Pessoas Pretas")

plt.hlines(
    y=txCorRacaPreta,
    xmin=0.3,
    xmax=0.55,
    linestyles="--",
    colors="dimgray",
    label=f"Pessoas  Pretas em Geral: {txCorRacaPreta:.0%}"
)

plt.vlines(
    x=txGenFeminino,
    ymin=0.05,
    ymax=0.35,
    linestyles="--",
    colors="lightcoral",
    label=f"Mulheres em Geral : {txGenFeminino:.0%}"
)

# Legenda


handles, labels = plt.gca().get_legend_handles_labels()
handles = handles[13:]
labels =  labels[13:]
plt.legend(handles=handles, labels=labels, loc="lower right")

# Marca d'água
plt.text(
    0.5, 0.9, "FernandaMoura",
    transform=plt.gca().transAxes,
    fontsize=32,
    color="black",
    alpha=0.25,
    ha="center",
    va="center",
    rotation=0,
    zorder=0
)


plt.tight_layout()
plt.show()
plt.savefig("../partidos_cor_genero_clusterBR_SIZES.png")
# %%
