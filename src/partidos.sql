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
        AVG(CASE WHEN DS_GENERO = 'FEMININO' THEN 1.0 ELSE 0.0 END) AS txFeminino,
        SUM(CASE WHEN DS_GENERO = 'FEMININO' THEN 1 ELSE 0 END) AS totalFeminino,
        AVG(CASE WHEN DS_COR_RACA = 'PRETA' THEN 1.0 ELSE 0.0 END) AS txCorPreta,
        SUM(CASE WHEN DS_COR_RACA = 'PRETA' THEN 1 ELSE 0 END) AS totalCorPreta,
        AVG(CASE WHEN DS_COR_RACA <> 'BRANCA' THEN 1.0 ELSE 0.0 END) AS txCorNaoBranca,
        SUM(CASE WHEN DS_COR_RACA <> 'BRANCA' THEN 1 ELSE 0 END) AS totalCorNaoBranca,
        AVG(CASE WHEN DS_COR_RACA IN ('PRETA', 'PARDA') THEN 1.0 ELSE 0.0 END) AS txCorPretaParda,
        SUM(CASE WHEN DS_COR_RACA IN ('PRETA', 'PARDA') THEN 1 ELSE 0 END) AS totalCorPretaParda,
        COUNT(*) AS TotalCandidaturas 
    FROM tb_full_info AS t1  
    GROUP BY 1, 2, 3
),

tb_group_br AS (
    SELECT  
        SG_PARTIDO,
        NM_PARTIDO,
        'BR' AS SG_UF,
        1.0 * SUM(totalFeminino) / SUM(TotalCandidaturas) AS txFeminino,
        SUM(totalFeminino) AS totalFeminino,
        1.0 * SUM(totalCorPreta) / SUM(TotalCandidaturas) AS txCorPreta,
        SUM(totalCorPreta) AS totalCorPreta,
        1.0 * SUM(totalCorNaoBranca) / SUM(TotalCandidaturas) AS txCorNaoBranca,
        SUM(totalCorNaoBranca) AS totalCorNaoBranca,
        1.0 * SUM(totalCorPretaParda) / SUM(TotalCandidaturas) AS txCorPretaParda,
        SUM(totalCorPretaParda) AS totalCorPretaParda,
        SUM(TotalCandidaturas) AS TotalCandidaturas
    FROM tb_group_uf
    GROUP BY 1, 2, 3
)

SELECT * FROM tb_group_br

UNION ALL

SELECT * FROM tb_group_uf