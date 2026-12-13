/* =====================================================================
   FARMA XPERIUN — Data Challenge Fase 2 (Turma 3)
   01 · Exploração em SQL (SQLite: farma_xperiun.db)
   Responsável: Jefferson
   ---------------------------------------------------------------------
   Cada consulta traz: a pergunta de negócio, a consulta e o que ela
   revelou (resultado obtido em 21/11/2026 sobre a base completa).
   Rodar no DBeaver ou no sqlite3 apontando para farma_xperiun.db.
   ===================================================================== */


/* =====================================================================
   BLOCO A — CONHECENDO A BASE E CHECANDO A QUALIDADE
   ===================================================================== */

-- A1. Visão geral: volume, período e totais financeiros
-- Achado: 85.407 vendas de 02/01/2014 a 08/10/2019, receita líquida
-- R$ 2.313.807,90, lucro R$ 671.861,32, ticket médio R$ 27,09.
-- Bate com a documentação oficial.
SELECT
    COUNT(*)                         AS qtd_vendas,
    MIN(data)                        AS primeira_venda,
    MAX(data)                        AS ultima_venda,
    ROUND(SUM(receita_bruta), 2)     AS receita_bruta,
    ROUND(SUM(desconto), 2)          AS descontos,
    ROUND(SUM(receita_liquida), 2)   AS receita_liquida,
    ROUND(SUM(custo_total), 2)       AS custo_total,
    ROUND(SUM(lucro), 2)             AS lucro,
    ROUND(100.0 * SUM(lucro) / SUM(receita_liquida), 1) AS margem_pct,
    ROUND(AVG(receita_liquida), 2)   AS ticket_medio
FROM f_vendas;


-- A2. Integridade e consistência dos cálculos
-- Achado: nenhuma venda órfã (produto ou data sem dimensão), nenhum
-- lucro negativo, receita_liquida e lucro sempre consistentes.
-- 2.398 linhas têm receita_bruta diferente de quantidade × preço em
-- até R$ 0,38 (arredondamento de quantidade fracionada), a soma das
-- diferenças é -R$ 26,61 → irrelevante para a análise.
SELECT
    SUM(ABS(receita_bruta - quantidade * preco_unitario) > 0.02)      AS dif_receita_bruta,
    SUM(ABS(receita_liquida - (receita_bruta - desconto)) > 0.02)     AS dif_receita_liquida,
    SUM(ABS(lucro - (receita_liquida - custo_total)) > 0.02)          AS dif_lucro,
    SUM(lucro < 0)                                                    AS vendas_com_prejuizo,
    SUM(produto_id NOT IN (SELECT produto_id FROM d_produto))         AS orfas_produto,
    SUM(data NOT IN (SELECT data FROM d_calendario))                  AS orfas_data
FROM f_vendas;


-- A3. A base termina no meio de outubro/2019 — e as metas também
-- Achado: as vendas param em 08/10/2019 e as metas de out, nov e dez
-- de 2019 estão ZERADAS. O "mistério" do Datacast (empresa fechou?)
-- é, muito provavelmente, apenas o fim do período coletado.
-- → No Power BI: tratar out/2019 como mês incompleto e excluir
--   out–dez/2019 de qualquer cálculo de atingimento de meta.
SELECT ano, mes, meta_receita, meta_quantidade
FROM d_meta_mensal
WHERE ano = 2019 AND mes >= 8;

SELECT substr(data, 1, 7) AS ano_mes, COUNT(*) AS vendas,
       ROUND(SUM(receita_liquida), 0) AS receita_liquida
FROM f_vendas
WHERE data >= '2019-08-01'
GROUP BY 1;


-- A4. Dias sem nenhuma venda dentro do período
-- Achado: 26 dias. Alguns são feriados (1º/jan, 1º/mai), mas há um
-- padrão curioso: 07/jan e 19/dez ficam sem vendas quase todo ano
-- (possível dia de balanço/inventário — hipótese a validar).
SELECT c.data, c.nome_dia_semana, c.is_feriado
FROM d_calendario c
WHERE c.data BETWEEN '2014-01-02' AND '2019-10-08'
  AND c.data NOT IN (SELECT DISTINCT data FROM f_vendas)
