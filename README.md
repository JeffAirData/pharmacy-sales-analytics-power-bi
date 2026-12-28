<p align="center">
  <img src="images/logo_farma_xperiun.png" alt="Farma Xperiun" height="30">
</p>

<h1 align="center">Pharmacy Sales Analytics · Power BI</h1>

<p align="center">
  <b>Farma Xperiun</b>: sales, profitability, targets and seasonality of a neighborhood pharmacy (2014–2019)<br>
  Data Challenge · Phase 2 · MBA BI &amp; Analytics 360 (Xperiun) · Squad <b>Tríade Analytics</b>
</p>

<p align="center">
  <a href="https://app.powerbi.com/view?r=eyJrIjoiY2VmMjkyZWUtYzZhNy00YzJlLWIyZTMtMTI0ZmZhZDNlYWUxIiwidCI6Ijg2NTFlNDUzLWQ1OTQtNDMwMS1iZDFjLWRiNTE4NTcxMDNjMSJ9"><img src="https://img.shields.io/badge/Live%20dashboard-Power%20BI-F2C811?logo=powerbi&logoColor=black" alt="Live dashboard"></a>
  <img src="https://img.shields.io/badge/SQL-SQLite-003B57?logo=sqlite&logoColor=white" alt="SQLite">
  <img src="https://img.shields.io/badge/DAX-143%20measures-0F4C5C" alt="DAX">
  <img src="https://img.shields.io/badge/status-delivered%20Dec%202026-2E8B57" alt="Delivered">
</p>

<p align="center"><a href="#-english">🇺🇸 English</a> · <a href="#-português">🇧🇷 Português</a></p>

---

# 🇺🇸 English

## The business problem

A neighborhood pharmacy in a mid-sized Brazilian city recorded **85,407 sales between 02 Jan 2014 and 08 Oct 2019**. The board wanted to know four things: whether the business is growing, where profit really comes from, why monthly revenue targets are missed, and how the year and the working day behave.

The squad answered with an end-to-end BI project: **SQL** exploration on a SQLite database, a **star-schema model** in Power BI, **143 DAX measures**, a **5-page dashboard** published on the web, **technical documentation**, and a **6-slide executive deck**.

<p align="center">
  <a href="https://app.powerbi.com/view?r=eyJrIjoiY2VmMjkyZWUtYzZhNy00YzJlLWIyZTMtMTI0ZmZhZDNlYWUxIiwidCI6Ijg2NTFlNDUzLWQ1OTQtNDMwMS1iZDFjLWRiNTE4NTcxMDNjMSJ9">
    <img src="images/01_visao_geral.jpg" alt="Overview page" width="820">
  </a>
  <br><sub>Overview page. Click the image to open the interactive dashboard.</sub>
</p>

## Headline numbers

| Metric | Value |
|---|---|
| Net revenue | **R$ 2,313,807.90** |
| Gross profit | **R$ 671,861.32** |
| Gross margin | **29.0%** |
| Sales records | 85,407 |
| Average ticket (per sale record) | R$ 27.09 |
| Cumulative target attainment | 97.5% |
| Months that hit the revenue target | **31 of 69** (45%) |

## Key findings

1. **Revenue doesn't grow, and targets are missed through inconsistency, not level.** Yearly revenue swings between R$ 354k and R$ 442k with no trend. Cumulative attainment is 97.5%, yet only 45% of months close on target, and **June missed it in all six years**.
2. **What sells is not what pays.** Prescription drugs bring 46% of revenue but only 36% of profit (22.7% margin vs 34.5% for over-the-counter). Two inhalers (Formoterol and Budesonide) make up 18% of revenue at ~20% margin. OTC analgesics do the opposite: 30% of revenue and 40% of profit.
3. **The strongest sales season runs from October to January, and winter is the valley.** October, December and January sell 14% to 22% above the monthly average, while June to August is the low season (14% to 20% below), against the intuition that respiratory drugs sell more in the cold. Antihistamines peak in May, about 4× their December low.
4. **Margin is won in the mix and in purchasing, not through discounts.** Discounts touch 10% of sales and cost only ~1% of gross revenue, but they don't lift volume. The real lever is suppliers: one supplier holds 27% of revenue, and two others deliver the lowest margins (20–22%).
5. **Evenings and peak hours need more people at the counter.** The 4-hour night shift sells at the same hourly pace as the morning and has the highest ticket (R$ 28.77). Revenue peaks at 7 pm and 11 am.

