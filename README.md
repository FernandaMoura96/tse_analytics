# TSE Analytics

Análise dos dados abertos do Tribunal Superior Eleitoral (TSE) sobre as eleições municipais de 2024, com foco na **representatividade de grupos sociais entre as candidaturas**.

O projeto é descritivo: mostra os números como estão nos dados, sem juízo político ou posicionamento sobre partidos.

## Objetivo

Medir e acompanhar a composição das candidaturas por **partido** e **estado (UF)**, para permitir comparações ao longo do tempo quando novas eleições forem incorporadas.



## Fonte dos dados

- [Portal de Dados Abertos do TSE](https://dadosabertos.tse.jus.br/) [ajustar: link direto dos conjuntos usados]
- Tabelas utilizadas: `consulta_cand` (candidaturas) e `bem_candidato` (bens declarados) [ajustar: nomes originais dos arquivos]
- Ano: 2024 (eleições municipais)

## Metodologia

1. **Candidaturas:** seleção das colunas de UF, partido, gênero e cor/raça.
2. **Bens:** soma dos bens declarados por candidato (conversão do valor de texto, com vírgula decimal, para número).
3. **Agregação por partido e UF:** taxa e total de cada grupo.
4. **Pivô:** uma coluna por UF, mais uma coluna com o total Brasil.



## Estrutura do repositório

```
tse-analytics/
├── data/          # dados brutos e tratados (não versionar arquivos grandes)
├── sql/           # queries de agregação (CTEs)
├── app/           # [planejado] app em Streamlit
├── notebooks/     # exploração
└── README.md
```
[ajustar: conforme a estrutura real]

## Como reproduzir

1. Baixar os arquivos do TSE e carregar nas tabelas `tb_candidaturas` e `tb_bens`.
2. Executar a query em `sql/` [ajustar: nome do arquivo].
3. [planejado] Rodar o app: `streamlit run app/main.py`

## Ferramentas

SQL, Python (pandas), [planejado] Streamlit. [ajustar]



## Autora

Fernanda Moura · [LinkedIn](https://linkedin.com/in/fernanda-moura96) · [GitHub](https://github.com/FernandaMoura96)