-- Farma Xperiun · Consultas analíticas (camada 2)
-- Squad Tríade Analytics · versão final · 10/12/2026
-- Base: farma_xperiun.db (SQLite). Execute cada bloco separadamente.

-- ======================================================================
-- Q1. Visão geral do negócio
-- Pergunta: qual é o tamanho da farmácia no período?
-- ======================================================================
SELECT COUNT(*)                                            AS qtd_vendas,
       MIN(data)                                           AS primeira_venda,
       MAX(data)                                           AS ultima_venda,
       ROUND(SUM(receita_bruta), 2)                        AS receita_bruta,
       ROUND(SUM(desconto), 2)                             AS descontos,
       ROUND(SUM(receita_liquida), 2)                      AS receita_liquida,
       ROUND(SUM(lucro), 2)                                AS lucro,
       ROUND(100.0 * SUM(lucro) / SUM(receita_liquida), 1) AS margem_pct,
       ROUND(AVG(receita_liquida), 2)                      AS ticket_medio
FROM f_vendas;

-- ======================================================================
-- Q2. Evolução por ano
-- Pergunta: a farmácia está crescendo?
-- ======================================================================
SELECT substr(data, 1, 4)                                  AS ano,
       COUNT(*)                                            AS qtd_vendas,
       ROUND(SUM(receita_liquida), 0)                      AS receita_liquida,
       ROUND(SUM(lucro), 0)                                AS lucro,
       ROUND(100.0 * SUM(lucro) / SUM(receita_liquida), 1) AS margem_pct
FROM f_vendas
GROUP BY 1 ORDER BY 1;

-- ======================================================================
-- Q3. Grupos terapêuticos: receita x lucro
-- Pergunta: quem gera receita e quem gera lucro?
-- ======================================================================
SELECT p.grupo_terapeutico,
       ROUND(SUM(v.receita_liquida), 0) AS receita_liquida,
       ROUND(100.0 * SUM(v.receita_liquida) / (SELECT SUM(receita_liquida) FROM f_vendas), 1) AS pct_receita,
       ROUND(100.0 * SUM(v.lucro) / (SELECT SUM(lucro) FROM f_vendas), 1) AS pct_lucro,
       ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1) AS margem_pct
FROM f_vendas v JOIN d_produto p USING (produto_id)
GROUP BY 1 ORDER BY receita_liquida DESC;

-- ======================================================================
-- Q4. Produtos: receita x margem
-- Pergunta: quais produtos puxam receita e quais puxam margem?
-- ======================================================================
SELECT p.nome_produto, p.grupo_terapeutico,
       COUNT(*)                                                AS qtd_vendas,
       ROUND(SUM(v.receita_liquida), 0)                        AS receita_liquida,
       ROUND(SUM(v.lucro), 0)                                  AS lucro,
       ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1) AS margem_pct
FROM f_vendas v JOIN d_produto p USING (produto_id)
GROUP BY p.produto_id ORDER BY receita_liquida DESC LIMIT 10;

-- ======================================================================
-- Q5. Medicamentos com receita obrigatória
-- Pergunta: qual é o peso dos controlados?
-- ======================================================================
SELECT CASE p.exige_receita WHEN 1 THEN 'Com receita' ELSE 'Venda livre' END AS tipo,
       COUNT(*) AS qtd_vendas,
       ROUND(100.0 * SUM(v.receita_liquida) / (SELECT SUM(receita_liquida) FROM f_vendas), 1) AS pct_receita,
       ROUND(100.0 * SUM(v.lucro) / (SELECT SUM(lucro) FROM f_vendas), 1) AS pct_lucro,
       ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1) AS margem_pct,
       ROUND(AVG(v.receita_liquida), 2) AS ticket_medio
FROM f_vendas v JOIN d_produto p USING (produto_id)
GROUP BY 1;

-- ======================================================================
-- Q6. Sazonalidade
-- Pergunta: quais meses são fortes e quais são fracos?
-- ======================================================================
WITH mensal AS (
    SELECT substr(data, 1, 4) AS ano,
           CAST(substr(data, 6, 2) AS INT) AS mes,
           SUM(receita_liquida) AS receita
    FROM f_vendas
    WHERE data < '2019-01-01'             -- só anos fechados
    GROUP BY 1, 2
)
SELECT mes,
       ROUND(AVG(receita), 0) AS receita_media,
       ROUND(100.0 * AVG(receita) / (SELECT AVG(receita) FROM mensal), 0) AS indice_sazonal