> **About the data:** the pharmacy and its data are fictitious, created by Xperiun for teaching. One sign of this is PIX payments, which appear from 2014 even though PIX only launched in Brazil in Nov 2020. The database has no inventory, customer or expense data, so stock-outs, loyalty and net profit are out of scope. Records end on 08 Oct 2019 for an unrecorded reason, which we treat as the end of the data, not as proof that the pharmacy closed.

## Dashboard pages

| | |
|---|---|
| **Overview:** KPIs, revenue vs target, revenue and profit per year, therapeutic groups, payment methods<br><img src="images/01_visao_geral.jpg" width="400"> | **Mix & profitability:** categories, OTC vs prescription, product explorer<br><img src="images/02_mix_rentabilidade.jpg" width="400"> |
| **Targets:** attainment heatmap by month and year, monthly detail for revenue and quantity<br><img src="images/03_metas.jpg" width="400"> | **Operations:** shifts, revenue by hour, payment methods, discounts<br><img src="images/04_operacao.jpg" width="400"> |
| **Seasonality:** monthly profile 2014–2018 and peak/valley by category<br><img src="images/05_sazonalidade.jpg" width="400"> | **UI prototype:** the Figma screens that defined the visual identity are in [`images/prototype`](images/prototype)<br><img src="images/prototype/1_visao_executiva.jpg" width="190"> |

## Data model

SQLite database `farma_xperiun (1).db` with one fact table and five dimensions, loaded into Power BI as a **star schema**:

```
                 d_calendario (2,191 days)
                        │  data
   d_produto (33) ──── f_vendas (85,407) ──── d_turno (3)
                        │  fornecedor_id
                 d_fornecedor (8)

   d_meta_mensal (72)  ── data_mes (1st day of month) ──► d_calendario   [single-direction]
```

| Table | Content |
|---|---|
| `f_vendas` | One row per sale line: date, hour, shift, product, supplier, quantity, gross revenue, discount, net revenue, cost, profit, payment method |
| `d_produto` | Product, ATC code, category, therapeutic group, unit price and cost, prescription required |
| `d_fornecedor` | Supplier, city, state, region, delivery lead time |
| `d_calendario` | Date, year, month, quarter, weekday, weekend and holiday flags |
| `d_turno` | Morning (8–13h), afternoon (13–18h), night (18–22h) |
| `d_meta_mensal` | Monthly revenue target and quantity target (in units) for the whole store |

**Modeling rules the squad agreed on**

- The monthly target is linked to the calendar through a `data_mes` column (first day of the month), in a single-direction relationship.
- The target is for the **whole store**: it is never compared with product, shift or payment method.
- The quantity target is in **units** (`SUM(quantidade)`), not in number of sales.
- Oct/2019 is a partial month, and the Oct–Dec/2019 targets are zero, so those months are left out of target attainment.
- The average ticket is **per sale record**, because the database has no receipt ID.
- Seasonality uses the five complete years 2014–2018.

## Repository structure

```
├── dashboard/
│   ├── Farma_Xperiun.pbix                 Power BI report (final version)
│   └── tema-farma-xperiun-power-bi.json   report theme
├── data/
│   └── farma_xperiun (1).db               SQLite database (6 tables), named as the .pbix expects
├── sql/
│   ├── 00_exploracao_inicial.sql          initial exploration (22 queries)
│   ├── 01_carga_power_query.sql           queries used to load Power BI
│   └── 02_consultas_analiticas.sql        analytical queries Q1–Q12 behind the findings
├── dax/
│   └── Medidas_DAX_Farma_Xperiun.md       all 143 DAX measures, explained
├── docs/
│   ├── Documentacao_Tecnica_Farma_Xperiun.pdf   technical documentation (pt-BR)
│   └── Apresentacao_Executiva_Farma_Xperiun.pdf executive deck, 6 slides (pt-BR)
└── images/                                dashboard screenshots and UI prototype
```

## How to open the report

1. Clone the repository and open `dashboard/Farma_Xperiun.pbix` in **Power BI Desktop**.
2. Go to **Transform data → Manage parameters** and set `PastaBase` to the full path of the repository's `data` folder (for example `C:\projects\pharmacy-sales-analytics-power-bi\data`). The database is already saved there as `farma_xperiun (1).db`, the exact name the queries look for, so nothing needs to be renamed.
3. Click **Refresh**. Without filters, the totals should be R$ 2,313,807.90 in revenue and R$ 671,861.32 in profit.