ORDER BY c.data;


-- A5. Granularidade: o que é uma linha da fato?
-- Achado: cada linha é UM produto vendido (não há id de cupom/cesta).
-- Portanto "ticket médio" aqui = receita por item vendido, não por
-- cliente. Vale deixar isso explícito na documentação.
-- Cada produto vem sempre do mesmo fornecedor (1 fornecedor/produto).
SELECT produto_id, COUNT(DISTINCT fornecedor_id) AS qtd_fornecedores
FROM f_vendas
GROUP BY produto_id
HAVING COUNT(DISTINCT fornecedor_id) > 1;   -- retorna vazio


-- A6. A meta de quantidade se refere a unidades (SUM(quantidade)),
-- não a número de vendas. Ex.: jan/2016 → meta 2.565, unidades 2.447,
-- vendas (linhas) 1.277.
WITH r AS (
    SELECT CAST(substr(data,1,4) AS INT) AS ano, CAST(substr(data,6,2) AS INT) AS mes,
           SUM(quantidade) AS unidades, COUNT(*) AS vendas
    FROM f_vendas GROUP BY 1, 2
)
SELECT m.ano, m.mes, m.meta_quantidade, ROUND(r.unidades, 0) AS unidades, r.vendas
FROM d_meta_mensal m JOIN r USING (ano, mes)
WHERE m.ano = 2016 AND m.mes <= 4;


/* =====================================================================
   BLOCO B — PERGUNTAS-GUIA DO DESAFIO
   ===================================================================== */

-- B1. Qual o volume de vendas por ano? Está crescendo ou caindo?
-- Achado: não há crescimento sustentado. Receita sobe de R$ 354 mil
-- (2014) para R$ 442 mil (2016), cai 18% em 2017 (R$ 363 mil), volta
-- a R$ 438 mil em 2018. 2019 tem só até 08/out. A margem recua
-- devagar: 30,0% (2015) → 28,4–28,5% (2018–2019).
SELECT
    substr(data, 1, 4)                  AS ano,
    COUNT(DISTINCT data)                AS dias_com_venda,
    COUNT(*)                            AS qtd_vendas,
    ROUND(SUM(receita_liquida), 0)      AS receita_liquida,
    ROUND(SUM(lucro), 0)                AS lucro,
    ROUND(100.0 * SUM(lucro) / SUM(receita_liquida), 1) AS margem_pct,
    ROUND(AVG(receita_liquida), 2)      AS ticket_medio
FROM f_vendas
GROUP BY 1
ORDER BY 1;


-- B2. Quais grupos terapêuticos geram mais receita? E mais lucro?
-- Achado: receita e lucro NÃO andam juntos.
--   Sistema Respiratório: 31% da receita, 25,5% do lucro, margem 23,9%
--   Analgésicos:          30% da receita, 40,1% do lucro, margem 38,9%
--   Sistema Nervoso:      21% da receita, 16,8% do lucro, margem 23,2%
--   Anti-inflamatórios:   18% da receita, 17,6% do lucro, margem 28,4%
SELECT
    p.grupo_terapeutico,
    COUNT(*)                                       AS qtd_vendas,
    ROUND(SUM(v.receita_liquida), 0)               AS receita_liquida,
    ROUND(100.0 * SUM(v.receita_liquida) / (SELECT SUM(receita_liquida) FROM f_vendas), 1) AS pct_receita,
    ROUND(SUM(v.lucro), 0)                         AS lucro,
    ROUND(100.0 * SUM(v.lucro) / (SELECT SUM(lucro) FROM f_vendas), 1) AS pct_lucro,
    ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1)            AS margem_pct
FROM f_vendas v
JOIN d_produto p USING (produto_id)
GROUP BY 1
ORDER BY receita_liquida DESC;


