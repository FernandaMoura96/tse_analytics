WITH tb_candi AS (
    SELECT  SG_UF,
            DS_CARGO,
            SQ_CANDIDATO,
            SG_PARTIDO,
            NM_PARTIDO,
            DT_NASCIMENTO,
            DS_GENERO,
            DS_GRAU_INSTRUCAO,
            DS_ESTADO_CIVIL,
            DS_COR_RACA,
            DS_OCUPACAO
    FROM tb_candidaturas
),

tb_total_bens AS (
    SELECT SQ_CANDIDATO,
           SUM(CAST(REPLACE(VR_BEM_CANDIDATO, ',', '.') AS DECIMAL(15,2))) AS totalBens
    FROM tb_bens
    GROUP BY 1 
),

tb_full_info AS (
    SELECT t1.*,
           COALESCE(t2.totalBens, 0) AS totalBens 
    FROM tb_candi AS t1
    LEFT JOIN tb_total_bens AS t2 
        ON t1.SQ_CANDIDATO = t2.SQ_CANDIDATO
),

tb_group_uf AS ( 
    SELECT
        SG_PARTIDO,
        NM_PARTIDO,
        SG_UF,
        AVG(CASE WHEN DS_GENERO = 'FEMININO' THEN 1.0 ELSE 0.0 END) AS txFemino,
        SUM(CASE WHEN DS_GENERO = 'FEMININO' THEN 1 ELSE 0 END) AS totalFemino,
        AVG(CASE WHEN DS_COR_RACA = 'PRETA' THEN 1.0 ELSE 0.0 END) AS txCorPreta,
        AVG(CASE WHEN DS_COR_RACA <> 'BRANCA' THEN 1.0 ELSE 0.0 END) AS txCorNaoBranca,
        SUM(CASE WHEN DS_COR_RACA = 'PRETA' THEN 1 ELSE 0 END) AS totalCorPreta,
        SUM(CASE WHEN DS_COR_RACA <> 'BRANCA' THEN 1 ELSE 0 END) AS totalCorNaoBranca,
        AVG(CASE WHEN DS_COR_RACA IN ('PRETA', 'PARDA') THEN 1 ELSE 0 END) AS txCorPretaParda,
        SUM(CASE WHEN DS_COR_RACA IN ('PRETA', 'PARDA') THEN 1 ELSE 0 END) AS totalCorPretaParda,
        COUNT(*) AS TotalCandidaturas 
    FROM tb_full_info AS t1  
    GROUP BY 1, 2, 3
),