To run the SQL alone, open `data/farma_xperiun (1).db` in DBeaver, DB Browser for SQLite or the `sqlite3` CLI.

## DAX highlights

The measures are organized in display folders: 01–06 for business KPIs, 80 for HTML visuals and 90 for hidden helper measures. A few that carry the main logic:

```dax
Receita Líquida = SUM ( f_vendas[receita_liquida] )

Margem % = DIVIDE ( [Lucro], [Receita Líquida] )

-- per sale record (the database has no receipt ID)
Ticket Médio = DIVIDE ( [Receita Líquida], [Qtd Vendas] )

-- margin of a group or category compared with the pharmacy average, in percentage points
Margem Média da Farmácia % =
CALCULATE ( [Margem %], REMOVEFILTERS ( d_produto ), REMOVEFILTERS ( d_fornecedor ) )

Margem vs Média (p.p.) = ( [Margem %] - [Margem Média da Farmácia %] ) * 100
```

The full code, including automatic comparison with the previous period, a pro-rated target for a partial month, and the months-on-target count, is in [`dax/Medidas_DAX_Farma_Xperiun.md`](dax/Medidas_DAX_Farma_Xperiun.md).

## Squad Tríade Analytics

<img src="images/triade_analytics.png" alt="Tríade Analytics" height="80" align="right">

