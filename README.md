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

<p align="center"><a href="README.pt-BR.md">🇧🇷 Leia em português</a></p>

---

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
3. **The pharmacy's year runs from October to January; winter is the valley.** October and December are ~20% above average, while June to August is the low season, against the intuition that respiratory drugs sell more in the cold. Antihistamines peak in May, about 4× their December low.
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
| **Matheus** | UI design in Figma, visual identity and executive presentation |
| **Jacqueline** | Technical documentation |
| All three | Report pages |

## Credits and use

The business case and the database describe a **fictitious pharmacy with fictitious data**, created by **[Xperiun](https://xperiun.com/)** for the Data Challenge of the MBA BI & Analytics 360. They are published here as an educational portfolio piece; rights over the case belong to Xperiun.
