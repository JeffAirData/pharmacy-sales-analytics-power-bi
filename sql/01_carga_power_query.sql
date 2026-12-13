-- Farma Xperiun · Consultas de carga (camada 1)
-- Executadas no Power Query do dashboard via Odbc.Query (driver SQLite3 ODBC).
-- Extraídas do .pbix final em 10/12/2026.

-- d_calendario
SELECT
    data,
    ano,
    mes,
    nome_mes,
    substr(nome_mes, 1, 3)                      AS nome_mes_abrev,
    ano * 100 + mes                             AS ano_mes_ordem,
    ano || '-' || printf('%02d', mes)           AS ano_mes,
    date(data, 'start of month')                AS data_mes,
    trimestre,
    ano || '-T' || trimestre                    AS ano_trimestre,
    semestre,
    ano || '-S' || semestre                     AS ano_semestre,
    dia_semana,
    nome_dia_semana,
    is_fim_semana,
    is_feriado,
    CASE WHEN is_fim_semana = 0 AND is_feriado = 0 THEN 1 ELSE 0 END AS is_dia_util,
    CASE WHEN is_fim_semana = 1 THEN 'Fim de semana'
         WHEN is_feriado = 1    THEN 'Feriado'
         ELSE 'Dia útil' END                    AS tipo_dia
FROM d_calendario
ORDER BY data
;

-- d_fornecedor
SELECT
    fornecedor_id,
    nome AS nome_fornecedor,
    cidade,
    estado,
    regiao,
    prazo_entrega_dias
FROM d_fornecedor
;

-- d_meta_mensal
SELECT
    meta_id,
    date(printf('%04d-%02d-01', ano, mes))      AS data_mes,
    ano,
    mes,
    meta_receita,
    meta_quantidade,
    CASE WHEN meta_receita > 0 THEN 1 ELSE 0 END AS meta_definida
FROM d_meta_mensal
;

-- d_produto
SELECT
    produto_id,
    nome_produto,
    codigo_atc,
    categoria,
    grupo_terapeutico,
    preco_unitario,
    custo_unitario,
    round(preco_unitario - custo_unitario, 2)   AS lucro_unitario,
    margem_percentual,
    exige_receita,
    CASE WHEN exige_receita = 1 THEN 'Com receita' ELSE 'Venda livre' END AS tipo_venda
FROM d_produto
;

-- d_turno
SELECT
    turno_id,
    nome_turno,
    hora_inicio,
    hora_fim,
    printf('%02dh-%02dh', hora_inicio, hora_fim) AS faixa_horaria
FROM d_turno
;

-- f_vendas
SELECT
    venda_id,
    data,
    hora,
    turno_id,
    produto_id,
    fornecedor_id,
    forma_pagamento,
    quantidade,
    preco_unitario,
    receita_bruta,
    desconto,
    receita_liquida,
    custo_total,
    lucro,
    CASE WHEN desconto > 0 THEN 1 ELSE 0 END    AS teve_desconto
FROM f_vendas
;