| Member | Main role |
|---|---|
| **Jefferson Oliveira Melo** · [LinkedIn](https://www.linkedin.com/in/jefferson-omelo) | SQL data structure and queries, ODBC connection, data model and DAX measures |
| **Matheus Feitosa** · [LinkedIn](https://www.linkedin.com/in/matheus-feitosa-458a34140) | UI design in Figma, visual identity and executive presentation |
| **Jacqueline Silva de Oliveira** · [LinkedIn](https://www.linkedin.com/in/jacqueline-silva-a297a664) | Technical documentation |
| All three | Report pages |

## Credits and use

The business case and the database describe a **fictitious pharmacy with fictitious data**, created by **[Xperiun](https://xperiun.com/)** for the Data Challenge of the MBA BI & Analytics 360. They are published here as an educational portfolio piece; rights over the case belong to Xperiun.

---

# 🇧🇷 Português

## O problema de negócio

Uma farmácia de bairro numa cidade de médio porte registrou **85.407 vendas entre 02/01/2014 e 08/10/2019**. A diretoria queria saber quatro coisas: se o negócio cresce, de onde vem o lucro de verdade, por que as metas mensais de receita não são batidas e como se comportam o ano e o dia de trabalho.

O squad respondeu com um projeto de BI de ponta a ponta: exploração em **SQL** numa base SQLite, **modelo estrela** no Power BI, **143 medidas DAX**, **dashboard de 5 páginas** publicado na web, **documentação técnica** e **apresentação executiva de 6 slides**.

<p align="center">
  <a href="https://app.powerbi.com/view?r=eyJrIjoiY2VmMjkyZWUtYzZhNy00YzJlLWIyZTMtMTI0ZmZhZDNlYWUxIiwidCI6Ijg2NTFlNDUzLWQ1OTQtNDMwMS1iZDFjLWRiNTE4NTcxMDNjMSJ9">
    <img src="images/01_visao_geral.jpg" alt="Página Visão geral" width="820">
  </a>
  <br><sub>Página Visão geral. Clique na imagem para abrir o dashboard interativo.</sub>
</p>

## Números principais

| Indicador | Valor |
|---|---|
| Receita líquida | **R$ 2.313.807,90** |
| Lucro bruto | **R$ 671.861,32** |
| Margem bruta | **29,0%** |
| Registros de venda | 85.407 |
| Ticket médio (por registro de venda) | R$ 27,09 |
| Atingimento acumulado da meta | 97,5% |
| Meses com meta de receita batida | **31 de 69** (45%) |

## Principais achados

1. **A receita não cresce, e a meta é perdida por inconsistência, não por nível.** A receita anual oscila entre R$ 354 mil e R$ 442 mil, sem tendência. O atingimento acumulado é de 97,5%, mas só 45% dos meses fecham na meta, e **junho falhou nos seis anos**.
2. **Quem fatura não é quem dá lucro.** Os medicamentos controlados trazem 46% da receita, mas só 36% do lucro (margem de 22,7% contra 34,5% da venda livre). Dois inalatórios (Formoterol e Budesonida) somam 18% da receita com margem de cerca de 20%. Os analgésicos de venda livre fazem o contrário: 30% da receita e 40% do lucro.
3. **A temporada mais forte de vendas vai de outubro a janeiro, e o inverno é o vale.** Outubro, dezembro e janeiro vendem de 14% a 22% acima da média mensal, e junho a agosto é a baixa temporada (de 14% a 20% abaixo), ao contrário da intuição de que remédio respiratório vende mais no frio. Os anti-histamínicos têm pico em maio, cerca de 4 vezes o vale de dezembro.
4. **A margem se ganha no mix e na compra, não no desconto.** O desconto atinge 10% das vendas e custa só cerca de 1% da receita bruta, mas não aumenta o volume. A alavanca real está nos fornecedores: um deles concentra 27% da receita, e outros dois entregam as menores margens (20% a 22%).
5. **A noite e os horários de pico pedem mais gente no balcão.** O turno da noite, de 4 horas, vende no mesmo ritmo por hora que a manhã e tem o maior ticket (R$ 28,77). Os picos de receita são às 19h e às 11h.

> **Sobre os dados:** a farmácia e os dados são fictícios, criados pela Xperiun para fins didáticos. Um sinal disso é o PIX, que aparece desde 2014, embora só exista no Brasil desde nov/2020. A base não tem estoque, clientes nem despesas, então ruptura, fidelização e lucro líquido ficam fora do escopo. Os registros terminam em 08/10/2019 por um motivo não registrado, que tratamos como fim do período coletado, não como prova de que a farmácia fechou.

## Páginas do dashboard

| | |
|---|---|
| **Visão geral:** KPIs, receita vs. meta, receita e lucro por ano, grupos terapêuticos, formas de pagamento<br><img src="images/01_visao_geral.jpg" width="400"> | **Mix e rentabilidade:** categorias, venda livre vs. prescrição, explorador de produtos<br><img src="images/02_mix_rentabilidade.jpg" width="400"> |
| **Metas:** mapa de calor do atingimento por mês e ano, detalhamento mensal de receita e quantidade<br><img src="images/03_metas.jpg" width="400"> | **Operação:** turnos, receita por hora, formas de pagamento, descontos<br><img src="images/04_operacao.jpg" width="400"> |
| **Sazonalidade:** perfil mensal 2014–2018 e pico/vale por categoria<br><img src="images/05_sazonalidade.jpg" width="400"> | **Protótipo de interface:** as telas do Figma que definiram a identidade visual estão em [`images/prototype`](images/prototype)<br><img src="images/prototype/1_visao_executiva.jpg" width="190"> |

## Modelo de dados

Base SQLite `farma_xperiun (1).db`, com uma tabela fato e cinco dimensões, carregada no Power BI como **modelo estrela**:

```
                 d_calendario (2.191 dias)
                        │  data
   d_produto (33) ──── f_vendas (85.407) ──── d_turno (3)
                        │  fornecedor_id
                 d_fornecedor (8)

   d_meta_mensal (72)  ── data_mes (1º dia do mês) ──► d_calendario   [direção única]
```

| Tabela | Conteúdo |
|---|---|
| `f_vendas` | Uma linha por item vendido: data, hora, turno, produto, fornecedor, quantidade, receita bruta, desconto, receita líquida, custo, lucro, forma de pagamento |
| `d_produto` | Produto, código ATC, categoria, grupo terapêutico, preço e custo unitários, exigência de receita |
| `d_fornecedor` | Fornecedor, cidade, UF, região, prazo de entrega |
| `d_calendario` | Data, ano, mês, trimestre, dia da semana, fim de semana e feriado |
| `d_turno` | Manhã (8h–13h), tarde (13h–18h), noite (18h–22h) |
| `d_meta_mensal` | Meta mensal de receita e de quantidade (em unidades) para a loja inteira |

**Regras de modelagem definidas pelo squad**

- A meta mensal se liga ao calendário pela coluna `data_mes` (1º dia do mês), em relação de direção única.
- A meta vale para a **loja inteira**: nunca é comparada com produto, turno ou forma de pagamento.
- A meta de quantidade é em **unidades** (`SUM(quantidade)`), não em número de vendas.
- Out/2019 é um mês parcial, e as metas de out a dez/2019 são zero, por isso esses meses ficam fora do atingimento.
- O ticket médio é **por registro de venda**, porque a base não tem identificador de cupom.
- A sazonalidade usa os cinco anos completos, de 2014 a 2018.

## Estrutura do repositório

```
├── dashboard/
│   ├── Farma_Xperiun.pbix                 relatório Power BI (versão final)
│   └── tema-farma-xperiun-power-bi.json   tema do relatório
├── data/
│   └── farma_xperiun (1).db               base SQLite (6 tabelas), com o nome que o .pbix espera
├── sql/
│   ├── 00_exploracao_inicial.sql          exploração inicial (22 consultas)
│   ├── 01_carga_power_query.sql           consultas de carga do Power BI
│   └── 02_consultas_analiticas.sql        consultas analíticas Q1–Q12 dos achados
├── dax/
│   └── Medidas_DAX_Farma_Xperiun.md       as 143 medidas DAX, explicadas
├── docs/
│   ├── Documentacao_Tecnica_Farma_Xperiun.pdf   documentação técnica
│   └── Apresentacao_Executiva_Farma_Xperiun.pdf apresentação executiva (6 slides)
└── images/                                prints do dashboard e protótipo de interface
```

## Como abrir o relatório

1. Clone o repositório e abra `dashboard/Farma_Xperiun.pbix` no **Power BI Desktop**.
2. Vá em **Transformar dados → Gerenciar parâmetros** e aponte `PastaBase` para o caminho completo da pasta `data` do repositório (por exemplo, `C:\projetos\pharmacy-sales-analytics-power-bi\data`). A base já está lá como `farma_xperiun (1).db`, o nome exato que as consultas procuram, então não é preciso renomear nada.
3. Clique em **Atualizar**. Sem filtros, os totais devem ser R$ 2.313.807,90 de receita e R$ 671.861,32 de lucro.

Para rodar só o SQL, abra `data/farma_xperiun (1).db` no DBeaver, no DB Browser for SQLite ou no `sqlite3`.

## Destaques do DAX

As medidas estão organizadas em pastas: 01 a 06 para indicadores de negócio, 80 para visuais em HTML e 90 para medidas de apoio (ocultas). Algumas das que carregam a lógica principal:

```dax
Receita Líquida = SUM ( f_vendas[receita_liquida] )

Margem % = DIVIDE ( [Lucro], [Receita Líquida] )

-- por registro de venda (a base não tem identificador de cupom)
Ticket Médio = DIVIDE ( [Receita Líquida], [Qtd Vendas] )

-- margem de um grupo ou categoria comparada com a média da farmácia, em pontos percentuais
Margem Média da Farmácia % =
CALCULATE ( [Margem %], REMOVEFILTERS ( d_produto ), REMOVEFILTERS ( d_fornecedor ) )

Margem vs Média (p.p.) = ( [Margem %] - [Margem Média da Farmácia %] ) * 100
```

O código completo, com a comparação automática com o período anterior, a meta proporcional em mês parcial e a contagem de meses na meta, está em [`dax/Medidas_DAX_Farma_Xperiun.md`](dax/Medidas_DAX_Farma_Xperiun.md).

## Squad Tríade Analytics

<img src="images/triade_analytics.png" alt="Tríade Analytics" height="80" align="right">

| Integrante | Papel principal |
|---|---|
| **Jefferson Oliveira Melo** · [LinkedIn](https://www.linkedin.com/in/jefferson-omelo) | Estrutura de dados e consultas SQL, conexão ODBC, modelo de dados e medidas DAX |
| **Matheus Feitosa** · [LinkedIn](https://www.linkedin.com/in/matheus-feitosa-458a34140) | Design de interface no Figma, identidade visual e apresentação executiva |
| **Jacqueline Silva de Oliveira** · [LinkedIn](https://www.linkedin.com/in/jacqueline-silva-a297a664) | Documentação técnica |
| Os três | Páginas do relatório |

## Créditos e uso

O caso de negócio e a base descrevem uma **farmácia fictícia, com dados fictícios**, criada pela **[Xperiun](https://xperiun.com/)** para o Data Challenge do MBA BI & Analytics 360. Eles estão publicados aqui como peça educacional de portfólio; os direitos sobre o caso pertencem à Xperiun.