FROM mensal GROUP BY mes ORDER BY mes;

-- ======================================================================
-- Q7. Turnos de atendimento
-- Pergunta: qual turno vende mais?
-- ======================================================================
SELECT t.nome_turno,
       t.hora_fim - t.hora_inicio AS horas_turno,
       COUNT(*) AS qtd_vendas,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM f_vendas), 1) AS pct_vendas,
       ROUND(COUNT(*) * 1.0 / (t.hora_fim - t.hora_inicio)
             / (SELECT COUNT(DISTINCT data) FROM f_vendas), 2) AS vendas_por_hora_dia,
       ROUND(AVG(v.receita_liquida), 2) AS ticket_medio
FROM f_vendas v JOIN d_turno t USING (turno_id)
GROUP BY t.turno_id ORDER BY t.turno_id;

-- ======================================================================
-- Q8. Descontos
-- Pergunta: o desconto traz volume?
-- ======================================================================
SELECT CASE WHEN desconto > 0 THEN 'Com desconto' ELSE 'Sem desconto' END AS grupo,
       COUNT(*) AS qtd_vendas,
       ROUND(AVG(quantidade), 2) AS qtd_media_por_venda,
       ROUND(100.0 * SUM(lucro) / SUM(receita_liquida), 1) AS margem_pct,
       ROUND(SUM(desconto), 0) AS desconto_total
FROM f_vendas GROUP BY 1;

-- ======================================================================
-- Q9. Atingimento de metas
-- Pergunta: em quais meses a meta falha?
-- ======================================================================
WITH realizado AS (
    SELECT CAST(substr(data, 1, 4) AS INT) AS ano,
           CAST(substr(data, 6, 2) AS INT) AS mes,
           SUM(receita_liquida) AS receita
    FROM f_vendas GROUP BY 1, 2
)
SELECT m.mes,
       COUNT(*)                                               AS anos_com_meta,
       SUM(r.receita >= m.meta_receita)                       AS metas_batidas,
       ROUND(100.0 * SUM(r.receita) / SUM(m.meta_receita), 1) AS atingimento_pct
FROM d_meta_mensal m JOIN realizado r USING (ano, mes)
WHERE m.meta_receita > 0
GROUP BY m.mes ORDER BY m.mes;

-- ======================================================================
-- Q10. Fornecedores
-- Pergunta: de quem a farmácia depende?
-- ======================================================================
SELECT f.nome, f.regiao, f.prazo_entrega_dias,
       ROUND(100.0 * SUM(v.receita_liquida) / (SELECT SUM(receita_liquida) FROM f_vendas), 1) AS pct_receita,
       ROUND(100.0 * SUM(v.lucro) / SUM(v.receita_liquida), 1) AS margem_pct
FROM f_vendas v JOIN d_fornecedor f USING (fornecedor_id)
GROUP BY f.fornecedor_id ORDER BY pct_receita DESC;

-- ======================================================================
-- Q11. Dia da semana
-- Pergunta: existe dia fraco?
-- ======================================================================
SELECT c.nome_dia_semana,
       ROUND(SUM(v.receita_liquida) / COUNT(DISTINCT v.data), 0) AS receita_por_dia
FROM f_vendas v JOIN d_calendario c USING (data)
GROUP BY c.dia_semana, c.nome_dia_semana ORDER BY c.dia_semana;

-- ======================================================================
-- Q12. Qualidade e limites dos dados
-- Pergunta: o que a base não sustenta? Consultas de auditoria que apoiam a página
-- ======================================================================
-- PIX por ano (o PIX só existe desde nov/2020)
SELECT substr(data, 1, 4) AS ano,
       ROUND(100.0 * SUM(forma_pagamento = 'PIX') / COUNT(*), 1) AS pct_pix
FROM f_vendas GROUP BY 1;

-- Dias sem venda dentro do período
SELECT COUNT(*) AS dias_sem_venda
FROM d_calendario
WHERE data BETWEEN '2014-01-02' AND '2019-10-08'
  AND data NOT IN (SELECT DISTINCT data FROM f_vendas);

-- Último registro
SELECT MAX(data) AS ultima_data, MAX(hora) AS ultima_hora
FROM f_vendas WHERE data = (SELECT MAX(data) FROM f_vendas);