-- B3. Quais produtos dão margem e quais só giram?
-- Achado: o campeão de receita é o Formoterol 12mcg (R$ 239 mil) com
-- margem de só 19,3%, o maior gerador de LUCRO é a Novalgina 1g
-- (R$ 52 mil, margem 34,3%). Os analgésicos simples (Paracetamol,
-- Dipirona) giram muito e têm as maiores margens (37–44%).
SELECT
    p.nome_produto,
    p.grupo_terapeutico,
    p.exige_receita,
    COUNT(*)                                   AS qtd_vendas,
    ROUND(SUM(v.quantidade), 0)                AS unidades,
    ROUND(SUM(v.receita_liquida), 0)           AS receita_liquida,
    ROUND(SUM(v.lucro), 0)                     AS lucro,
    ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1) AS margem_realizada_pct,
    p.margem_percentual                        AS margem_tabela_pct
FROM f_vendas v
JOIN d_produto p USING (produto_id)
GROUP BY p.produto_id
ORDER BY receita_liquida DESC;


-- B4. Categorias com margem abaixo da média (29,0%)
-- Achado: Antiasmáticos (22,4%), Ansiolíticos (23,7%),
-- Sedativos/Hipnóticos (18,8%) e Derivados do Ác. Acético (27,2%).
-- Antiasmáticos + Ansiolíticos somam R$ 1,02 mi (44% da receita).
SELECT
    p.categoria,
    p.grupo_terapeutico,
    ROUND(SUM(v.receita_liquida), 0)                          AS receita_liquida,
    ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1)   AS margem_pct
FROM f_vendas v
JOIN d_produto p USING (produto_id)
GROUP BY 1, 2
HAVING margem_pct < (SELECT 100.0 * SUM(lucro) / SUM(receita_liquida) FROM f_vendas)
ORDER BY receita_liquida DESC;


-- B5. Peso dos medicamentos com receita obrigatória
-- Achado: 22% das vendas, mas 46,4% da receita e 36,3% do lucro.
-- Margem 22,7% (vs 34,5% dos isentos) e ticket R$ 56,11 (vs R$ 18,72).
SELECT
    CASE p.exige_receita WHEN 1 THEN 'Com receita' ELSE 'Isento (MIP)' END AS tipo,
    COUNT(*)                                                                AS qtd_vendas,
    ROUND(100.0 * SUM(v.receita_liquida) / (SELECT SUM(receita_liquida) FROM f_vendas), 1) AS pct_receita,
    ROUND(100.0 * SUM(v.lucro) / (SELECT SUM(lucro) FROM f_vendas), 1)      AS pct_lucro,
    ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1)                 AS margem_pct,
    ROUND(AVG(v.receita_liquida), 2)                                        AS ticket_medio
FROM f_vendas v
JOIN d_produto p USING (produto_id)
GROUP BY 1;


-- B6. Existe sazonalidade? (índice = média do mês / média mensal do grupo × 100)
-- Usa só meses completos (até set/2019) e MÉDIA por mês, para não
-- penalizar out–dez, que têm um ano a menos.
-- Achado:
--   Analgésicos: picos em out (140), jan (136) e dez (126), vale jun–ago (68–72)
--   Respiratório: picos em dez (127), out (122), mar–abr (115), vale jul–ago (64–70)
--     → contraria a hipótese de que antiasmáticos sobem no inverno
--   Sistema Nervoso: pico em jan (127)
--   Anti-inflamatórios: praticamente sem sazonalidade (93–105)
--   Farmácia toda: jan, out e dez ≈ 120, julho = 80
WITH mensal AS (
    SELECT p.grupo_terapeutico AS grupo,
           substr(v.data, 1, 4) AS ano,
           CAST(substr(v.data, 6, 2) AS INT) AS mes,
           SUM(v.receita_liquida) AS receita
    FROM f_vendas v JOIN d_produto p USING (produto_id)
    WHERE v.data < '2019-10-01'
    GROUP BY 1, 2, 3
),
media_mes AS (
    SELECT grupo, mes, AVG(receita) AS receita_media
    FROM mensal GROUP BY 1, 2
)
SELECT grupo, mes,
       ROUND(receita_media, 0) AS receita_media_mes,
       ROUND(100.0 * receita_media /
             (SELECT AVG(receita_media) FROM media_mes x WHERE x.grupo = media_mes.grupo), 0) AS indice_sazonal
