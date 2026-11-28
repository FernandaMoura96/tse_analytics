WITH tb_candi AS 

(   SELECT  SG_UF,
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
        sum(cast(replace(VR_BEM_CANDIDATO,',','.') as DECIMAL(15,2))) AS totalBens
FROM tb_bens

GROUP BY 1 
),

tb_full_info AS (
    
    
SELECT t1.*,
    COALESCE(t2.totalBens , 0 ) AS totalBens 

FROM tb_candi AS t1
LEFT JOIN tb_total_bens As t2 
ON t1.SQ_CANDIDATO = t2.SQ_CANDIDATO

)

SELECT
    SG_PARTIDO,
    NM_PARTIDO,
    AVG(CASE WHEN DS_GENERO = 'FEMININO' THEN 1 ELSE 0 END) AS txFemino
from tb_full_info as t1 

GROUP BY 1,2

ORDER BY txFemino ASC