tb_all AS
(
-- TAXA PERCENTUAL DE MULHERES POR ESTADO E PARTIDO
    SELECT  SG_PARTIDO,
        NM_PARTIDO,
        SUM(CASE WHEN SG_UF = 'AC' THEN txFemino ELSE 0 END) AS txGenFeminino_AC,
        SUM(CASE WHEN SG_UF = 'AL' THEN txFemino ELSE 0 END) AS txGenFeminino_AL,
        SUM(CASE WHEN SG_UF = 'AM' THEN txFemino ELSE 0 END) AS txGenFeminino_AM,
        SUM(CASE WHEN SG_UF = 'AP' THEN txFemino ELSE 0 END) AS txGenFeminino_AP,
        SUM(CASE WHEN SG_UF = 'BA' THEN txFemino ELSE 0 END) AS txGenFeminino_BA,
        SUM(CASE WHEN SG_UF = 'CE' THEN txFemino ELSE 0 END) AS txGenFeminino_CE,
        SUM(CASE WHEN SG_UF = 'ES' THEN txFemino ELSE 0 END) AS txGenFeminino_ES,
        SUM(CASE WHEN SG_UF = 'GO' THEN txFemino ELSE 0 END) AS txGenFeminino_GO,
        SUM(CASE WHEN SG_UF = 'MA' THEN txFemino ELSE 0 END) AS txGenFeminino_MA,
        SUM(CASE WHEN SG_UF = 'MG' THEN txFemino ELSE 0 END) AS txGenFeminino_MG,
        SUM(CASE WHEN SG_UF = 'MS' THEN txFemino ELSE 0 END) AS txGenFeminino_MS,
        SUM(CASE WHEN SG_UF = 'MT' THEN txFemino ELSE 0 END) AS txGenFeminino_MT,
        SUM(CASE WHEN SG_UF = 'PA' THEN txFemino ELSE 0 END) AS txGenFeminino_PA,
        SUM(CASE WHEN SG_UF = 'PB' THEN txFemino ELSE 0 END) AS txGenFeminino_PB,
        SUM(CASE WHEN SG_UF = 'PE' THEN txFemino ELSE 0 END) AS txGenFeminino_PE,
        SUM(CASE WHEN SG_UF = 'PI' THEN txFemino ELSE 0 END) AS txGenFeminino_PI,
        SUM(CASE WHEN SG_UF = 'PR' THEN txFemino ELSE 0 END) AS txGenFeminino_PR,
        SUM(CASE WHEN SG_UF = 'RJ' THEN txFemino ELSE 0 END) AS txGenFeminino_RJ,
        SUM(CASE WHEN SG_UF = 'RO' THEN txFemino ELSE 0 END) AS txGenFeminino_RO,
        SUM(CASE WHEN SG_UF = 'RS' THEN txFemino ELSE 0 END) AS txGenFeminino_RS,
        SUM(CASE WHEN SG_UF = 'SC' THEN txFemino ELSE 0 END) AS txGenFeminino_SC,
        SUM(CASE WHEN SG_UF = 'SE' THEN txFemino ELSE 0 END) AS txGenFeminino_SE,
        SUM(CASE WHEN SG_UF = 'SP' THEN txFemino ELSE 0 END) AS txGenFeminino_SP,
        SUM(CASE WHEN SG_UF = 'TO' THEN txFemino ELSE 0 END) AS txGenFeminino_TO,
        SUM(CASE WHEN SG_UF = 'RN' THEN txFemino ELSE 0 END) AS txGenFeminino_RN,
        SUM(CASE WHEN SG_UF = 'RR' THEN txFemino ELSE 0 END) AS txGenFeminino_RR,
        1.0 * SUM(totalFemino) /SUM(TotalCandidaturas) AS txGenFeminino_BR,

    -- TAXA PERCENTUAL DE PESSOAS não brancas  POR ESTADO E PARTIDO. 
        SUM(CASE WHEN SG_UF = 'AC' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_AC,
        SUM(CASE WHEN SG_UF = 'AL' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_AL,
        SUM(CASE WHEN SG_UF = 'AM' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_AM,
        SUM(CASE WHEN SG_UF = 'AP' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_AP,
        SUM(CASE WHEN SG_UF = 'BA' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_BA,
        SUM(CASE WHEN SG_UF = 'CE' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_CE,
        SUM(CASE WHEN SG_UF = 'ES' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_ES,
        SUM(CASE WHEN SG_UF = 'GO' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_GO,
        SUM(CASE WHEN SG_UF = 'MA' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_MA,
        SUM(CASE WHEN SG_UF = 'MG' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_MG,
        SUM(CASE WHEN SG_UF = 'MS' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_MS,
        SUM(CASE WHEN SG_UF = 'MT' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_MT,
        SUM(CASE WHEN SG_UF = 'PA' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_PA,
        SUM(CASE WHEN SG_UF = 'PB' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_PB,
        SUM(CASE WHEN SG_UF = 'PE' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_PE,
        SUM(CASE WHEN SG_UF = 'PI' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_PI,
        SUM(CASE WHEN SG_UF = 'PR' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_PR,
        SUM(CASE WHEN SG_UF = 'RJ' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_RJ,
        SUM(CASE WHEN SG_UF = 'RO' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_RO,
        SUM(CASE WHEN SG_UF = 'RS' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_RS,
        SUM(CASE WHEN SG_UF = 'SC' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_SC,
        SUM(CASE WHEN SG_UF = 'SE' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_SE,
        SUM(CASE WHEN SG_UF = 'SP' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_SP,
        SUM(CASE WHEN SG_UF = 'TO' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_TO,
        SUM(CASE WHEN SG_UF = 'RN' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_RN,
        SUM(CASE WHEN SG_UF = 'RR' THEN txCorNaoBranca  ELSE 0 END ) AS txCorNaoBranca_RR,
        1.0 * SUM(totalCorNaoBranca) / SUM(TotalCandidaturas) AS txCorNaoBranca_BR,

    -- TAXA PERCENTUAL DE PESSOAS PRETAS POR ESTADO E PARTIDO. 
        SUM(CASE WHEN SG_UF = 'AC' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_AC,
        SUM(CASE WHEN SG_UF = 'AL' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_AL,
        SUM(CASE WHEN SG_UF = 'AM' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_AM,
        SUM(CASE WHEN SG_UF = 'AP' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_AP,
        SUM(CASE WHEN SG_UF = 'BA' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_BA,
        SUM(CASE WHEN SG_UF = 'CE' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_CE,
        SUM(CASE WHEN SG_UF = 'ES' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_ES,
        SUM(CASE WHEN SG_UF = 'GO' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_GO,
        SUM(CASE WHEN SG_UF = 'MA' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_MA,
        SUM(CASE WHEN SG_UF = 'MG' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_MG,
        SUM(CASE WHEN SG_UF = 'MS' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_MS,
        SUM(CASE WHEN SG_UF = 'MT' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_MT,
        SUM(CASE WHEN SG_UF = 'PA' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_PA,
        SUM(CASE WHEN SG_UF = 'PB' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_PB,
        SUM(CASE WHEN SG_UF = 'PE' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_PE,
        SUM(CASE WHEN SG_UF = 'PI' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_PI,
        SUM(CASE WHEN SG_UF = 'PR' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_PR,
        SUM(CASE WHEN SG_UF = 'RJ' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_RJ,
        SUM(CASE WHEN SG_UF = 'RO' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_RO,
        SUM(CASE WHEN SG_UF = 'RS' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_RS,
        SUM(CASE WHEN SG_UF = 'SC' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_SC,
        SUM(CASE WHEN SG_UF = 'SE' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_SE,
        SUM(CASE WHEN SG_UF = 'SP' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_SP,
        SUM(CASE WHEN SG_UF = 'TO' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_TO,
        SUM(CASE WHEN SG_UF = 'RN' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_RN,
        SUM(CASE WHEN SG_UF = 'RR' THEN txCorPreta  ELSE 0 END ) AS txCorPreta_RR,
        1.0 * SUM(totalCorPreta) / SUM(TotalCandidaturas) AS txCorPreta_BR,

 -- TAXA PERCENTUAL DE PESSOAS PRETAS/PARDAS POR ESTADO E PARTIDO. 
        SUM(CASE WHEN SG_UF = 'AC' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_AC,
        SUM(CASE WHEN SG_UF = 'AL' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_AL,
        SUM(CASE WHEN SG_UF = 'AM' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_AM,
        SUM(CASE WHEN SG_UF = 'AP' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_AP,
        SUM(CASE WHEN SG_UF = 'BA' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_BA,
        SUM(CASE WHEN SG_UF = 'CE' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_CE,
        SUM(CASE WHEN SG_UF = 'ES' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_ES,
        SUM(CASE WHEN SG_UF = 'GO' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_GO,
        SUM(CASE WHEN SG_UF = 'MA' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_MA,
        SUM(CASE WHEN SG_UF = 'MG' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_MG,
        SUM(CASE WHEN SG_UF = 'MS' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_MS,
        SUM(CASE WHEN SG_UF = 'MT' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_MT,
        SUM(CASE WHEN SG_UF = 'PA' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_PA,
        SUM(CASE WHEN SG_UF = 'PB' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_PB,
        SUM(CASE WHEN SG_UF = 'PE' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_PE,
        SUM(CASE WHEN SG_UF = 'PI' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_PI,
        SUM(CASE WHEN SG_UF = 'PR' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_PR,
        SUM(CASE WHEN SG_UF = 'RJ' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_RJ,
        SUM(CASE WHEN SG_UF = 'RO' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_RO,
        SUM(CASE WHEN SG_UF = 'RS' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_RS,
        SUM(CASE WHEN SG_UF = 'SC' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_SC,
        SUM(CASE WHEN SG_UF = 'SE' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_SE,
        SUM(CASE WHEN SG_UF = 'SP' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_SP,
        SUM(CASE WHEN SG_UF = 'TO' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_TO,
        SUM(CASE WHEN SG_UF = 'RN' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_RN,
        SUM(CASE WHEN SG_UF = 'RR' THEN txCorPretaParda ELSE 0 END) AS txCorPretaParda_RR,
        1.0 * SUM(totalCorPretaParda) /SUM(TotalCandidaturas) AS txCorPretaParda_BR,

    SUM(totalFemino) AS TotalFeminino,
        SUM(totalCorPreta) AS TotalCorPreta,
        SUM(totalCorNaoBranca) AS TotalCorNaoBranca,
        SUM(totalCorPretaParda) AS TotalCorPretaParda,
        SUM(TotalCandidaturas) AS TotalCandidaturas

    FROM tb_group_uf
    GROUP BY 1,2 

)

SELECT * FROM tb_all