FROM media_mes
ORDER BY grupo, mes;


-- B7. A farmácia vende mais de manhã, de tarde ou de noite?
-- Achado: manhã tem mais vendas (36%), mas o turno da noite tem o
-- MAIOR ticket (R$ 28,77 vs R$ 26,65 manhã e R$ 26,14 tarde) e, por
-- hora de funcionamento, vende tanto quanto a manhã (noite tem 4h,
-- manhã 5h). A tarde é o turno mais fraco. % de vendas com desconto
-- e margem são iguais nos três turnos (~10% e ~29%).
SELECT
    t.nome_turno,
    t.hora_fim - t.hora_inicio                                   AS horas_turno,
    COUNT(*)                                                     AS qtd_vendas,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM f_vendas), 1) AS pct_vendas,
    ROUND(COUNT(*) * 1.0 / (t.hora_fim - t.hora_inicio) / (SELECT COUNT(DISTINCT data) FROM f_vendas), 2) AS vendas_por_hora_dia,
    ROUND(SUM(v.receita_liquida), 0)                             AS receita_liquida,
    ROUND(AVG(v.receita_liquida), 2)                             AS ticket_medio,
    ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1)      AS margem_pct,
    ROUND(100.0 * SUM(v.desconto > 0) / COUNT(*), 1)             AS pct_vendas_com_desconto
FROM f_vendas v
JOIN d_turno t USING (turno_id)
GROUP BY t.turno_id
ORDER BY t.turno_id;


-- B8. Perfil por hora
-- Achado: picos às 11h e às 19h, das 18h às 20h o ticket fica perto
-- de R$ 29 (o maior do dia). 15h–16h é o vale.
SELECT hora, COUNT(*) AS qtd_vendas, ROUND(AVG(receita_liquida), 2) AS ticket_medio
FROM f_vendas
GROUP BY hora
ORDER BY hora;


-- B9. Qual a forma de pagamento mais usada? Ela impacta o desconto?
-- Achado: PIX 30%, Crédito 25%, Débito 20%, Dinheiro 15%, Convênio 10%.
-- Ticket e desconto são praticamente iguais entre as formas (~10% das
-- vendas com desconto, desconto médio de 10%) → a forma de pagamento
-- NÃO influencia o desconto.
SELECT
    forma_pagamento,
    COUNT(*)                                                         AS qtd_vendas,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM f_vendas), 1)     AS pct_vendas,
    ROUND(AVG(receita_liquida), 2)                                   AS ticket_medio,
    ROUND(100.0 * SUM(desconto > 0) / COUNT(*), 1)                   AS pct_com_desconto,
    ROUND(AVG(CASE WHEN desconto > 0 THEN 100.0 * desconto / receita_bruta END), 1) AS desconto_medio_pct
FROM f_vendas
GROUP BY 1
ORDER BY qtd_vendas DESC;


-- B10. Os descontos estão corroendo a margem ou atraindo volume?
-- Achado: 10% das vendas têm desconto (5% a 15%, média 10%), somando
-- R$ 23,5 mil (1% da receita bruta). Essas vendas têm margem de 22,0%
-- (vs 29,7%) e a MESMA quantidade média por venda (1,51 vs 1,48):
-- não há sinal de que o desconto aumente o volume — ele só come margem.
SELECT
    CASE WHEN desconto > 0 THEN 'Com desconto' ELSE 'Sem desconto' END AS grupo,
    COUNT(*)                                                 AS qtd_vendas,
    ROUND(AVG(quantidade), 3)                                AS qtd_media_por_venda,
    ROUND(AVG(receita_liquida), 2)                           AS ticket_medio,
    ROUND(100.0 * SUM(lucro) / SUM(receita_liquida), 1)      AS margem_pct,
    ROUND(SUM(desconto), 0)                                  AS desconto_total
