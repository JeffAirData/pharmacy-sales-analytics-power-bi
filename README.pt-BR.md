<p align="center">
  <img src="images/logo_farma_xperiun.png" alt="Farma Xperiun" height="30">
</p>

<h1 align="center">Análise de Vendas de Farmácia · Power BI</h1>

<p align="center">
  <b>Farma Xperiun</b>: vendas, rentabilidade, metas e sazonalidade de uma farmácia de bairro (2014–2019)<br>
  Data Challenge · Fase 2 · MBA BI &amp; Analytics 360 (Xperiun) · Squad <b>Tríade Analytics</b>
</p>

<p align="center">
  <a href="https://app.powerbi.com/view?r=eyJrIjoiY2VmMjkyZWUtYzZhNy00YzJlLWIyZTMtMTI0ZmZhZDNlYWUxIiwidCI6Ijg2NTFlNDUzLWQ1OTQtNDMwMS1iZDFjLWRiNTE4NTcxMDNjMSJ9"><img src="https://img.shields.io/badge/Dashboard%20ao%20vivo-Power%20BI-F2C811?logo=powerbi&logoColor=black" alt="Dashboard ao vivo"></a>
  <img src="https://img.shields.io/badge/SQL-SQLite-003B57?logo=sqlite&logoColor=white" alt="SQLite">
  <img src="https://img.shields.io/badge/DAX-143%20medidas-0F4C5C" alt="DAX">
  <img src="https://img.shields.io/badge/status-entregue%20dez%2F2026-2E8B57" alt="Entregue">
</p>

<p align="center"><a href="README.md">🇺🇸 Read in English</a></p>

---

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
3. **O ano da farmácia vai de outubro a janeiro, e o inverno é o vale.** Outubro e dezembro ficam cerca de 20% acima da média, e junho a agosto é a baixa temporada, ao contrário da intuição de que remédio respiratório vende mais no frio. Os anti-histamínicos têm pico em maio, cerca de 4 vezes o vale de dezembro.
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
| **Matheus** | Design de interface no Figma, identidade visual e apresentação executiva |
| **Jacqueline** | Documentação técnica |
| Os três | Páginas do relatório |

## Créditos e uso

O caso de negócio e a base descrevem uma **farmácia fictícia, com dados fictícios**, criada pela **[Xperiun](https://xperiun.com/)** para o Data Challenge do MBA BI & Analytics 360. Eles estão publicados aqui como peça educacional de portfólio; os direitos sobre o caso pertencem à Xperiun.