FROM f_vendas
GROUP BY 1;


-- B11. Existem meses em que a farmácia consistentemente perde a meta?
-- Achado: só 31 de 69 meses com meta foram batidos (45%), atingimento
-- acumulado de 97,5% (R$ 59,7 mil abaixo). JUNHO nunca bateu a meta
-- (0 de 6, 91%), OUTUBRO bateu 1 de 5 (91,7%) — é o mês de meta mais
-- ambiciosa. Novembro é o melhor (4 de 5, 106%). 2019 foi o pior ano:
-- 2 de 9 meses, 92,8%.
WITH realizado AS (
    SELECT CAST(substr(data,1,4) AS INT) AS ano,
           CAST(substr(data,6,2) AS INT) AS mes,
           SUM(receita_liquida) AS receita
    FROM f_vendas GROUP BY 1, 2
)
-- por mês do ano
SELECT m.mes,
       COUNT(*)                                          AS anos_com_meta,
       SUM(r.receita >= m.meta_receita)                  AS metas_batidas,
       ROUND(100.0 * SUM(r.receita) / SUM(m.meta_receita), 1) AS atingimento_pct
FROM d_meta_mensal m
JOIN realizado r USING (ano, mes)
WHERE m.meta_receita > 0
GROUP BY m.mes
ORDER BY m.mes;

-- por ano
WITH realizado AS (
    SELECT CAST(substr(data,1,4) AS INT) AS ano,
           CAST(substr(data,6,2) AS INT) AS mes,
           SUM(receita_liquida) AS receita
    FROM f_vendas GROUP BY 1, 2
)
SELECT m.ano,
       COUNT(*)                                          AS meses_com_meta,
       SUM(r.receita >= m.meta_receita)                  AS metas_batidas,
       ROUND(100.0 * SUM(r.receita) / SUM(m.meta_receita), 1) AS atingimento_pct,
       ROUND(SUM(r.receita) - SUM(m.meta_receita), 0)    AS gap_reais
FROM d_meta_mensal m
JOIN realizado r USING (ano, mes)
WHERE m.meta_receita > 0
GROUP BY m.ano
ORDER BY m.ano;


/* =====================================================================
   BLOCO C — CONTEXTO EXTRA
   ===================================================================== */

-- C1. Dia da semana e feriados
-- Achado: sábado é o melhor dia (R$ 1.174/dia) e quinta o pior
-- (R$ 1.060/dia) — variação pequena. Em feriados a receita diária cai
-- cerca de 9% (R$ 1.015 vs R$ 1.114).
SELECT c.dia_semana, c.nome_dia_semana,
       ROUND(SUM(v.receita_liquida) / COUNT(DISTINCT v.data), 0) AS receita_por_dia,
       ROUND(AVG(v.receita_liquida), 2) AS ticket_medio
FROM f_vendas v JOIN d_calendario c USING (data)
GROUP BY 1, 2 ORDER BY 1;

SELECT c.is_feriado, COUNT(DISTINCT v.data) AS dias,
       ROUND(SUM(v.receita_liquida) / COUNT(DISTINCT v.data), 0) AS receita_por_dia
FROM f_vendas v JOIN d_calendario c USING (data)
GROUP BY 1;


-- C2. Fornecedores: participação, margem e prazo de entrega
-- Achado: Medley responde por 27% da receita. Cimed (20,4%) e
-- Neo Química (22,4%) têm as menores margens — e a Neo Química ainda
-- tem o maior prazo de entrega (5 dias).
SELECT f.nome, f.prazo_entrega_dias,
       COUNT(*) AS qtd_vendas,
       ROUND(100.0 * SUM(v.receita_liquida) / (SELECT SUM(receita_liquida) FROM f_vendas), 1) AS pct_receita,
       ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1) AS margem_pct
FROM f_vendas v JOIN d_fornecedor f USING (fornecedor_id)
GROUP BY f.fornecedor_id
ORDER BY pct_receita DESC;
