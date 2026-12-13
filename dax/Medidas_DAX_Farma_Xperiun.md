# Farma Xperiun · Medidas DAX do dashboard final

Squad Tríade Analytics · Data Challenge Fase 2 · Xperiun · 143 medidas.

As medidas estão na tabela **Medidas**. As pastas 01 a 06 reúnem os indicadores de negócio; a pasta 80, os visuais em HTML (visual HTML Content); e a pasta 90, as medidas de apoio, ocultas no relatório.

## Índice

- 01 Indicadores Gerais (6)
- 02 Rentabilidade e Descontos (13)
- 03 Metas (10)
- 04 Operação (4)
- 05 Sazonalidade (9)
- 06 Qualidade (1)
- 80 Visuais › 01 Geral (8)
- 80 Visuais › 02 Mix (5)
- 80 Visuais › 03 Metas (5)
- 80 Visuais › 04 Operação (5)
- 80 Visuais › 05 Sazonalidade (12)
- 90 Apoio › 01 Geral (48)
- 90 Apoio › 02 Mix (2)
- 90 Apoio › 03 Metas (10)
- 90 Apoio › 04 Operação (3)
- 90 Apoio › 05 Sazonalidade (2)

## 01 Indicadores Gerais

### Receita Líquida

Calcula a soma da receita líquida, isto é, a receita bruta deduzida dos descontos. É a medida de receita adotada em todo o dashboard.

*Página: Visão Executiva, Mix e Rentabilidade, Metas, Operação, Sazonalidade*

```dax
Receita Líquida =
SUM ( f_vendas[receita_liquida] )
```

### Receita Bruta

Calcula a soma da receita antes dos descontos e serve de base para o percentual de desconto.

*Página: Operação*

```dax
Receita Bruta =
SUM ( f_vendas[receita_bruta] )
```

### Lucro

Calcula a soma do lucro bruto, obtido pela diferença entre a receita líquida e o custo das mercadorias vendidas.

*Página: Visão Executiva, Mix e Rentabilidade, Operação*

```dax
Lucro =
SUM ( f_vendas[lucro] )
```

### Qtd Vendas

Conta os registros de venda da tabela f_vendas. Como cada registro corresponde a um item vendido, a medida representa o número de itens comercializados.

*Página: Visão Executiva, Operação*

```dax
Qtd Vendas =
COUNTROWS ( f_vendas )
```

### Quantidade Vendida

Soma as unidades vendidas, inclusive as frações de embalagem. É a grandeza comparada com a meta de quantidade.

*Página: Visão Executiva, Mix e Rentabilidade, Metas, Operação*

```dax
Quantidade Vendida =
SUM ( f_vendas[quantidade] )
```

### Ticket Médio

Divide a receita líquida pelo número de registros de venda e resulta em R$ 27,09 no período completo. O cálculo por registro decorre da estrutura da base, que identifica cada item vendido.

*Página: Visão Executiva, Operação*

```dax
Ticket Médio =
DIVIDE ( [Receita Líquida], [Qtd Vendas] )
```


## 02 Rentabilidade e Descontos

### Margem %

Divide o lucro pela receita líquida. Por ser a razão entre as somas, a margem de qualquer recorte é ponderada pelo faturamento.

*Página: Visão Executiva, Mix e Rentabilidade, Operação*

```dax
Margem % =
DIVIDE ( [Lucro], [Receita Líquida] )
```

### Margem Média da Farmácia %

Calcula a margem da farmácia desconsiderando os filtros de produto e de fornecedor, o que permite comparar cada grupo ou categoria com a média geral.

*Página: Visão Executiva, Mix e Rentabilidade*

```dax
Margem Média da Farmácia % =
CALCULATE ( [Margem %], REMOVEFILTERS ( d_produto ), REMOVEFILTERS ( d_fornecedor ) )
```

### Margem vs Média (p.p.)

Calcula a diferença, em pontos percentuais, entre a margem do item analisado e a margem média da farmácia. Valores negativos indicam margem inferior à média.

*Página: Mix e Rentabilidade*

```dax
Margem vs Média (p.p.) =
( [Margem %] - [Margem Média da Farmácia %] ) * 100
```

### Descontos

Soma o valor dos descontos concedidos.

*Página: Operação*

```dax
Descontos =
SUM ( f_vendas[desconto] )
```

### Desconto % s/ Receita Bruta

Calcula a participação dos descontos na receita bruta, que é de cerca de 1% no período.

*Página: Operação*

```dax
Desconto % s/ Receita Bruta =
DIVIDE ( [Descontos], [Receita Bruta] )
```

### % Vendas com Desconto

Calcula a proporção dos registros de venda que receberam desconto, de aproximadamente 10%.

*Página: Operação*

```dax
% Vendas com Desconto =
DIVIDE ( CALCULATE ( [Qtd Vendas], f_vendas[desconto] > 0 ), [Qtd Vendas] )
```

### Margem % com Desconto

Calcula a margem considerando apenas os registros com desconto.

*Página: Operação*

```dax
Margem % com Desconto =
CALCULATE ( [Margem %], f_vendas[desconto] > 0 )
```

### Margem % sem Desconto

Calcula a margem considerando apenas os registros sem desconto.

*Página: Operação*

```dax
Margem % sem Desconto =
CALCULATE ( [Margem %], f_vendas[desconto] = 0 )
```

### % da Receita

Calcula a participação do item analisado na receita total do conjunto selecionado na página.

*Página: Mix e Rentabilidade*

```dax
% da Receita =
DIVIDE ( [Receita Líquida], CALCULATE ( [Receita Líquida], ALLSELECTED () ) )
```

### Desconto Médio por Registro

Divide o total de descontos pelo número de registros de venda.

*Página: Operação*

```dax
Desconto Médio por Registro =
DIVIDE ( [Descontos], [Qtd Vendas] )
```

### Quantidade Média com Desconto

Calcula as unidades por registro nas vendas com desconto, que é de 1,51.

*Página: Operação*

```dax
Quantidade Média com Desconto =
CALCULATE ( DIVIDE ( [Quantidade Vendida], [Qtd Vendas] ), f_vendas[desconto] > 0 )
```

### Quantidade Média sem Desconto

Calcula as unidades por registro nas vendas sem desconto, que é de 1,48.

*Página: Operação*

```dax
Quantidade Média sem Desconto =
CALCULATE ( DIVIDE ( [Quantidade Vendida], [Qtd Vendas] ), f_vendas[desconto] = 0 )
```

### Diferença de Margem Desconto (p.p.)

Calcula a diferença entre a margem das vendas com e sem desconto, de −7,7 pontos percentuais no período.

*Página: Operação*

```dax
Diferença de Margem Desconto (p.p.) =
( [Margem % com Desconto] - [Margem % sem Desconto] ) * 100
```


## 03 Metas

### Meta Receita

Soma a meta mensal de receita. Pelo relacionamento com o calendário, a medida responde aos filtros de ano e mês.

*Página: Visão Executiva, Metas*

```dax
Meta Receita =
SUM ( d_meta_mensal[meta_receita] )
```

### Meta Quantidade

Soma a meta mensal de quantidade, expressa em unidades.

*Página: Metas*

```dax
Meta Quantidade =
SUM ( d_meta_mensal[meta_quantidade] )
```

### Meses com Meta

Conta os meses do período analisado que possuem meta de receita maior que zero, totalizando 69 meses na base.

*Página: Metas*

```dax
Meses com Meta =
COUNTROWS ( FILTER ( VALUES ( d_calendario[ano_mes] ), [Meta Receita] > 0 ) )
```

### Meses com Meta Batida

Conta os meses com meta positiva em que a receita líquida igualou ou superou a meta, o que ocorreu em 31 dos 69 meses.

*Página: Metas*

```dax
Meses com Meta Batida =
COUNTROWS ( FILTER ( VALUES ( d_calendario[ano_mes] ), [Meta Receita] > 0 && [Receita Líquida] >= [Meta Receita] ) )
```

### Receita em Meses com Meta

Soma a receita apenas dos meses com meta positiva, de forma que o atingimento compare períodos equivalentes.

*Página: Visão Executiva, Metas*

```dax
Receita em Meses com Meta =
SUMX ( FILTER ( VALUES ( d_calendario[ano_mes] ), [Meta Receita] > 0 ), [Receita Líquida] )
```

### % Atingimento Meta (meses com meta)

Divide a receita dos meses com meta pela meta correspondente, resultando em 97,5% no acumulado. Como a meta se refere à loja inteira, a medida não é calculada quando há filtro de produto, fornecedor, turno ou forma de pagamento.

*Página: Visão Executiva, Metas*

```dax
% Atingimento Meta (meses com meta) =
IF ( ISCROSSFILTERED ( d_produto ) || ISCROSSFILTERED ( d_fornecedor ) || ISCROSSFILTERED ( d_turno ) || ISFILTERED ( f_vendas[forma_pagamento] ), BLANK (), DIVIDE ( [Receita em Meses com Meta], [Meta Receita] ) )
```

### Atingimento Quantidade

Divide a quantidade vendida nos meses com meta pela meta de quantidade, com a mesma restrição de filtros do atingimento de receita.

*Página: Metas*

```dax
Atingimento Quantidade =
IF ( NOT [VG Meta Segmentada], DIVIDE ( [Quantidade em Meses com Meta], [Meta Quantidade] ) )
```

### Quantidade em Meses com Meta

Soma as unidades vendidas apenas nos meses com meta de quantidade positiva.

*Página: Metas*

```dax
Quantidade em Meses com Meta =
SUMX ( FILTER ( VALUES ( d_calendario[ano_mes] ), [Meta Quantidade] > 0 ), [Quantidade Vendida] )
```

### Gap Quantidade

Calcula a diferença, em unidades, entre a quantidade vendida e a meta nos meses com meta.

*Página: Metas*

```dax
Gap Quantidade =
IF ( NOT [VG Meta Segmentada] && [Meta Quantidade] > 0, [Quantidade em Meses com Meta] - [Meta Quantidade] )
```

### Gap Receita Comparável

Calcula a diferença, em reais, entre a receita e a meta nos meses com meta, que soma −R$ 59,7 mil no acumulado.

*Página: Visão Executiva, Metas*

```dax
Gap Receita Comparável =
IF ( NOT [VG Meta Segmentada] && [Meta Receita] > 0, [Receita em Meses com Meta] - [Meta Receita] )
```


## 04 Operação

### OP Receita Manhã

Calcula a receita líquida do turno da manhã, respeitando os demais filtros da página.

*Página: Operação*

```dax
OP Receita Manhã =
CALCULATE ( [Receita Líquida], KEEPFILTERS ( d_turno[turno_id] = 1 ) )
```

### OP Receita Tarde

Calcula a receita líquida do turno da tarde, respeitando os demais filtros da página.

*Página: Operação*

```dax
OP Receita Tarde =
CALCULATE ( [Receita Líquida], KEEPFILTERS ( d_turno[turno_id] = 2 ) )
```

### OP Receita Noite

Calcula a receita líquida do turno da noite, respeitando os demais filtros da página.

*Página: Operação*

```dax
OP Receita Noite =
CALCULATE ( [Receita Líquida], KEEPFILTERS ( d_turno[turno_id] = 3 ) )
```

### OP Média Receita por Faixa Horária

Calcula a receita média por hora de funcionamento, das 8h às 21h, e fornece a linha de referência do gráfico de receita por hora.

*Página: Operação*

```dax
OP Média Receita por Faixa Horária =
AVERAGEX ( ALLSELECTED ( f_vendas[hora] ), CALCULATE ( [Receita Líquida] ) )
```


## 05 Sazonalidade

### Média Mensal Sazonal

Calcula a receita média por mês considerando apenas os anos completos de 2014 a 2018, de modo que cada mês do ano entre no cálculo com o mesmo número de observações.

*Página: Sazonalidade*

```dax
Média Mensal Sazonal =
CALCULATE (
    AVERAGEX ( VALUES ( d_calendario[ano_mes] ), [Receita Líquida] ),
    KEEPFILTERS ( d_calendario[ano] >= 2014 && d_calendario[ano] <= 2018 )
)
```

### Perfil Sazonal 2014

Retorna a receita de 2014 no mês analisado, desde que esse ano esteja entre os selecionados. Compõe uma das linhas do gráfico de perfil mensal.

*Página: Sazonalidade*

```dax
Perfil Sazonal 2014 =
VAR AnosSelecionados = ALLSELECTED ( d_calendario[ano] )
RETURN
    IF (
        CONTAINS ( AnosSelecionados, d_calendario[ano], 2014 ),
        CALCULATE ( [Receita Líquida], REMOVEFILTERS ( d_calendario[ano] ), d_calendario[ano] = 2014 )
    )
```

### Perfil Sazonal 2015

Retorna a receita de 2015 no mês analisado, desde que esse ano esteja entre os selecionados. Compõe uma das linhas do gráfico de perfil mensal.

*Página: Sazonalidade*

```dax
Perfil Sazonal 2015 =
VAR AnosSelecionados = ALLSELECTED ( d_calendario[ano] )
RETURN
    IF (
        CONTAINS ( AnosSelecionados, d_calendario[ano], 2015 ),
        CALCULATE ( [Receita Líquida], REMOVEFILTERS ( d_calendario[ano] ), d_calendario[ano] = 2015 )
    )
```

### Perfil Sazonal 2016

Retorna a receita de 2016 no mês analisado, desde que esse ano esteja entre os selecionados. Compõe uma das linhas do gráfico de perfil mensal.

*Página: Sazonalidade*

```dax
Perfil Sazonal 2016 =
VAR AnosSelecionados = ALLSELECTED ( d_calendario[ano] )
RETURN
    IF (
        CONTAINS ( AnosSelecionados, d_calendario[ano], 2016 ),
        CALCULATE ( [Receita Líquida], REMOVEFILTERS ( d_calendario[ano] ), d_calendario[ano] = 2016 )
    )
```

### Perfil Sazonal 2017

Retorna a receita de 2017 no mês analisado, desde que esse ano esteja entre os selecionados. Compõe uma das linhas do gráfico de perfil mensal.

*Página: Sazonalidade*

```dax
Perfil Sazonal 2017 =
VAR AnosSelecionados = ALLSELECTED ( d_calendario[ano] )
RETURN
    IF (
        CONTAINS ( AnosSelecionados, d_calendario[ano], 2017 ),
        CALCULATE ( [Receita Líquida], REMOVEFILTERS ( d_calendario[ano] ), d_calendario[ano] = 2017 )
    )
```

### Perfil Sazonal 2018

Retorna a receita de 2018 no mês analisado, desde que esse ano esteja entre os selecionados. Compõe uma das linhas do gráfico de perfil mensal.

*Página: Sazonalidade*

```dax
Perfil Sazonal 2018 =
VAR AnosSelecionados = ALLSELECTED ( d_calendario[ano] )
RETURN
    IF (
        CONTAINS ( AnosSelecionados, d_calendario[ano], 2018 ),
        CALCULATE ( [Receita Líquida], REMOVEFILTERS ( d_calendario[ano] ), d_calendario[ano] = 2018 )
    )
```

### Perfil Média Histórica

Calcula a média, entre os anos selecionados, da receita do mês analisado. É a linha de referência do perfil sazonal.

*Página: Sazonalidade*

```dax
Perfil Média Histórica =
VAR AnosSelecionados = ALLSELECTED ( d_calendario[ano] )
RETURN
    AVERAGEX (
        AnosSelecionados,
        VAR AnoSelecionado = d_calendario[ano]
        RETURN
            CALCULATE (
                [Receita Líquida],
                REMOVEFILTERS ( d_calendario[ano] ),
                d_calendario[ano] = AnoSelecionado
            )
    )
```

### Amplitude Sazonal

Divide a receita do melhor mês pela do pior mês, com base na média mensal de 2014 a 2018. Quanto maior o resultado, mais sazonal é a categoria.

*Página: Sazonalidade*

```dax
Amplitude Sazonal =
VAR Meses =
    CALCULATETABLE (
        ADDCOLUMNS ( VALUES ( d_calendario[mes] ), "@Receita", [Média Mensal Sazonal] ),
        REMOVEFILTERS ( d_calendario[mes], d_calendario[nome_mes], d_calendario[nome_mes_abrev], d_calendario[ano_mes] )
    )
VAR MesesComDados = FILTER ( Meses, NOT ISBLANK ( [@Receita] ) && [@Receita] > 0 )
RETURN DIVIDE ( MAXX ( MesesComDados, [@Receita] ), MINX ( MesesComDados, [@Receita] ) )
```

### Maior Amplitude Sazonal

Retorna a maior amplitude sazonal entre as categorias selecionadas.

*Página: Sazonalidade*

```dax
Maior Amplitude Sazonal =
MAXX (
    ALLSELECTED ( d_produto[categoria] ),
    CALCULATE ( [Amplitude Sazonal] )
)
```


## 06 Qualidade

### Última Data de Venda

Retorna a data do último registro da base, 08/10/2019, independentemente dos filtros. A data delimita os períodos analisados e identifica meses parciais.

*Página: Visão Executiva, Mix e Rentabilidade, Metas, Operação, Sazonalidade*

```dax
Última Data de Venda =
CALCULATE ( MAX ( f_vendas[data] ), REMOVEFILTERS () )
```


## 80 Visuais › 01 Geral

### Card Receita HTML Tema

Exibe a receita líquida do período e a variação em relação ao período de comparação.

*Página: Visão Executiva*

```dax
Card Receita HTML Tema =
VAR V = [VG Receita Atual]
VAR D = [VG Receita Variação]
VAR Valor = SWITCH ( TRUE(), ISBLANK ( V ), "—", ABS ( V ) >= 1000000, "R$ " & FORMAT ( V / 1000000, "0.00", "pt-BR" ) & " mi", ABS ( V ) >= 1000, "R$ " & FORMAT ( V / 1000, "0.00", "pt-BR" ) & " mil", FORMAT ( V, "R$ #,0.00", "pt-BR" ) )
VAR Detalhe = IF ( ISBLANK ( D ),  "", IF ( D >= 0, "▲ ", "▼ " ) & FORMAT ( ABS ( D ), "0.0%", "pt-BR" ) & " vs " & [VG Rótulo Comparação] )
VAR Cor = IF ( ISBLANK ( D ), "#DEEBEF", IF ( D >= 0, "#A8E6CC", "#FFD1C9" ) )
RETURN "<div style='box-sizing:border-box;width:100%;height:160px;padding:16px 16px 12px;background:#064451;color:#FFFFFF;border:1px solid #E2EAF0;border-radius:10px;font-family:Segoe UI,Arial;text-align:center'><div style='font-size:20px;font-weight:600'>Receita líquida</div><div style='font-size:38px;font-weight:700;letter-spacing:-1px;margin:8px 0 5px'>" & Valor & "</div><div style='font-size:14px;color:#DEEBEF'>Resultado no período</div><div style='font-size:12px;font-weight:600;margin-top:6px;color:" & Cor & "'>" & Detalhe & "</div></div>"
```

### Card Lucro HTML Tema

Exibe o lucro bruto do período, com a variação e a cor correspondente à direção.

*Página: Visão Executiva*

```dax
Card Lucro HTML Tema =
VAR V = [VG Lucro Atual]
VAR D = [VG Lucro Variação]
VAR Valor = SWITCH ( TRUE(), ISBLANK ( V ), "—", ABS ( V ) >= 1000000, "R$ " & FORMAT ( V / 1000000, "0.00", "pt-BR" ) & " mi", ABS ( V ) >= 1000, "R$ " & FORMAT ( V / 1000, "0.00", "pt-BR" ) & " mil", FORMAT ( V, "R$ #,0.00", "pt-BR" ) )
VAR Detalhe = IF ( ISBLANK ( D ), "", IF ( D >= 0, "▲ ", "▼ " ) & FORMAT ( ABS ( D ), "0.0%", "pt-BR" ) & " vs " & [VG Rótulo Comparação] )
VAR Cor = IF ( ISBLANK ( D ), "#617588", [VG Lucro Cor] )
RETURN "<div style='box-sizing:border-box;width:100%;height:160px;padding:16px 16px 12px;background:#FFFFFF;color:#092F40;border:1px solid #E2EAF0;border-radius:10px;font-family:Segoe UI,Arial;text-align:center'><div style='font-size:20px;font-weight:600'>Lucro bruto</div><div style='font-size:38px;font-weight:700;letter-spacing:-1px;margin:8px 0 5px'>" & Valor & "</div><div style='font-size:14px;color:#617588'>Resultado no período</div><div style='font-size:12px;font-weight:600;margin-top:6px;color:" & Cor & "'>" & Detalhe & "</div></div>"
```

### Card Margem HTML Tema

Exibe a margem bruta do período comparada com a margem de referência dos doze meses anteriores.

*Página: Visão Executiva*

```dax
Card Margem HTML Tema =

-- Valores e meta
VAR V     = [VG Margem Atual]
VAR Meta  = [VE Meta Margem Estimada]
VAR Delta = [VE Margem vs Meta Estimada pp]

-- >>> ALTERAR AQUI: cores de status
VAR Cor =
    IF ( ISBLANK ( Delta ), "#617588", IF ( Delta >= 0, "#238C78", "#B7791F" ) )

-- Texto da nota (meta estimada + diferença em p.p.)
VAR Nota =
    IF (
        ISBLANK ( Meta ),
        "Sem histórico para estimar",
        "Meta estimada " & FORMAT ( Meta, "0.0%", "pt-BR" )
            & " · " & FORMAT ( Delta, "+0.0;-0.0;0.0", "pt-BR" ) & " p.p."
    )

-- Valor principal
VAR ValorTxt = IF ( ISBLANK ( V ), "—", FORMAT ( V, "0.0%", "pt-BR" ) )

RETURN
    "<div style='box-sizing:border-box;width:100%;height:160px;overflow:hidden;"
        -- padding: topo 14px | laterais 12px | INFERIOR 24px (respiro da borda de baixo)
        & "padding:14px 12px 24px;"
        & "display:flex;flex-direction:column;justify-content:center;align-items:center;"
        & "background:#FFFFFF;color:#092F40;border:1px solid #E2EAF0;border-radius:10px;"
        & "font-family:Segoe UI,Arial,sans-serif;text-align:center'>"
        & "<div style='font-size:18px;font-weight:600;line-height:1.2'>Margem bruta</div>"
        & "<div style='font-size:34px;font-weight:700;line-height:1.2;letter-spacing:-1px;margin:6px 0 4px'>" & ValorTxt & "</div>"
        & "<div style='font-size:13px;line-height:1.3;color:#617588'>Lucro bruto / receita líquida</div>"
        & "<div style='font-size:12px;font-weight:600;line-height:1.3;margin-top:6px;color:" & Cor & "'>" & Nota & "</div>"
    & "</div>"
```

### Card Ticket HTML Tema

Exibe o ticket médio do período, com a variação e a cor definida pela combinação de ticket, quantidade e margem.

*Página: Visão Executiva*

```dax
Card Ticket HTML Tema =
VAR V = [VG Ticket Atual]
VAR D = [VG Ticket Variação]
VAR Valor = IF ( ISBLANK ( V ), "—", FORMAT ( V, "R$ #,0.00", "pt-BR" ) )
VAR Detalhe = IF ( ISBLANK ( D ), "", IF ( D >= 0, "▲ ", "▼ " ) & FORMAT ( ABS ( D ), "0.0%", "pt-BR" ) & " vs " & [VG Rótulo Comparação] )
VAR Cor = IF ( ISBLANK ( D ), "#617588", [VG Ticket Cor] )
RETURN "<div style='box-sizing:border-box;width:100%;height:160px;padding:16px 16px 12px;background:#FFFFFF;color:#092F40;border:1px solid #E2EAF0;border-radius:10px;font-family:Segoe UI,Arial;text-align:center'><div style='font-size:20px;font-weight:600'>Ticket médio</div><div style='font-size:38px;font-weight:700;letter-spacing:-1px;margin:8px 0 5px'>" & Valor & "</div><div style='font-size:14px;color:#617588'>Receita por registro</div><div style='font-size:12px;font-weight:600;margin-top:6px;color:" & Cor & "'>" & Detalhe & "</div></div>"
```

### Card Meta HTML Tema

Exibe o atingimento da meta, com barra de progresso até 100% e a distância para a meta em pontos percentuais.

*Página: Visão Executiva*

```dax
Card Meta HTML Tema =

-- Atingimento e cor de status
VAR V = [VG Atingimento Meta]
VAR Cor = IF ( ISBLANK ( V ), "#617588", [VG Meta Cor] )

-- Largura da barra (0 a 100, ponto decimal en-US para o CSS)
VAR Progresso = FORMAT ( MIN ( 1, MAX ( 0, COALESCE ( V, 0 ) ) ) * 100, "0.0", "en-US" )

-- >>> ALTERAR AQUI: textos da nota
VAR Nota =
    IF (
        ISBLANK ( V ),
        "Sem meta válida no recorte",
        IF (
            V < 1,
            "Faltam " & FORMAT ( [VE Falta Meta pp], "0.0", "pt-BR" ) & " p.p. para a meta",
            "Meta atingida · +" & FORMAT ( ( V - 1 ) * 100, "0.0", "pt-BR" ) & " p.p."
        )
    )

-- Valor principal
VAR ValorTxt = IF ( ISBLANK ( V ), "—", FORMAT ( V, "0.0%", "pt-BR" ) )

RETURN
    "<div style='box-sizing:border-box;width:100%;height:160px;overflow:hidden;"
        -- padding: topo 14px | laterais 20px | INFERIOR 24px (respiro da borda de baixo)
        & "padding:14px 20px 24px;"
        & "display:flex;flex-direction:column;justify-content:center;"
        & "background:#FFFFFF;color:#092F40;border:1px solid #E2EAF0;border-radius:10px;"
        & "font-family:Segoe UI,Arial,sans-serif;text-align:center'>"
        & "<div style='font-size:18px;font-weight:600;line-height:1.2'>Atingimento da meta</div>"
        & "<div style='font-size:32px;font-weight:700;line-height:1.2;margin:4px 0 6px;color:" & Cor & "'>" & ValorTxt & "</div>"
        -- barra de progresso
        & "<div style='flex:0 0 auto;height:10px;border-radius:3px;overflow:hidden;background:#E9EFF1'>"
            & "<div style='height:100%;width:" & Progresso & "%;background:#238C78'></div>"
        & "</div>"
        & "<div style='display:flex;justify-content:space-between;font-size:11px;line-height:1.3;margin-top:3px;color:#617588'><span>0%</span><span>100%</span></div>"
        & "<div style='font-size:12px;font-weight:600;line-height:1.3;margin-top:5px;color:" & Cor & "'>" & Nota & "</div>"
    & "</div>"
```

### Pagamentos HTML Tema

Exibe a participação de cada forma de pagamento nos registros de venda.

*Página: Visão Executiva*

```dax
Pagamentos HTML Tema =
VAR Nome = SELECTEDVALUE ( f_vendas[forma_pagamento] )
VAR P = [VE Participação Registros Pagamento]
VAR W = FORMAT ( P * 100, "0.0", "en-US" )
VAR V = [Receita Líquida]
RETURN IF ( NOT ISBLANK ( [Qtd Vendas] ), "<div style='display:flex;align-items:center;gap:12px;height:39px;font-family:Segoe UI,Arial;color:#173D4B;font-size:15px;box-sizing:border-box;cursor:pointer'><div style='width:150px;flex-shrink:0'>" & Nome & "</div><div style='flex:1;min-width:35px;height:23px;background:#EDF2F5;border-radius:2px'><div style='width:" & W & "%;height:100%;background:linear-gradient(90deg,#238C78,#309C89);border-radius:2px'></div></div><div style='width:65px;text-align:right;flex-shrink:0;font-weight:600'>" & FORMAT ( P, "0.0%", "pt-BR" ) & "</div><div style='width:120px;text-align:right;flex-shrink:0'>R$ " & FORMAT ( V / 1000, "#,0", "pt-BR" ) & " mil</div><div style='width:74px;text-align:right;flex-shrink:0;color:#617588'>" & FORMAT ( [Qtd Vendas] / 1000, "0.0", "pt-BR" ) & " mil</div></div>" )
```

### Grupos Home HTML Tema

Exibe os grupos terapêuticos com receita e margem, destacando os que estão acima ou abaixo da margem média.

*Página: Visão Executiva*

```dax
Grupos Home HTML Tema =
VAR Nome = SELECTEDVALUE ( d_produto[grupo_terapeutico] )
VAR V = [Receita Líquida]
VAR MaxR = MAXX ( ALLSELECTED ( d_produto[grupo_terapeutico] ), CALCULATE ( [Receita Líquida] ) )
VAR M = [Margem %]
VAR Cor = IF ( M >= [Margem Média da Farmácia %], "#238C78", "#B7791F" )
VAR W = FORMAT ( DIVIDE ( V, MaxR ) * 100, "0.0", "en-US" )
RETURN IF ( NOT ISBLANK ( V ), "<div style='display:flex;align-items:center;gap:12px;height:49px;font-family:Segoe UI,Arial;color:#173D4B;font-size:16px;box-sizing:border-box;cursor:pointer'><div style='width:185px;flex-shrink:0;text-align:right'>" & Nome & "</div><div style='flex:1;min-width:40px;height:27px;background:#EDF2F5;border-radius:2px'><div style='width:" & W & "%;height:100%;background:linear-gradient(90deg,#238C78,#309C89);border-radius:2px'></div></div><div style='width:130px;flex-shrink:0'>R$ " & FORMAT ( V / 1000, "#,0", "pt-BR" ) & " mil</div><div style='width:90px;flex-shrink:0;text-align:center;border-radius:6px;padding:7px 0;background:#EDF2F5;color:" & Cor & ";font-weight:600'>" & FORMAT ( M, "0.0%", "pt-BR" ) & "</div></div>" )
```

### Card Quantidade HTML Tema

Exibe a quantidade vendida no período e a variação em relação ao período de comparação.

*Página: Visão Executiva*

```dax
Card Quantidade HTML Tema =
VAR V = [VG Quantidade Atual]
VAR D = [VG Quantidade Variação]
VAR Valor = IF ( ISBLANK ( V ), "—", IF ( ABS ( V ) >= 1000, FORMAT ( V / 1000, "0.00", "pt-BR" ) & " mil", FORMAT ( V, "#,0.##", "pt-BR" ) ) )
VAR Detalhe = IF ( ISBLANK ( D ), "", IF ( D >= 0, "▲ ", "▼ " ) & FORMAT ( ABS ( D ), "0.0%", "pt-BR" ) & " vs " & [VG Rótulo Comparação] )
VAR Cor = IF ( ISBLANK ( D ), "#617588", [VG Quantidade Cor] )
RETURN "<div style='box-sizing:border-box;width:100%;height:160px;padding:16px 16px 12px;background:#FFFFFF;color:#092F40;border:1px solid #E2EAF0;border-radius:10px;font-family:Segoe UI,Arial;text-align:center'><div style='font-size:20px;font-weight:600'>Quantidade vendida</div><div style='font-size:38px;font-weight:700;letter-spacing:-1px;margin:8px 0 5px'>" & Valor & "</div><div style='font-size:14px;color:#617588'>Quantidade registrada</div><div style='font-size:12px;font-weight:600;margin-top:6px;color:" & Cor & "'>" & Detalhe & "</div></div>"
```


## 80 Visuais › 02 Mix

### Categorias HTML Tema

Exibe as categorias com receita, lucro, margem e diferença para a média, agrupadas por grupo terapêutico.

*Página: Mix e Rentabilidade*

```dax
Categorias HTML Tema =

-- ===== >>> ALTERAR AQUI: colunas, espaçamentos, fontes e textos =====
VAR _Cols = "minmax(0,1.5fr) minmax(0,2.3fr) minmax(0,1.1fr) minmax(0,.8fr) minmax(0,.9fr)"  -- Categoria | Barras | Receita | Margem | Δ média
VAR _GapCols = "16px"
VAR _FonteCat = "15px"
VAR _FonteGrupo = "11px"
VAR _FonteValor = "15px"
VAR _FonteDelta = "13px"
VAR _FonteCab = "13px"
VAR _CorPos = "#008579"
VAR _CorNeg = "#C57B0B"
VAR _TxtTitulo = "Categorias terapêuticas"
VAR _TxtSubtitulo = "Receita, lucro bruto e margem por categoria"

-- ===== Base por categoria =====
VAR Dados =
    ADDCOLUMNS (
        VALUES ( d_produto[categoria] ),
        "@R", [Receita Líquida],
        "@L", [Lucro],
        "@M", [Margem %],
        "@D", [Margem vs Média (p.p.)],
        "@G", CALCULATE ( SELECTEDVALUE ( d_produto[grupo_terapeutico] ) )
    )
VAR MaxR = MAXX ( Dados, [@R] )

-- ===== Linhas (cada linha ocupa a mesma fração da altura disponível) =====
VAR Corpo =
    CONCATENATEX (
        Dados,
        VAR Cor = IF ( [@D] < 0, _CorNeg, _CorPos )
        VAR W = FORMAT ( DIVIDE ( [@R], MaxR ) * 100, "0.0", "en-US" )
        VAR WL = FORMAT ( DIVIDE ( [@L], MaxR ) * 100, "0.0", "en-US" )
        RETURN
            "<div style='flex:1 1 0;min-height:0;max-height:48px;display:grid;grid-template-columns:" & _Cols & ";column-gap:" & _GapCols & ";align-items:center;border-bottom:1px solid #E8EEF2;box-sizing:border-box'>"
                -- Categoria + grupo terapêutico
                & "<div style='min-width:0'>"
                    & "<div style='font-size:" & _FonteCat & ";font-weight:750;line-height:18px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis'>" & d_produto[categoria] & "</div>"
                    & "<div style='font-size:" & _FonteGrupo & ";line-height:12px;font-weight:400;color:#667B8E;white-space:nowrap;overflow:hidden;text-overflow:ellipsis'>" & COALESCE ( [@G], "" ) & "</div>"
                & "</div>"
                -- Barras: receita (clara) e lucro (escura), escala pelo maior valor
                & "<div style='min-width:0'>"
                    & "<div style='height:9px;width:" & W & "%;background:#A2D7D5;border-radius:2px'></div>"
                    & "<div style='height:9px;margin-top:3px;width:" & WL & "%;background:#007A80;border-radius:2px'></div>"
                & "</div>"
                -- Valores numéricos alinhados à direita
                & "<div style='font-size:" & _FonteValor & ";text-align:right;white-space:nowrap'>R$ " & FORMAT ( [@R] / 1000, "#,0", "pt-BR" ) & " mil</div>"
                & "<div style='font-size:" & _FonteValor & ";font-weight:600;text-align:right;color:" & Cor & "'>" & FORMAT ( [@M], "0.0%", "pt-BR" ) & "</div>"
                & "<div style='font-size:" & _FonteDelta & ";font-weight:600;text-align:right;white-space:nowrap;color:" & Cor & "'>" & FORMAT ( [@D], "+0.0;-0.0;0.0", "pt-BR" ) & " p.p.</div>"
            & "</div>",
        "",
        [@R], DESC
    )

-- ===== Cabeçalho (mesma grade das linhas) =====
VAR Cabecalho =
    "<div style='display:grid;grid-template-columns:" & _Cols & ";column-gap:" & _GapCols & ";font-weight:600;font-size:" & _FonteCab & ";line-height:22px;color:#4F5864;border-bottom:1px solid #DCE5EB'>"
        & "<div>Categoria</div><div>Receita e lucro</div><div style='text-align:right'>Receita</div><div style='text-align:right'>Margem</div><div style='text-align:right'>Δ média</div>"
    & "</div>"

-- ===== Legenda =====
VAR Legenda =
    "<div style='font-size:12px;line-height:18px;color:#667B8E;padding-top:4px'>"
        & "<span style='color:#A2D7D5'>●</span> Receita &nbsp;&nbsp; <span style='color:#007A80'>●</span> Lucro bruto &nbsp;&nbsp; <span style='color:" & _CorNeg & "'>●</span> Δ em relação à margem média"
    & "</div>"

RETURN
    "<div style='display:flex;flex-direction:column;font-family:Segoe UI,Arial,sans-serif;color:#0B3A44;background:#FFFFFF;border:1px solid #E2EAF0;border-radius:9px;box-sizing:border-box;width:100%;height:396px;overflow:hidden;padding:10px 16px 8px'>"
        & "<div style='font-size:24px;font-weight:600;line-height:28px'>" & _TxtTitulo & "</div>"
        & "<div style='font-size:14px;color:#667B8E;line-height:18px;margin-bottom:4px'>" & _TxtSubtitulo & "</div>"
        & Cabecalho
        & IF (
            ISBLANK ( [Receita Líquida] ),
            "<div style='padding:20px'>Sem dados neste recorte.</div>",
            "<div style='flex:1 1 auto;min-height:0;display:flex;flex-direction:column;overflow:hidden'>" & Corpo & "</div>"
        )
        & Legenda
    & "</div>"
```

### Prescricao HTML Tema

Compara os medicamentos com e sem exigência de receita em receita, lucro e margem, e apresenta o ponto de atenção da página.

*Página: Mix e Rentabilidade*

```dax
Prescricao HTML Tema =

-- ===== Bases =====
VAR Rec = [Receita Líquida]
VAR Luc = [Lucro]
VAR Rx = CALCULATE ( [Receita Líquida], KEEPFILTERS ( d_produto[exige_receita] = 1 ) )
VAR RxLuc = CALCULATE ( [Lucro], KEEPFILTERS ( d_produto[exige_receita] = 1 ) )
VAR Pr = COALESCE ( DIVIDE ( Rx, Rec ), 0 )      -- % da receita que exige receita
VAR Pl = COALESCE ( DIVIDE ( RxLuc, Luc ), 0 )   -- % do lucro que exige receita
VAR MargemLivre = CALCULATE ( [Margem %], KEEPFILTERS ( d_produto[exige_receita] = 0 ) )
VAR MargemRx = CALCULATE ( [Margem %], KEEPFILTERS ( d_produto[exige_receita] = 1 ) )

-- ===== >>> ALTERAR AQUI: cores, textos e espaçamentos =====
VAR CorLivre = "#008579"
VAR CorRx = "#FA968B"
VAR _TxtTitulo = "Venda livre vs. prescrição"
VAR _TxtSubtitulo = "Participação nas vendas e rentabilidade por tipo de prescrição"
VAR _TxtBarraReceita = "Participação na receita"
VAR _TxtBarraLucro = "Participação no lucro bruto"
VAR _TxtLegLivre = "Venda livre"
VAR _TxtLegRx = "Com receita"
VAR _TxtMargemLivre = "Margem venda livre"
VAR _TxtMargemRx = "Margem com receita"
VAR _TxtAlerta = "Ponto de atenção"
VAR _TxtNota = "Classificação conforme cadastro dos produtos."
VAR _Gap = "10px"        -- espaço entre os blocos do card
VAR _GapBarra = "4px"    -- espaço entre rótulo e barra

-- ===== Barras (mesmo HTML para receita e lucro) =====
VAR BarraReceita =
    "<div style='display:flex;height:30px;overflow:hidden;border-radius:5px;color:white;font-size:22px;font-weight:600;text-align:center;line-height:30px'>"
        & "<div style='background:" & CorLivre & ";width:" & FORMAT ( ( 1 - Pr ) * 100, "0.0", "en-US" ) & "%'>" & FORMAT ( 1 - Pr, "0.0%", "pt-BR" ) & "</div>"
        & "<div style='background:" & CorRx & ";width:" & FORMAT ( Pr * 100, "0.0", "en-US" ) & "%'>" & FORMAT ( Pr, "0.0%", "pt-BR" ) & "</div>"
    & "</div>"
VAR BarraLucro =
    "<div style='display:flex;height:30px;overflow:hidden;border-radius:5px;color:white;font-size:22px;font-weight:600;text-align:center;line-height:30px'>"
        & "<div style='background:" & CorLivre & ";width:" & FORMAT ( ( 1 - Pl ) * 100, "0.0", "en-US" ) & "%'>" & FORMAT ( 1 - Pl, "0.0%", "pt-BR" ) & "</div>"
        & "<div style='background:" & CorRx & ";width:" & FORMAT ( Pl * 100, "0.0", "en-US" ) & "%'>" & FORMAT ( Pl, "0.0%", "pt-BR" ) & "</div>"
    & "</div>"

-- ===== Legenda (à direita do primeiro título) =====
VAR Legenda =
    "<div style='font-size:12px;line-height:20px;white-space:nowrap'>"
        & "<span style='color:" & CorLivre & "'>■</span> " & _TxtLegLivre
        & " &nbsp;&nbsp; <span style='color:" & CorRx & "'>■</span> " & _TxtLegRx
    & "</div>"

-- ===== Bloco único: legenda + título + barra receita + título + barra lucro =====
VAR BlocoBarras =
    "<div style='display:flex;flex-direction:column;gap:" & _Gap & "'>"
        & "<div style='display:flex;flex-direction:column;gap:" & _GapBarra & "'>"
            & "<div style='display:flex;align-items:center;justify-content:space-between;gap:10px'>"
                & "<div style='font-size:16px;line-height:22px'>" & _TxtBarraReceita & "</div>" & Legenda
            & "</div>"
            & BarraReceita
        & "</div>"
        & "<div style='display:flex;flex-direction:column;gap:" & _GapBarra & "'>"
            & "<div style='font-size:16px;line-height:22px'>" & _TxtBarraLucro & "</div>"
            & BarraLucro
        & "</div>"
    & "</div>"

-- ===== Cards de margem =====
VAR BlocoMargens =
    "<div style='display:flex;gap:14px'>"
        & "<div style='background:#EDF7F7;border-radius:7px;padding:8px 14px;flex:1;font-size:14px;line-height:18px'>" & _TxtMargemLivre
            & "<div style='font-size:32px;line-height:36px;color:#007A80;font-weight:700'>" & FORMAT ( MargemLivre, "0.0%", "pt-BR" ) & "</div></div>"
        & "<div style='background:#FFF0EE;border-radius:7px;padding:8px 14px;flex:1;font-size:14px;line-height:18px'>" & _TxtMargemRx
            & "<div style='font-size:32px;line-height:36px;color:#DC3A39;font-weight:700'>" & FORMAT ( MargemRx, "0.0%", "pt-BR" ) & "</div></div>"
    & "</div>"

-- ===== Alerta =====
VAR BlocoAlerta =
    "<div style='display:flex;gap:12px;align-items:center;background:#FFF8EA;border:1px solid #ECB451;border-radius:7px;padding:7px 12px'>"
        & "<div style='font-size:27px;line-height:1;color:#DC9717;font-weight:700'>!</div>"
        & "<div><div style='font-size:16px;line-height:20px;font-weight:700;color:#875008'>" & _TxtAlerta & "</div>"
        & "<div style='font-size:14px;line-height:18px;color:#4F5864'>" & [MX Ponto de Atenção] & "</div></div>"
    & "</div>"

-- ===== Corpo: coluna flex que ocupa o espaço restante e distribui os blocos =====
VAR Corpo =
    "<div style='font-size:14px;color:#667B8E;line-height:18px;margin-top:2px'>" & _TxtSubtitulo & "</div>"
        & "<div style='flex:1 1 auto;min-height:0;display:flex;flex-direction:column;justify-content:space-between;gap:" & _Gap & ";margin-top:" & _Gap & "'>"
            & BlocoBarras & BlocoMargens & BlocoAlerta
            & "<div style='font-size:11px;color:#667B8E;line-height:14px'>" & _TxtNota & "</div>"
        & "</div>"

RETURN
    "<div style='display:flex;flex-direction:column;font-family:Segoe UI,Arial,sans-serif;color:#0B3A44;background:#FFFFFF;border:1px solid #E2EAF0;border-radius:9px;box-sizing:border-box;width:100%;height:396px;overflow:hidden;padding:12px 16px 14px'>"
        & "<div style='font-size:24px;font-weight:600;line-height:27px'>" & _TxtTitulo & "</div>"
        & IF ( ISBLANK ( Rec ), "<div style='padding:20px'>Sem dados neste recorte.</div>", Corpo )
    & "</div>"
```

### MX Card Receita HTML

Exibe a receita do recorte na página Mix e Rentabilidade.

*Página: Mix e Rentabilidade*

```dax
MX Card Receita HTML =
VAR V = [Receita Líquida]
VAR Valor = IF ( ISBLANK ( V ), "—", IF ( ABS ( V ) >= 1000000, "R$ " & FORMAT ( V / 1000000,"0.00","pt-BR" ) & " mi", "R$ " & FORMAT ( V / 1000,"0.00","pt-BR" ) & " mil" ) )
RETURN "<div style='display:flex;align-items:center;gap:20px;box-sizing:border-box;width:100%;height:78px;padding:10px 20px;background:#064451;color:#FFFFFF;border:1px solid #E2EAF0;border-radius:9px;font-family:Segoe UI,Arial'><div style='display:flex;align-items:center;justify-content:center;width:52px;height:52px;flex-shrink:0;border-radius:50%;background:#0B6872;color:#FFFFFF'><svg width='26' height='26' viewBox='0 0 24 24' fill='currentColor'><rect x='3' y='12' width='4' height='9'/><rect x='10' y='7' width='4' height='14'/><rect x='17' y='2' width='4' height='19'/></svg></div><div style='font-size:18px;font-weight:600'>Receita líquida &nbsp; │ &nbsp; <span style='font-size:36px'>" & Valor & "</span></div></div>"
```

### MX Card Lucro HTML

Exibe o lucro bruto do recorte na página Mix e Rentabilidade.

*Página: Mix e Rentabilidade*

```dax
MX Card Lucro HTML =
VAR V = [Lucro]
VAR Valor = IF ( ISBLANK ( V ), "—", IF ( ABS ( V ) >= 1000000, "R$ " & FORMAT ( V / 1000000,"0.00","pt-BR" ) & " mi", "R$ " & FORMAT ( V / 1000,"0.00","pt-BR" ) & " mil" ) )
RETURN "<div style='display:flex;align-items:center;gap:20px;box-sizing:border-box;width:100%;height:78px;padding:10px 20px;background:#FFFFFF;color:#0B3A44;border:1px solid #E2EAF0;border-radius:9px;font-family:Segoe UI,Arial'><div style='display:flex;align-items:center;justify-content:center;width:52px;height:52px;flex-shrink:0;border-radius:50%;background:#D8F0EF;color:#008579'><svg width='28' height='28' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'><ellipse cx='12' cy='6' rx='8' ry='3'/><path d='M4 6v6c0 4 16 4 16 0V6M4 12v6c0 4 16 4 16 0M12 4v4M12 10v4M12 16v4'/></svg></div><div><div style='font-size:17px;font-weight:600'>Lucro bruto</div><div style='font-size:30px;font-weight:700;line-height:40px'>" & Valor & "</div></div></div>"
```

### MX Card Margem HTML

Exibe a margem média do recorte na página Mix e Rentabilidade.

*Página: Mix e Rentabilidade*

```dax
MX Card Margem HTML =
VAR V = [Margem %]
VAR Valor = IF ( ISBLANK ( V ), "—", FORMAT ( V, "0.0%", "pt-BR" ) )
RETURN "<div style='display:flex;align-items:center;gap:20px;box-sizing:border-box;width:100%;height:78px;padding:10px 20px;background:#FFFFFF;color:#0B3A44;border:1px solid #E2EAF0;border-radius:9px;font-family:Segoe UI,Arial'><div style='display:flex;align-items:center;justify-content:center;width:52px;height:52px;flex-shrink:0;border-radius:50%;background:#D8F0EF;color:#008579'><span style='font-size:32px;font-weight:700'>%</span></div><div><div style='font-size:17px;font-weight:600'>Margem média</div><div style='font-size:30px;font-weight:700;line-height:40px'>" & Valor & "</div></div></div>"
```


## 80 Visuais › 03 Metas

### Meta Resumo 0 HTML

Exibe o atingimento acumulado da meta.

*Página: Metas*

```dax
Meta Resumo 0 HTML =
VAR V = [% Atingimento Meta (meses com meta)]
VAR W = FORMAT ( MIN ( 1, MAX ( 0, COALESCE ( V, 0 ) ) ) * 100, "0.0", "en-US" )
VAR Nota = IF ( ISBLANK ( V ), "Sem meta positiva no período", IF ( V < 1, "Faltam " & FORMAT ( ( 1 - V ) * 100, "0.0", "pt-BR" ) & " p.p. para a meta", "Meta atingida · +" & FORMAT ( ( V - 1 ) * 100, "0.0", "pt-BR" ) & " p.p." ) )
RETURN "<div style='font-family:Segoe UI,Arial;box-sizing:border-box;width:100%;height:145px;padding:14px 22px;border-radius:9px;background:#064451;color:#FFFFFF'><div style='font-size:20px;font-weight:600;line-height:25px'>Atingimento acumulado</div><div style='font-size:40px;font-weight:700;line-height:46px'>" & IF ( ISBLANK ( V ), "—", FORMAT ( V,"0.0%","pt-BR" ) ) & "</div><div style='height:10px;border-radius:4px;background:#EBF3F4;overflow:hidden;margin-top:5px'><div style='height:100%;background:#20A1A5;width:" & W & "%'></div></div><div style='display:flex;justify-content:space-between;font-size:11px;line-height:15px'><span>0%</span><span>100%</span></div><div style='font-size:14px;font-weight:600;color:#FFCF70;line-height:20px'>" & Nota & "</div></div>"
```

### Meta Resumo 1 HTML

Exibe o número de meses em que a meta foi atingida.

*Página: Metas*

```dax
Meta Resumo 1 HTML =
VAR B = [Meses com Meta Batida]
VAR N = [Meses com Meta]
VAR P = DIVIDE ( B, N )
RETURN "<div style='display:flex;align-items:center;gap:20px;font-family:Segoe UI,Arial;box-sizing:border-box;width:100%;height:145px;padding:20px;border-radius:9px;background:#FFFFFF;border:1px solid #E2EAF0;color:#0B3A44'><div style='display:flex;align-items:center;justify-content:center;width:58px;height:58px;border-radius:50%;background:#DDF1F0;color:#00838A;flex-shrink:0'><svg width='31' height='31' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2'><rect x='3' y='5' width='18' height='16' rx='1'/><path d='M7 2v6M17 2v6M3 10h18'/></svg></div><div><div style='font-size:19px;font-weight:600;line-height:25px'>Meses com meta atingida</div><div style='font-size:38px;font-weight:700;line-height:49px'>" & FORMAT ( B,"0","pt-BR" ) & " de " & FORMAT ( N,"0","pt-BR" ) & "</div><div style='font-size:15px;color:#667B8E;line-height:22px'>" & IF ( N > 0, FORMAT ( P,"0.0%","pt-BR" ) & " dos meses com meta positiva", "Sem meta positiva no período" ) & "</div></div></div>"
```

### Meta Resumo 2 HTML

Exibe o desvio acumulado de receita em relação à meta.

*Página: Metas*

```dax
Meta Resumo 2 HTML =
VAR V = [Gap Receita Comparável]
VAR Cor = IF ( ISBLANK ( V ), "#667B8E", IF ( V < 0, "#C57B0B", "#008579" ) )
VAR Valor = IF ( ISBLANK ( V ), "—", IF ( V < 0, "−R$ ", "R$ " ) & FORMAT ( ABS ( V ),"#,0","pt-BR" ) )
RETURN "<div style='display:flex;align-items:center;gap:18px;font-family:Segoe UI,Arial;box-sizing:border-box;width:100%;height:145px;padding:16px 20px;border-radius:9px;background:#FFFFFF;border:1px solid #E2EAF0;color:#0B3A44'><div style='display:flex;align-items:center;justify-content:center;width:58px;height:58px;border-radius:50%;background:#DDF1F0;color:#00838A;flex-shrink:0'><svg width='30' height='30' viewBox='0 0 24 24' fill='currentColor'><rect x='3' y='12' width='4' height='9'/><rect x='10' y='7' width='4' height='14'/><rect x='17' y='2' width='4' height='19'/></svg></div><div><div style='font-size:19px;font-weight:600;line-height:25px'>Desvio acumulado de receita</div><div style='font-size:36px;font-weight:700;line-height:46px;color:" & Cor & "'>" & Valor & "</div><div style='font-size:14px;line-height:21px;color:#667B8E'>" & IF ( ISBLANK ( V ), "Sem meta positiva no período", IF ( V < 0,"Receita comparável abaixo da meta","Receita comparável na meta ou acima" ) ) & "</div><div style='font-size:11px;color:#667B8E;line-height:17px'>Indicadores calculados somente para meses com meta positiva.</div></div></div>"
```

### MT Legenda Mapa HTML

Exibe a legenda de cores do mapa de metas.

*Página: Metas*

```dax
MT Legenda Mapa HTML =
VAR Ano = MAXX ( FILTER ( VALUES ( d_calendario[ano] ), CALCULATE ( [Receita Líquida] ) > 0 ), d_calendario[ano] )
VAR Dados = ADDCOLUMNS ( FILTER ( SUMMARIZE ( d_calendario, d_calendario[ano], d_calendario[mes], d_calendario[nome_mes_abrev] ), d_calendario[ano] = Ano ), "@A", [% Atingimento Meta (meses com meta)] )
VAR Bons = FILTER ( Dados, NOT ISBLANK ( [@A] ) && [@A] >= 1 )
VAR N = COUNTROWS ( Bons )
VAR Lista = CONCATENATEX ( Bons, LOWER ( d_calendario[nome_mes_abrev] ), " e ", d_calendario[mes], ASC )
VAR Nota = IF ( ISBLANK ( Ano ), "Sem vendas no recorte.", FORMAT ( Ano,"0" ) & ": " & IF ( N = 0,"nenhum mês atingiu a meta.", IF ( N <= 3,"meta atingida em " & Lista & ".",FORMAT ( N,"0" ) & " meses com meta atingida." ) ) )
RETURN "<div style='display:flex;align-items:center;gap:24px;font-family:Segoe UI,Arial;font-size:14px;line-height:28px;color:#526B80;white-space:nowrap'><div><span style='display:inline-block;width:22px;height:22px;vertical-align:middle;border-radius:5px;background:#0D7C7D'></span> &nbsp; <b>≥ 100%</b> Meta atingida</div><div><span style='display:inline-block;width:22px;height:22px;vertical-align:middle;border-radius:5px;background:#F8DEA0'></span> &nbsp; <b>95% a &lt;100%</b> Próximo da meta</div><div><span style='display:inline-block;width:22px;height:22px;vertical-align:middle;border-radius:5px;background:#F1A59B'></span> &nbsp; <b>&lt;95%</b> Abaixo da meta</div><div><span style='display:inline-block;width:22px;height:22px;vertical-align:middle;border-radius:5px;background:#E8EFF1'></span> &nbsp; Sem meta</div><div style='border-left:1px solid #D2DFE6;padding-left:24px;font-weight:600;color:#0B3A44'>" & Nota & "</div></div>"
```

### MT Rodapé Totais HTML

Exibe, no rodapé do mapa de metas, o total, o realizado comparável, a meta, o atingimento e o desvio dos meses exibidos.

*Página: Metas*

```dax
MT Rodapé Totais HTML =
VAR ReceitaTotal = CALCULATE ( [MT Total], 'MT Bloco'[Bloco] = "RECEITA" )
VAR ReceitaComparavel = CALCULATE ( [MT Comparável], 'MT Bloco'[Bloco] = "RECEITA" )
VAR ReceitaMeta = CALCULATE ( [MT Meta], 'MT Bloco'[Bloco] = "RECEITA" )
VAR ReceitaAtingimento = CALCULATE ( [MT Atingimento], 'MT Bloco'[Bloco] = "RECEITA" )
VAR ReceitaDesvio = CALCULATE ( [MT Desvio], 'MT Bloco'[Bloco] = "RECEITA" )
VAR ReceitaFundo = CALCULATE ( [MT Fundo Atingimento], 'MT Bloco'[Bloco] = "RECEITA" )
VAR ReceitaCor = CALCULATE ( [MT Cor Desvio], 'MT Bloco'[Bloco] = "RECEITA" )
VAR QuantidadeTotal = CALCULATE ( [MT Total], 'MT Bloco'[Bloco] = "QUANTIDADE" )
VAR QuantidadeComparavel = CALCULATE ( [MT Comparável], 'MT Bloco'[Bloco] = "QUANTIDADE" )
VAR QuantidadeMeta = CALCULATE ( [MT Meta], 'MT Bloco'[Bloco] = "QUANTIDADE" )
VAR QuantidadeAtingimento = CALCULATE ( [MT Atingimento], 'MT Bloco'[Bloco] = "QUANTIDADE" )
VAR QuantidadeDesvio = CALCULATE ( [MT Desvio], 'MT Bloco'[Bloco] = "QUANTIDADE" )
VAR QuantidadeFundo = CALCULATE ( [MT Fundo Atingimento], 'MT Bloco'[Bloco] = "QUANTIDADE" )
VAR QuantidadeCor = CALCULATE ( [MT Cor Desvio], 'MT Bloco'[Bloco] = "QUANTIDADE" )
RETURN "<div style='display:grid;grid-template-columns:114px 160px 170px 155px 125px 165px 160px 170px 155px 125px 165px;align-items:center;height:36px;width:100%;box-sizing:border-box;background:#E2F2F3;color:#064451;border-radius:5px;font-family:Segoe UI,Arial;font-size:15px;font-weight:700'><div style='padding-left:6px'>Total filtrado</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;'>" & IF ( ISBLANK ( ReceitaTotal ), "—", FORMAT ( ReceitaTotal, "R$ #,0.00", "pt-BR" ) ) & "</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;'>" & IF ( ISBLANK ( ReceitaComparavel ), "—", FORMAT ( ReceitaComparavel, "R$ #,0.00", "pt-BR" ) ) & "</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;'>" & IF ( ISBLANK ( ReceitaMeta ), "—", FORMAT ( ReceitaMeta, "R$ #,0.00", "pt-BR" ) ) & "</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;border-radius:5px;background:" & ReceitaFundo & ";'>" & IF ( ISBLANK ( ReceitaAtingimento ), "—", FORMAT ( ReceitaAtingimento, "0.0%", "pt-BR" ) ) & "</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;color:" & ReceitaCor & ";'>" & IF ( ISBLANK ( ReceitaDesvio ), "—", FORMAT ( ReceitaDesvio, "+R$ #,0.00;-R$ #,0.00;R$ 0.00", "pt-BR" ) ) & "</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;'>" & IF ( ISBLANK ( QuantidadeTotal ), "—", FORMAT ( QuantidadeTotal, "#,0.00", "pt-BR" ) ) & "</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;'>" & IF ( ISBLANK ( QuantidadeComparavel ), "—", FORMAT ( QuantidadeComparavel, "#,0.00", "pt-BR" ) ) & "</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;'>" & IF ( ISBLANK ( QuantidadeMeta ), "—", FORMAT ( QuantidadeMeta, "#,0", "pt-BR" ) ) & "</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;border-radius:5px;background:" & QuantidadeFundo & ";'>" & IF ( ISBLANK ( QuantidadeAtingimento ), "—", FORMAT ( QuantidadeAtingimento, "0.0%", "pt-BR" ) ) & "</div>" & "<div style='text-align:right;box-sizing:border-box;padding-right:6px;color:" & QuantidadeCor & ";'>" & IF ( ISBLANK ( QuantidadeDesvio ), "—", FORMAT ( QuantidadeDesvio, "+#,0.00;-#,0.00;0.00", "pt-BR" ) ) & "</div>" & "</div>"
```


## 80 Visuais › 04 Operação

### Turno Manhã HTML Tema

Exibe receita, registros, ticket, desconto e margem do turno da manhã.

*Página: Operação*

```dax
Turno Manhã HTML Tema =
VAR R = CALCULATE ( [Receita Líquida], KEEPFILTERS ( d_turno[turno_id] = 1 ) )
VAR Q = CALCULATE ( [Qtd Vendas], KEEPFILTERS ( d_turno[turno_id] = 1 ) )
VAR T = DIVIDE ( R, Q )
VAR D = CALCULATE ( [Desconto % s/ Receita Bruta], KEEPFILTERS ( d_turno[turno_id] = 1 ) )
VAR M = CALCULATE ( [Margem %], KEEPFILTERS ( d_turno[turno_id] = 1 ) )
VAR H = CALCULATE ( SELECTEDVALUE ( d_turno[faixa_horaria] ), d_turno[turno_id] = 1 )
VAR Comparacao = ADDCOLUMNS ( ALLSELECTED ( d_turno ), "@R", [Receita Líquida], "@T", [Ticket Médio], "@M", [Margem %] )
VAR MaiorR = MAXX ( Comparacao, [@R] )
VAR MaiorT = MAXX ( Comparacao, [@T] )
VAR MaiorM = MAXX ( Comparacao, [@M] )
VAR Nota = IF ( NOT ISBLANK ( R ), IF ( T = MaiorT && M = MaiorM, "★ Maior ticket e margem", IF ( R = MaiorR, "★ Maior receita", IF ( T = MaiorT, "★ Maior ticket", IF ( M = MaiorM, "★ Maior margem", IF ( COUNTROWS ( FILTER ( Comparacao, [@R] > 0 ) ) = 3 && R > MINX ( Comparacao, [@R] ) && R < MaiorR, "Receita intermediária", "" ) ) ) ) ) )
RETURN "<div style='font-family:Segoe UI,Arial;color:#0B3A44;box-sizing:border-box;width:100%;height:184px;background:white;border:1px solid #E2EAF0;border-radius:9px;overflow:hidden'><div style='background:#D5EFEF;display:flex;justify-content:space-between;align-items:center;padding:8px 20px;font-size:23px;font-weight:700;line-height:27px'>Manhã<span style='font-size:16px;font-weight:400'>" & H & "</span></div><div style='padding:6px 20px'><div style='display:flex;justify-content:space-between;align-items:center'><span style='font-size:36px;font-weight:700;line-height:43px'>" & IF ( ISBLANK ( R ), "—", "R$ " & FORMAT ( R,"#,0","pt-BR" ) ) & "</span><span style='font-size:12px;font-weight:600;background:#EDF6F6;border-radius:15px;padding:5px 8px;color:#006C72'>" & Nota & "</span></div><div style='font-size:14px;line-height:21px;color:#526B80'>" & IF ( ISBLANK ( Q ), "Sem vendas neste recorte", FORMAT ( Q,"#,0","pt-BR" ) & " registros de venda" ) & "</div><div style='display:grid;grid-template-columns:1fr 1fr 1fr;border-top:1px solid #E2EAF0;margin-top:3px;padding-top:7px;font-size:13px;line-height:18px'><div>Ticket por registro<div style='font-size:23px;font-weight:700;line-height:27px'>" & IF ( ISBLANK ( T ), "—", "R$ " & FORMAT ( T,"0.00","pt-BR" ) ) & "</div></div><div style='border-left:1px solid #E2EAF0;padding-left:18px'>Desconto<div style='font-size:23px;font-weight:700;line-height:27px'>" & FORMAT ( D,"0.0%","pt-BR" ) & "</div></div><div style='border-left:1px solid #E2EAF0;padding-left:18px'>Margem<div style='font-size:23px;font-weight:700;line-height:27px'>" & FORMAT ( M,"0.0%","pt-BR" ) & "</div></div></div></div></div>"
```

### Turno Tarde HTML Tema

Exibe receita, registros, ticket, desconto e margem do turno da tarde.

*Página: Operação*

```dax
Turno Tarde HTML Tema =
VAR R = CALCULATE ( [Receita Líquida], KEEPFILTERS ( d_turno[turno_id] = 2 ) )
VAR Q = CALCULATE ( [Qtd Vendas], KEEPFILTERS ( d_turno[turno_id] = 2 ) )
VAR T = DIVIDE ( R, Q )
VAR D = CALCULATE ( [Desconto % s/ Receita Bruta], KEEPFILTERS ( d_turno[turno_id] = 2 ) )
VAR M = CALCULATE ( [Margem %], KEEPFILTERS ( d_turno[turno_id] = 2 ) )
VAR H = CALCULATE ( SELECTEDVALUE ( d_turno[faixa_horaria] ), d_turno[turno_id] = 2 )
VAR Comparacao = ADDCOLUMNS ( ALLSELECTED ( d_turno ), "@R", [Receita Líquida], "@T", [Ticket Médio], "@M", [Margem %] )
VAR MaiorR = MAXX ( Comparacao, [@R] )
VAR MaiorT = MAXX ( Comparacao, [@T] )
VAR MaiorM = MAXX ( Comparacao, [@M] )
VAR Nota = IF ( NOT ISBLANK ( R ), IF ( T = MaiorT && M = MaiorM, "★ Maior ticket e margem", IF ( R = MaiorR, "★ Maior receita", IF ( T = MaiorT, "★ Maior ticket", IF ( M = MaiorM, "★ Maior margem", IF ( COUNTROWS ( FILTER ( Comparacao, [@R] > 0 ) ) = 3 && R > MINX ( Comparacao, [@R] ) && R < MaiorR, "Receita intermediária", "" ) ) ) ) ) )
RETURN "<div style='font-family:Segoe UI,Arial;color:#0B3A44;box-sizing:border-box;width:100%;height:184px;background:white;border:1px solid #E2EAF0;border-radius:9px;overflow:hidden'><div style='background:#DDEFE2;display:flex;justify-content:space-between;align-items:center;padding:8px 20px;font-size:23px;font-weight:700;line-height:27px'>Tarde<span style='font-size:16px;font-weight:400'>" & H & "</span></div><div style='padding:6px 20px'><div style='display:flex;justify-content:space-between;align-items:center'><span style='font-size:36px;font-weight:700;line-height:43px'>" & IF ( ISBLANK ( R ), "—", "R$ " & FORMAT ( R,"#,0","pt-BR" ) ) & "</span><span style='font-size:12px;font-weight:600;background:#EDF6F6;border-radius:15px;padding:5px 8px;color:#006C72'>" & Nota & "</span></div><div style='font-size:14px;line-height:21px;color:#526B80'>" & IF ( ISBLANK ( Q ), "Sem vendas neste recorte", FORMAT ( Q,"#,0","pt-BR" ) & " registros de venda" ) & "</div><div style='display:grid;grid-template-columns:1fr 1fr 1fr;border-top:1px solid #E2EAF0;margin-top:3px;padding-top:7px;font-size:13px;line-height:18px'><div>Ticket por registro<div style='font-size:23px;font-weight:700;line-height:27px'>" & IF ( ISBLANK ( T ), "—", "R$ " & FORMAT ( T,"0.00","pt-BR" ) ) & "</div></div><div style='border-left:1px solid #E2EAF0;padding-left:18px'>Desconto<div style='font-size:23px;font-weight:700;line-height:27px'>" & FORMAT ( D,"0.0%","pt-BR" ) & "</div></div><div style='border-left:1px solid #E2EAF0;padding-left:18px'>Margem<div style='font-size:23px;font-weight:700;line-height:27px'>" & FORMAT ( M,"0.0%","pt-BR" ) & "</div></div></div></div></div>"
```

### Turno Noite HTML Tema

Exibe receita, registros, ticket, desconto e margem do turno da noite.

*Página: Operação*

```dax
Turno Noite HTML Tema =
VAR R = CALCULATE ( [Receita Líquida], KEEPFILTERS ( d_turno[turno_id] = 3 ) )
VAR Q = CALCULATE ( [Qtd Vendas], KEEPFILTERS ( d_turno[turno_id] = 3 ) )
VAR T = DIVIDE ( R, Q )
VAR D = CALCULATE ( [Desconto % s/ Receita Bruta], KEEPFILTERS ( d_turno[turno_id] = 3 ) )
VAR M = CALCULATE ( [Margem %], KEEPFILTERS ( d_turno[turno_id] = 3 ) )
VAR H = CALCULATE ( SELECTEDVALUE ( d_turno[faixa_horaria] ), d_turno[turno_id] = 3 )
VAR Comparacao = ADDCOLUMNS ( ALLSELECTED ( d_turno ), "@R", [Receita Líquida], "@T", [Ticket Médio], "@M", [Margem %] )
VAR MaiorR = MAXX ( Comparacao, [@R] )
VAR MaiorT = MAXX ( Comparacao, [@T] )
VAR MaiorM = MAXX ( Comparacao, [@M] )
VAR Nota = IF ( NOT ISBLANK ( R ), IF ( T = MaiorT && M = MaiorM, "★ Maior ticket e margem", IF ( R = MaiorR, "★ Maior receita", IF ( T = MaiorT, "★ Maior ticket", IF ( M = MaiorM, "★ Maior margem", IF ( COUNTROWS ( FILTER ( Comparacao, [@R] > 0 ) ) = 3 && R > MINX ( Comparacao, [@R] ) && R < MaiorR, "Receita intermediária", "" ) ) ) ) ) )
RETURN "<div style='font-family:Segoe UI,Arial;color:#0B3A44;box-sizing:border-box;width:100%;height:184px;background:white;border:1px solid #E2EAF0;border-radius:9px;overflow:hidden'><div style='background:#D9E5EC;display:flex;justify-content:space-between;align-items:center;padding:8px 20px;font-size:23px;font-weight:700;line-height:27px'>Noite<span style='font-size:16px;font-weight:400'>" & H & "</span></div><div style='padding:6px 20px'><div style='display:flex;justify-content:space-between;align-items:center'><span style='font-size:36px;font-weight:700;line-height:43px'>" & IF ( ISBLANK ( R ), "—", "R$ " & FORMAT ( R,"#,0","pt-BR" ) ) & "</span><span style='font-size:12px;font-weight:600;background:#EDF6F6;border-radius:15px;padding:5px 8px;color:#006C72'>" & Nota & "</span></div><div style='font-size:14px;line-height:21px;color:#526B80'>" & IF ( ISBLANK ( Q ), "Sem vendas neste recorte", FORMAT ( Q,"#,0","pt-BR" ) & " registros de venda" ) & "</div><div style='display:grid;grid-template-columns:1fr 1fr 1fr;border-top:1px solid #E2EAF0;margin-top:3px;padding-top:7px;font-size:13px;line-height:18px'><div>Ticket por registro<div style='font-size:23px;font-weight:700;line-height:27px'>" & IF ( ISBLANK ( T ), "—", "R$ " & FORMAT ( T,"0.00","pt-BR" ) ) & "</div></div><div style='border-left:1px solid #E2EAF0;padding-left:18px'>Desconto<div style='font-size:23px;font-weight:700;line-height:27px'>" & FORMAT ( D,"0.0%","pt-BR" ) & "</div></div><div style='border-left:1px solid #E2EAF0;padding-left:18px'>Margem<div style='font-size:23px;font-weight:700;line-height:27px'>" & FORMAT ( M,"0.0%","pt-BR" ) & "</div></div></div></div></div>"
```

### OP Pagamentos HTML

Exibe, para cada forma de pagamento, os registros, a participação, o desconto por registro, a proporção de vendas com desconto e o peso do desconto na receita bruta.

*Página: Operação*

```dax
OP Pagamentos HTML =
VAR N = [Qtd Vendas]
VAR Dados = ADDCOLUMNS ( VALUES ( f_vendas[forma_pagamento] ), "@N", [Qtd Vendas], "@D", [Desconto Médio por Registro], "@F", [% Vendas com Desconto], "@B", [Desconto % s/ Receita Bruta] )
VAR MaxN = MAXX ( Dados, [@N] )
VAR Corpo = CONCATENATEX ( FILTER ( Dados, [@N] > 0 ),
 VAR P = DIVIDE ( [@N], N )
 VAR W = FORMAT ( DIVIDE ( [@N], MaxN ) * 100,"0.0","en-US" )
 RETURN "<div style='display:grid;grid-template-columns:24% 21% 13% 15% 14% 13%;align-items:center;height:31px;border-bottom:1px solid #E8EEF2;font-size:14px'><div>" & f_vendas[forma_pagamento] & "</div><div style='padding-right:12px'><div style='height:17px;border-radius:2px;background:#EAF0F3'><div style='height:17px;width:" & W & "%;background:#008F91;border-radius:2px'></div></div></div><div style='text-align:right'>" & FORMAT ( P,"0.00%","pt-BR" ) & "</div><div style='text-align:right'>R$ " & FORMAT ( [@D],"0.00","pt-BR" ) & "</div><div style='text-align:right'>" & FORMAT ( [@F],"0.00%","pt-BR" ) & "</div><div style='text-align:right'>" & FORMAT ( [@B],"0.00%","pt-BR" ) & "</div></div>", "", [@N], DESC, f_vendas[forma_pagamento], ASC )
RETURN "<div style='font-family:Segoe UI,Arial;color:#0B3A44;background:white;border:1px solid #E2EAF0;border-radius:9px;box-sizing:border-box;height:276px;padding:8px 18px'><div style='font-size:23px;font-weight:600;line-height:28px'>Formas de pagamento</div><div style='font-size:14px;line-height:20px;color:#667B8E'>Participação nos registros e comportamento dos descontos</div><div style='display:grid;grid-template-columns:24% 21% 13% 15% 14% 13%;align-items:end;font-size:12px;line-height:15px;height:31px;border-bottom:1px solid #DCE5EB'><div>Pagamento</div><div>Registros</div><div style='text-align:right'>Participação</div><div style='text-align:right'>Desconto/<br>registro</div><div style='text-align:right'>Com<br>desconto</div><div style='text-align:right'>% receita<br>bruta</div></div>" & IF ( N > 0, Corpo, "<div style='height:155px;padding-top:20px'>Sem vendas neste recorte.</div>" ) & "<div style='font-size:16px;line-height:28px;border-radius:5px;padding-left:10px;background:#EAF5F5;margin-top:5px'><b>" & FORMAT ( N,"#,0","pt-BR" ) & "</b> registros · desconto médio: <b>R$ " & FORMAT ( [Desconto Médio por Registro],"0.00","pt-BR" ) & "</b></div></div>"
```

### OP Mix Turnos HTML

Exibe a receita de cada grupo terapêutico por turno, em uma matriz com intensidade de cor.

*Página: Operação*

```dax
OP Mix Turnos HTML =

-- ===== >>> ALTERAR AQUI: altura, espaçamentos, fontes e textos =====
VAR _Altura = "170px"         -- altura do card (aumente para ganhar mais respiro)
VAR _GapBloco = "8px"         -- espaço entre cabeçalho, barras e legenda
VAR _GapLinha = "5px"         -- espaço entre as linhas de turno
VAR _FonteTurno = "14px"
VAR _FonteBarra = "13px"
VAR _LarguraRotulo = "70px"
VAR _TxtTitulo = "Mix terapêutico por turno"
VAR _TxtSubtitulo = "Participação de cada grupo na receita do turno"
VAR _TxtNota = "Percentuais sujeitos a arredondamento."

-- ===== Grupos terapêuticos e cores =====
VAR Grupos =
    ADDCOLUMNS (
        VALUES ( d_produto[grupo_terapeutico] ),
        "@Cor", SWITCH (
            d_produto[grupo_terapeutico],
            "Analgésicos", "#075467",
            "Anti-inflamatórios", "#00999C",
            "Sistema Nervoso", "#8DBF94",
            "Sistema Respiratório", "#87B5CA",
            "#8495A0"
        )
    )

-- ===== Uma linha por turno (altura flexível) =====
VAR Linhas =
    CONCATENATEX (
        VALUES ( d_turno[turno_id] ),
        VAR Nome = CALCULATE ( SELECTEDVALUE ( d_turno[nome_turno] ) )
        VAR TotalTurno = CALCULATE ( [Receita Líquida], REMOVEFILTERS ( d_produto ) )
        VAR Barras =
            CONCATENATEX (
                Grupos,
                VAR R = CALCULATE ( [Receita Líquida] )
                VAR P = DIVIDE ( R, TotalTurno )
                RETURN
                    IF (
                        R > 0,
                        "<div title='" & d_produto[grupo_terapeutico] & ": " & FORMAT ( P, "0.0%", "pt-BR" ) & " · R$ " & FORMAT ( R, "#,0.00", "pt-BR" )
                            & "' style='box-sizing:border-box;height:100%;display:flex;align-items:center;justify-content:center;overflow:hidden;background:" & [@Cor]
                            & ";width:" & FORMAT ( P * 100, "0.00", "en-US" ) & "%;font-weight:600;font-size:" & _FonteBarra & ";color:white'>"
                            & FORMAT ( P, "0.0%", "pt-BR" ) & "</div>"
                    ),
                "",
                d_produto[grupo_terapeutico], ASC
            )
        RETURN
            "<div style='flex:1 1 0;min-height:14px;max-height:26px;display:flex;align-items:center;gap:12px;font-size:" & _FonteTurno & "'>"
                & "<div style='width:" & _LarguraRotulo & ";flex-shrink:0;white-space:nowrap;overflow:hidden;text-overflow:ellipsis'>" & Nome & "</div>"
                & "<div style='display:flex;flex:1;height:100%;background:#F2F6F8;border-radius:3px;overflow:hidden'>" & Barras & "</div>"
            & "</div>",
        "",
        d_turno[turno_id], ASC
    )

-- ===== Legenda =====
VAR Legenda =
    CONCATENATEX (
        Grupos,
        "<span style='margin-right:20px;white-space:nowrap'><span style='color:" & [@Cor] & "'>●</span> " & d_produto[grupo_terapeutico] & "</span>",
        "",
        d_produto[grupo_terapeutico], ASC
    )

RETURN
    "<div style='display:flex;flex-direction:column;gap:" & _GapBloco & ";font-family:Segoe UI,Arial,sans-serif;color:#0B3A44;box-sizing:border-box;width:100%;height:" & _Altura & ";overflow:hidden;background:white;border:1px solid #E2EAF0;border-radius:9px;padding:8px 18px 10px'>"
        -- Cabeçalho
        & "<div>"
            & "<div style='font-size:22px;font-weight:600;line-height:25px'>" & _TxtTitulo & "</div>"
            & "<div style='font-size:13px;color:#667B8E;line-height:17px'>" & _TxtSubtitulo & "</div>"
        & "</div>"
        -- Barras (ocupam o espaço restante)
        & IF (
            ISBLANK ( [Receita Líquida] ),
            "<div style='flex:1 1 0;display:flex;align-items:center;font-size:14px'>Sem vendas neste recorte.</div>",
            "<div style='flex:1 1 0;min-height:0;display:flex;flex-direction:column;justify-content:center;gap:" & _GapLinha & ";overflow:hidden'>" & Linhas & "</div>"
        )
        -- Legenda + nota
        & "<div style='display:flex;flex-wrap:wrap;align-items:center;gap:2px 0;font-size:12px;line-height:16px'>"
            & "<div>" & Legenda & "</div>"
            & "<div style='margin-left:auto;color:#667B8E;font-size:11px'>" & _TxtNota & "</div>"
        & "</div>"
    & "</div>"
```


## 80 Visuais › 05 Sazonalidade

### KPI Sazonal Período HTML

Exibe o período histórico considerado na página de sazonalidade.

*Página: Sazonalidade*

```dax
KPI Sazonal Período HTML =
VAR AnosSelecionados = ALLSELECTED ( d_calendario[ano] )
VAR AnoInicial = MINX ( AnosSelecionados, d_calendario[ano] )
VAR AnoFinal = MAXX ( AnosSelecionados, d_calendario[ano] )
VAR QuantidadeAnos = COUNTROWS ( AnosSelecionados )
VAR Periodo = FORMAT ( AnoInicial, "0" ) & "–" & FORMAT ( AnoFinal, "0" )
VAR AnosTexto = FORMAT ( QuantidadeAnos, "0" ) & IF ( QuantidadeAnos = 1, " ano completo", " anos completos" )
RETURN
    "<div style='box-sizing:border-box;display:flex;align-items:center;gap:24px;width:100%;height:100%;padding:14px 28px;background:#FFFFFF;border:1px solid #E2E8EC;border-radius:8px;font-family:Segoe UI,Arial;color:#123C50'><div style='flex:0 0 74px;width:74px;height:74px;border-radius:50%;background:#E4F3F2;display:flex;align-items:center;justify-content:center;color:#073F4C;font-size:32px'>▣</div><div style='min-width:0'><div style='font-size:16px;line-height:20px'>Período histórico</div><div style='font-size:36px;font-weight:700;line-height:40px'>" & Periodo & "</div><div style='font-size:15px;line-height:19px;color:#667B8E'>" & AnosTexto & "</div></div></div>"
```

### KPI Sazonal Categorias HTML

Exibe o número de categorias analisadas.

*Página: Sazonalidade*

```dax
KPI Sazonal Categorias HTML =
VAR QuantidadeCategorias = COUNTROWS ( ALLSELECTED ( d_produto[categoria] ) )
RETURN
    "<div style='box-sizing:border-box;display:flex;align-items:center;gap:24px;width:100%;height:100%;padding:14px 28px;background:#FFFFFF;border:1px solid #E2E8EC;border-radius:8px;font-family:Segoe UI,Arial;color:#123C50'><div style='flex:0 0 74px;width:74px;height:74px;border-radius:50%;background:#E4F3F2;display:flex;align-items:center;justify-content:center;color:#073F4C;font-size:32px'>▥</div><div style='min-width:0'><div style='font-size:16px;line-height:20px'>Categorias analisadas</div><div style='font-size:38px;font-weight:700;line-height:40px'>" & FORMAT ( QuantidadeCategorias, "0" ) & "</div><div style='font-size:15px;line-height:19px;color:#667B8E'>Perfis mensais de receita</div></div></div>"
```

### KPI Sazonal Amplitude HTML

Exibe a categoria de maior amplitude sazonal e o valor dessa amplitude.

*Página: Sazonalidade*

```dax
KPI Sazonal Amplitude HTML =
VAR Amplitude = [Maior Amplitude Sazonal]
VAR Categoria = [Categoria Maior Amplitude Sazonal]
RETURN
    "<div style='box-sizing:border-box;display:flex;align-items:center;gap:24px;width:100%;height:100%;padding:14px 28px;background:#FFFFFF;border:1px solid #E2E8EC;border-radius:8px;font-family:Segoe UI,Arial;color:#123C50'><div style='flex:0 0 74px;width:74px;height:74px;border-radius:50%;background:#E4F3F2;display:flex;align-items:center;justify-content:center;color:#073F4C;font-size:34px'>↗</div><div style='min-width:0'><div style='font-size:16px;line-height:20px'>Maior amplitude</div><div style='font-size:36px;font-weight:700;line-height:40px'>" & FORMAT ( Amplitude, "0.0", "pt-BR" ) & "×</div><div style='font-size:15px;line-height:19px;color:#667B8E;white-space:nowrap'>" & Categoria & " • pico / vale</div></div></div>"
```

### Sazonal Categoria HTML Base

Gera o mini-gráfico dos doze meses de uma categoria, com a indicação do pico e do vale. É a base dos oito cartões de sazonalidade.

*Página: Sazonalidade*

```dax
Sazonal Categoria HTML Base =
VAR Categoria = SELECTEDVALUE ( d_produto[categoria] )
VAR Meses =
    CALCULATETABLE (
        ADDCOLUMNS ( VALUES ( d_calendario[mes] ), "@Receita", [Média Mensal Sazonal] ),
        REMOVEFILTERS ( d_calendario[mes], d_calendario[nome_mes], d_calendario[nome_mes_abrev], d_calendario[ano_mes] )
    )
VAR MesesComDados = FILTER ( Meses, NOT ISBLANK ( [@Receita] ) && [@Receita] > 0 )
VAR ReceitaPico = MAXX ( MesesComDados, [@Receita] )
VAR ReceitaVale = MINX ( MesesComDados, [@Receita] )
VAR MesPico =
    MAXX (
        TOPN ( 1, MesesComDados, [@Receita], DESC, d_calendario[mes], ASC ),
        d_calendario[mes]
    )
VAR MesVale =
    MAXX (
        TOPN ( 1, MesesComDados, [@Receita], ASC, d_calendario[mes], ASC ),
        d_calendario[mes]
    )
VAR Amplitude = DIVIDE ( ReceitaPico, ReceitaVale )
VAR Barras =
    CONCATENATEX (
        MesesComDados,
        VAR MesAtual = d_calendario[mes]
        VAR Cor =
            SWITCH (
                TRUE (),
                MesAtual = MesPico, "#073F4C",
                MesAtual = MesVale, "#E65D55",
                "#9DD4D0"
            )
        RETURN
            "<div style='width:7%;height:100%;display:flex;flex-direction:column;justify-content:end;align-items:center'><div style='width:100%;border-radius:3px 3px 0 0;background:" & Cor & ";height:" & FORMAT ( DIVIDE ( [@Receita], ReceitaPico ) * 65, "0.0", "en-US" ) & "px'></div><span style='font-size:11px;margin-top:5px;color:#586E77'>" & FORMAT ( DATE ( 2018, MesAtual, 1 ), "mmm", "pt-BR" ) & "</span></div>",
        "",
        d_calendario[mes], ASC
    )
RETURN
    IF (
        ISEMPTY ( MesesComDados ),
        "<div style='font-family:Segoe UI;color:#667B8E;background:#FFFFFF;border:1px solid #E2E8EC;border-radius:8px;padding:14px;height:100%;box-sizing:border-box'>Sem dados neste recorte.</div>",
        "<div style='font-family:Segoe UI,Arial,sans-serif;color:#123C50;box-sizing:border-box;background:#FFFFFF;border:1px solid #E2E8EC;border-radius:8px;padding:10px 12px;width:100%;height:100%;overflow:hidden'><div style='display:flex;align-items:center;justify-content:space-between;gap:8px;height:26px'><div style='font-size:18px;font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis'>" & Categoria & "</div><div style='flex:0 0 auto;background:#EAF3F2;border-radius:4px;padding:4px 8px;color:#315B67;font-size:12px;white-space:nowrap'>Amplitude " & FORMAT ( Amplitude, "0.0", "pt-BR" ) & "×</div></div><div style='display:flex;align-items:end;justify-content:space-between;height:88px;margin:6px 0'>" & Barras & "</div><div style='font-size:13px;line-height:20px'><b style='color:#073F4C'>Pico:</b> " & FORMAT ( DATE ( 2018, COALESCE ( MesPico, 1 ), 1 ), "mmm", "pt-BR" ) & " · R$ " & FORMAT ( ReceitaPico / 1000, "0.0", "pt-BR" ) & " mil<br><b style='color:#E65D55'>Vale:</b> " & FORMAT ( DATE ( 2018, COALESCE ( MesVale, 1 ), 1 ), "mmm", "pt-BR" ) & " · R$ " & FORMAT ( ReceitaVale / 1000, "0.0", "pt-BR" ) & " mil</div></div>"
    )
```

### Sazonal Cartão Categoria 1 HTML

Aplica a medida base à categoria Anti-histamínicos.

*Página: Sazonalidade*

```dax
Sazonal Cartão Categoria 1 HTML =
CALCULATE ( [Sazonal Categoria HTML Base], KEEPFILTERS ( d_produto[categoria] = "Anti-histamínicos" ) )
```

### Sazonal Cartão Categoria 2 HTML

Aplica a medida base à categoria Antiasmáticos.

*Página: Sazonalidade*

```dax
Sazonal Cartão Categoria 2 HTML =
CALCULATE ( [Sazonal Categoria HTML Base], KEEPFILTERS ( d_produto[categoria] = "Antiasmáticos" ) )
```

### Sazonal Cartão Categoria 3 HTML

Aplica a medida base à categoria Paracetamol e Derivados.

*Página: Sazonalidade*

```dax
Sazonal Cartão Categoria 3 HTML =
CALCULATE ( [Sazonal Categoria HTML Base], KEEPFILTERS ( d_produto[categoria] = "Paracetamol e Derivados" ) )
```

### Sazonal Cartão Categoria 4 HTML

Aplica a medida base à categoria Sedativos/Hipnóticos.

*Página: Sazonalidade*

```dax
Sazonal Cartão Categoria 4 HTML =
CALCULATE ( [Sazonal Categoria HTML Base], KEEPFILTERS ( d_produto[categoria] = "Sedativos/Hipnóticos" ) )
```

### Sazonal Cartão Categoria 5 HTML

Aplica a medida base à categoria Ansiolíticos.

*Página: Sazonalidade*

```dax
Sazonal Cartão Categoria 5 HTML =
CALCULATE ( [Sazonal Categoria HTML Base], KEEPFILTERS ( d_produto[categoria] = "Ansiolíticos" ) )
```

### Sazonal Cartão Categoria 6 HTML

Aplica a medida base à categoria Salicilatos.

*Página: Sazonalidade*

```dax
Sazonal Cartão Categoria 6 HTML =
CALCULATE ( [Sazonal Categoria HTML Base], KEEPFILTERS ( d_produto[categoria] = "Salicilatos" ) )
```

### Sazonal Cartão Categoria 7 HTML

Aplica a medida base à categoria Derivados Ác. Acético.

*Página: Sazonalidade*

```dax
Sazonal Cartão Categoria 7 HTML =
CALCULATE ( [Sazonal Categoria HTML Base], KEEPFILTERS ( d_produto[categoria] = "Derivados Ác. Acético" ) )
```

### Sazonal Cartão Categoria 8 HTML

Aplica a medida base à categoria Derivados Ác. Propiônico.

*Página: Sazonalidade*

```dax
Sazonal Cartão Categoria 8 HTML =
CALCULATE ( [Sazonal Categoria HTML Base], KEEPFILTERS ( d_produto[categoria] = "Derivados Ác. Propiônico" ) )
```


## 90 Apoio › 01 Geral

### VG Filtro de Data

Indica se há algum filtro de data aplicado, seja de ano, mês ou intervalo.

```dax
VG Filtro de Data =
ISCROSSFILTERED ( d_calendario ) || ISFILTERED ( f_vendas[data] )
```

### VG Primeira Data Disponível

Retorna o primeiro dia do mês da primeira venda da base, 01/01/2014.

```dax
VG Primeira Data Disponível =
VAR D = CALCULATE ( MIN ( f_vendas[data] ), REMOVEFILTERS () ) RETURN DATE ( YEAR ( D ), MONTH ( D ), 1 )
```

### VG Início

Define o início do período analisado como a primeira data selecionada, limitada à primeira data com dados.

```dax
VG Início =
IF ( [VG Filtro de Data], MAX ( MIN ( d_calendario[data] ), [VG Primeira Data Disponível] ), [VG Primeira Data Disponível] )
```

### VG Fim

Define o fim do período analisado como a última data selecionada, limitada à última venda registrada.

```dax
VG Fim =
IF ( [VG Filtro de Data], MIN ( MAX ( d_calendario[data] ), [Última Data de Venda] ), [Última Data de Venda] )
```

### VG Seleção Contínua

Verifica se as datas selecionadas formam um intervalo contínuo, condição necessária para definir um período de comparação equivalente.

```dax
VG Seleção Contínua =
NOT [VG Filtro de Data] || COUNTROWS ( VALUES ( d_calendario[data] ) ) = DATEDIFF ( MIN ( d_calendario[data] ), MAX ( d_calendario[data] ), DAY ) + 1
```

### VG Período Válido

Confirma que a seleção é contínua e que a data inicial é anterior ou igual à final.

```dax
VG Período Válido =
[VG Seleção Contínua] && NOT ISBLANK ( [VG Início] ) && [VG Início] <= [VG Fim]
```

### VG Tipo de Comparação

Define o período de referência: o mês anterior, quando um único mês está selecionado; o ano anterior, quando um ano está selecionado; ou o período imediatamente anterior e de mesma duração, nos demais casos.

```dax
VG Tipo de Comparação =
IF ( HASONEVALUE ( d_calendario[ano_mes] ), 1, IF ( HASONEVALUE ( d_calendario[ano] ), 2, 3 ) )
```

### VG Início Anterior

Calcula a data inicial do período de comparação, conforme o tipo de comparação.

```dax
VG Início Anterior =
VAR I = [VG Início] VAR F = [VG Fim] VAR T = [VG Tipo de Comparação] RETURN SWITCH ( T, 1, EDATE ( I, -1 ), 2, EDATE ( I, -12 ), I - ( F - I + 1 ) )
```

### VG Fim Anterior

Calcula a data final do período de comparação, tratando meses e anos completos para que mês fechado seja comparado com mês fechado e ano com ano.

```dax
VG Fim Anterior =
VAR I = [VG Início] VAR F = [VG Fim] VAR T = [VG Tipo de Comparação] RETURN SWITCH ( T, 1, IF ( DAY ( I ) = 1 && F = EOMONTH ( F, 0 ), EOMONTH ( F, -1 ), EDATE ( F, -1 ) ), 2, IF ( MONTH ( I ) = 1 && DAY ( I ) = 1 && MONTH ( F ) = 12 && DAY ( F ) = 31, DATE ( YEAR ( F ) - 1, 12, 31 ), EDATE ( F, -12 ) ), I - 1 )
```

### VG Comparação Disponível

Verifica se o período de comparação está inteiramente dentro da base, o que impede comparações com períodos sem vendas.

```dax
VG Comparação Disponível =
[VG Período Válido] && [VG Início Anterior] >= [VG Primeira Data Disponível] && [VG Fim Anterior] <= [Última Data de Venda]
```

### VG Parcial

Identifica períodos que não começam no primeiro dia ou não terminam no último dia do mês, como outubro de 2019.

```dax
VG Parcial =
VAR I = [VG Início] VAR F = [VG Fim] RETURN DAY ( I ) <> 1 || F <> EOMONTH ( F, 0 )
```

### VG Rótulo Comparação

Retorna o texto da comparação exibido nos cartões: “mês anterior”, “ano anterior” ou “período anterior”.

```dax
VG Rótulo Comparação =
SWITCH ( [VG Tipo de Comparação], 1, "mês anterior", 2, "ano anterior", "período anterior" )
```

### VG Rótulo Período

Retorna o texto do período exibido no cabeçalho, com a indicação de período parcial quando for o caso.

```dax
VG Rótulo Período =
IF ( NOT [VG Seleção Contínua], "Selecione datas contínuas", IF ( NOT [VG Período Válido], "Sem dados neste período", FORMAT ( [VG Início], "dd/MM", "pt-BR" ) & "–" & FORMAT ( [VG Fim], "dd/MM/yyyy", "pt-BR" ) & IF ( [VG Parcial], " · parcial", "" ) ) )
```

### VG Contexto dos Cards

Compõe a frase “Período: …” exibida no cabeçalho de todas as páginas.

```dax
VG Contexto dos Cards =
"Período: " & [VG Rótulo Período]
```

### VG Receita Atual

Calcula a receita líquida do período analisado.

```dax
VG Receita Atual =
VAR I = [VG Início] VAR F = [VG Fim] RETURN IF ( [VG Período Válido], CALCULATE ( [Receita Líquida], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Receita Anterior

Calcula a receita líquida do período de comparação.

```dax
VG Receita Anterior =
VAR I = [VG Início Anterior] VAR F = [VG Fim Anterior] RETURN IF ( [VG Comparação Disponível], CALCULATE ( [Receita Líquida], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Receita Variação

Calcula a variação percentual da receita em relação ao período de comparação.

```dax
VG Receita Variação =
IF ( NOT ISBLANK ( [VG Receita Atual] ) && NOT ISBLANK ( [VG Receita Anterior] ), DIVIDE ( [VG Receita Atual] - [VG Receita Anterior], ABS ( [VG Receita Anterior] ) ) )
```

### VG Lucro Atual

Calcula o lucro do período analisado.

```dax
VG Lucro Atual =
VAR I = [VG Início] VAR F = [VG Fim] RETURN IF ( [VG Período Válido], CALCULATE ( [Lucro], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Lucro Anterior

Calcula o lucro do período de comparação.

```dax
VG Lucro Anterior =
VAR I = [VG Início Anterior] VAR F = [VG Fim Anterior] RETURN IF ( [VG Comparação Disponível], CALCULATE ( [Lucro], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Lucro Variação

Calcula a variação percentual do lucro em relação ao período de comparação.

```dax
VG Lucro Variação =
IF ( NOT ISBLANK ( [VG Lucro Atual] ) && NOT ISBLANK ( [VG Lucro Anterior] ), DIVIDE ( [VG Lucro Atual] - [VG Lucro Anterior], ABS ( [VG Lucro Anterior] ) ) )
```

### VG Lucro Cor

Define a cor do indicador de lucro: verde para aumento, vermelho para queda e cinza para estabilidade.

```dax
VG Lucro Cor =
VAR V = [VG Lucro Variação] RETURN SWITCH ( TRUE (), ISBLANK ( V ) || ABS ( V ) < 0.000001, "#6B7280", V > 0, "#2E7D5B", "#C94F45" )
```

### VG Margem Atual

Calcula a margem do período analisado.

```dax
VG Margem Atual =
VAR I = [VG Início] VAR F = [VG Fim] RETURN IF ( [VG Período Válido], CALCULATE ( [Margem %], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Margem Anterior

Calcula a margem do período de comparação.

```dax
VG Margem Anterior =
VAR I = [VG Início Anterior] VAR F = [VG Fim Anterior] RETURN IF ( [VG Comparação Disponível], CALCULATE ( [Margem %], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Margem Variação

Calcula a variação da margem em pontos percentuais.

```dax
VG Margem Variação =
IF ( NOT ISBLANK ( [VG Margem Atual] ) && NOT ISBLANK ( [VG Margem Anterior] ), ( [VG Margem Atual] - [VG Margem Anterior] ) * 100 )
```

### VG Ticket Atual

Calcula o ticket médio do período analisado.

```dax
VG Ticket Atual =
VAR I = [VG Início] VAR F = [VG Fim] RETURN IF ( [VG Período Válido], CALCULATE ( [Ticket Médio], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Ticket Anterior

Calcula o ticket médio do período de comparação.

```dax
VG Ticket Anterior =
VAR I = [VG Início Anterior] VAR F = [VG Fim Anterior] RETURN IF ( [VG Comparação Disponível], CALCULATE ( [Ticket Médio], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Ticket Variação

Calcula a variação percentual do ticket médio.

```dax
VG Ticket Variação =
IF ( NOT ISBLANK ( [VG Ticket Atual] ) && NOT ISBLANK ( [VG Ticket Anterior] ), DIVIDE ( [VG Ticket Atual] - [VG Ticket Anterior], ABS ( [VG Ticket Anterior] ) ) )
```

### VG Ticket Cor

Define a cor do indicador de ticket: verde quando ticket, quantidade e margem crescem juntos, vermelho quando ticket e margem caem e âmbar nas situações intermediárias.

```dax
VG Ticket Cor =
VAR V = [VG Ticket Variação] RETURN SWITCH ( TRUE (), ISBLANK ( V ), "#6B7280", ABS ( V ) < 0.000001, "#6B7280", V > 0 && [VG Quantidade Variação] >= 0 && [VG Margem Variação] >= 0 && NOT ISBLANK ( [VG Quantidade Variação] ) && NOT ISBLANK ( [VG Margem Variação] ), "#2E7D5B", V < 0 && [VG Margem Variação] < 0, "#C94F45", "#9A6A00" )
```

### VG Quantidade Atual

Calcula as unidades vendidas no período analisado.

```dax
VG Quantidade Atual =
VAR I = [VG Início] VAR F = [VG Fim] RETURN IF ( [VG Período Válido], CALCULATE ( [Quantidade Vendida], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Quantidade Anterior

Calcula as unidades vendidas no período de comparação.

```dax
VG Quantidade Anterior =
VAR I = [VG Início Anterior] VAR F = [VG Fim Anterior] RETURN IF ( [VG Comparação Disponível], CALCULATE ( [Quantidade Vendida], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) )
```

### VG Quantidade Variação

Calcula a variação percentual das unidades vendidas.

```dax
VG Quantidade Variação =
IF ( NOT ISBLANK ( [VG Quantidade Atual] ) && NOT ISBLANK ( [VG Quantidade Anterior] ), DIVIDE ( [VG Quantidade Atual] - [VG Quantidade Anterior], ABS ( [VG Quantidade Anterior] ) ) )
```

### VG Quantidade Cor

Define a cor do indicador de quantidade, com a mesma regra adotada para o lucro.

```dax
VG Quantidade Cor =
VAR V = [VG Quantidade Variação] RETURN SWITCH ( TRUE (), ISBLANK ( V ) || ABS ( V ) < 0.000001, "#6B7280", V > 0, "#2E7D5B", "#C94F45" )
```

### VG Meta Segmentada

Identifica filtros de produto, fornecedor, turno, forma de pagamento ou hora. Como a meta se refere à loja inteira, as medidas de meta não são calculadas nesses recortes.

```dax
VG Meta Segmentada =
ISCROSSFILTERED ( d_produto ) || ISCROSSFILTERED ( d_fornecedor ) || ISCROSSFILTERED ( d_turno ) || ISFILTERED ( f_vendas[forma_pagamento] ) || ISFILTERED ( f_vendas[produto_id] ) || ISFILTERED ( f_vendas[fornecedor_id] ) || ISFILTERED ( f_vendas[turno_id] ) || ISFILTERED ( f_vendas[hora] )
```

### VG Meta Receita Proporcional

Rateia a meta pelos dias corridos quando o período cobre apenas parte de um mês, como em outubro de 2019, permitindo avaliar o desempenho parcial.

```dax
VG Meta Receita Proporcional =
VAR I = [VG Início] VAR F = [VG Fim] VAR Meses = CALCULATETABLE ( VALUES ( d_calendario[ano_mes] ), REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) RETURN IF ( [VG Período Válido], SUMX ( Meses, VAR ChaveMes = d_calendario[ano_mes] VAR M = MINX ( FILTER ( ALL ( d_calendario ), d_calendario[ano_mes] = ChaveMes ), d_calendario[data] ) VAR UltimoDia = EOMONTH ( M, 0 ) VAR MetaMes = CALCULATE ( [Meta Receita], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], M, UltimoDia ) ) RETURN MetaMes * DIVIDE ( DATEDIFF ( MAX ( I, M ), MIN ( F, UltimoDia ), DAY ) + 1, DAY ( UltimoDia ) ) ) )
```

### VG Atingimento Meta

Calcula o atingimento da meta no período analisado, usando a meta proporcional em meses parciais e o atingimento dos meses com meta nos demais casos.

```dax
VG Atingimento Meta =
VAR I = [VG Início] VAR F = [VG Fim] RETURN IF ( [VG Período Válido] && NOT [VG Meta Segmentada], IF ( HASONEVALUE ( d_calendario[ano_mes] ) && [VG Parcial], IF ( [VG Meta Receita Proporcional] > 0, DIVIDE ( [VG Receita Atual], [VG Meta Receita Proporcional] ) ), CALCULATE ( [% Atingimento Meta (meses com meta)], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], I, F ) ) ) )
```

### VG Meta Cor

Define a cor do cartão de meta: verde a partir de 100%, âmbar entre 95% e 100% e vermelho abaixo de 95%.

```dax
VG Meta Cor =
VAR V = [VG Atingimento Meta] RETURN SWITCH ( TRUE (), ISBLANK ( V ), "#6B7280", V >= 1, "#2E7D5B", V >= 0.95, "#9A6A00", "#C94F45" )
```

### VE Meta Margem Estimada

Calcula uma margem de referência a partir dos doze meses anteriores ao início da seleção. Como a base não possui meta de margem, essa referência permite avaliar se a margem do período está acima ou abaixo do padrão recente.

```dax
VE Meta Margem Estimada =
VAR Inicio = IF ( [VG Filtro de Data], DATE ( YEAR ( [VG Início] ), MONTH ( [VG Início] ), 1 ), DATE ( YEAR ( [Última Data de Venda] ), MONTH ( [Última Data de Venda] ), 1 ) )
VAR De = EDATE ( Inicio, -12 )
VAR Ate = Inicio - 1
VAR Meses = CALCULATETABLE ( VALUES ( d_calendario[ano_mes] ), REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], De, Ate ) )
VAR Amostra = COUNTROWS ( FILTER ( Meses, VAR Chave = d_calendario[ano_mes] RETURN CALCULATE ( [Receita Líquida], REMOVEFILTERS ( d_calendario ), TREATAS ( { Chave }, d_calendario[ano_mes] ) ) > 0 ) )
RETURN IF ( [VG Período Válido] && Amostra = 12, CALCULATE ( [Margem %], REMOVEFILTERS ( d_calendario ), DATESBETWEEN ( d_calendario[data], De, Ate ) ) )
```

### VE Margem vs Meta Estimada pp

Calcula a diferença, em pontos percentuais, entre a margem do período e a margem de referência.

```dax
VE Margem vs Meta Estimada pp =
IF ( NOT ISBLANK ( [VE Meta Margem Estimada] ), ( [VG Margem Atual] - [VE Meta Margem Estimada] ) * 100 )
```

### VE Método Meta Margem

Retorna o texto que descreve o método de cálculo da margem de referência, exibido no cartão de margem.

```dax
VE Método Meta Margem =
"Estimativa: lucro bruto / receita dos 12 meses anteriores ao início da seleção. Sem seleção, usa os 12 meses fechados anteriores à última data. Exige 12 meses com vendas. Não é meta orçada."
```

### VE Falta Meta pp

Calcula quantos pontos percentuais faltam para atingir 100% da meta.

```dax
VE Falta Meta pp =
IF ( NOT ISBLANK ( [VG Atingimento Meta] ), MAX ( 0, 1 - [VG Atingimento Meta] ) * 100 )
```

### VE Participação Registros Pagamento

Calcula a participação de cada forma de pagamento no número de registros.

```dax
VE Participação Registros Pagamento =
DIVIDE ( [Qtd Vendas], CALCULATE ( [Qtd Vendas], ALLSELECTED ( f_vendas[forma_pagamento] ) ) )
```

### VE Mês Visível

Define os meses exibidos no gráfico mensal da Visão Executiva: os últimos doze meses, sem filtro, ou os meses selecionados.

```dax
VE Mês Visível =
VAR Selecionadas = CALCULATETABLE ( VALUES ( d_calendario[data] ), ALLSELECTED ( d_calendario ) )
VAR Filtrou = COUNTROWS ( Selecionadas ) < COUNTROWS ( ALL ( d_calendario[data] ) )
VAR Ultima = CALCULATE ( MAX ( f_vendas[data] ), ALLSELECTED ( d_calendario ) )
VAR Primeira = EDATE ( DATE ( YEAR ( Ultima ), MONTH ( Ultima ), 1 ), -11 )
VAR DataMes = MIN ( d_calendario[data] )
RETURN IF ( NOT ISBLANK ( Ultima ) && DataMes <= Ultima && ( Filtrou || DataMes >= Primeira ), 1 )
```

### VE Receita Realizada

Retorna a receita dos meses que atingiram a meta, exibida nas barras verdes do gráfico mensal.

```dax
VE Receita Realizada =
IF ( [VE Mês Visível] = 1 && [Meta Receita] > 0 && [Receita Líquida] >= [Meta Receita], [Receita Líquida] )
```

### VE Receita Abaixo da Meta

Retorna a receita dos meses que não atingiram a meta, exibida nas barras de alerta.

```dax
VE Receita Abaixo da Meta =
IF ( [VE Mês Visível] = 1 && [Meta Receita] > 0 && [Receita Líquida] < [Meta Receita], [Receita Líquida] )
```

### VE Receita Sem Meta

Retorna a receita dos meses sem meta definida, como outubro de 2019.

```dax
VE Receita Sem Meta =
IF ( [VE Mês Visível] = 1 && NOT ( [Meta Receita] > 0 ), [Receita Líquida] )
```

### VE Meta Mensal

Retorna a meta do mês, exibida como linha de referência no gráfico mensal.

```dax
VE Meta Mensal =
IF ( [VE Mês Visível] = 1 && [Meta Receita] > 0, [Meta Receita] )
```

### VE Nota Evolução

Compõe o título dinâmico do gráfico mensal, que informa o recorte exibido e se o último mês é parcial.

```dax
VE Nota Evolução =
VAR Ultima = CALCULATE ( MAX ( f_vendas[data] ), ALLSELECTED ( d_calendario ) )
VAR N = COUNTROWS ( CALCULATETABLE ( VALUES ( d_calendario[ano_mes] ), ALLSELECTED ( d_calendario ) ) )
RETURN IF ( N < COUNTROWS ( ALL ( d_calendario[ano_mes] ) ), "Evolução mensal · período selecionado", "Evolução mensal · últimos 12 meses" ) & IF ( DAY ( Ultima ) < DAY ( EOMONTH ( Ultima, 0 ) ), " · " & FORMAT ( Ultima, "mmm/yy", "pt-BR" ) & " parcial", "" )
```

### VE Registros Resumo

Retorna o total de registros em milhares, exibido no bloco de formas de pagamento.

```dax
VE Registros Resumo =
FORMAT ( [Qtd Vendas] / 1000, "0", "pt-BR" ) & " mil registros"
```


## 90 Apoio › 02 Mix

### MX Ponto de Atenção

Identifica a categoria de maior receita entre as que têm margem abaixo da média e compõe a frase de destaque da página Mix e Rentabilidade.

```dax
MX Ponto de Atenção =
VAR Dados = ADDCOLUMNS ( VALUES ( d_produto[categoria] ), "@R", [Receita Líquida], "@D", [Margem vs Média (p.p.)] )
VAR Alvo = TOPN ( 1, FILTER ( Dados, [@R] > 0 && [@D] < 0 ), [@R], DESC, d_produto[categoria], ASC )
VAR Nome = MAXX ( Alvo, d_produto[categoria] )
VAR R = MAXX ( Alvo, [@R] )
VAR D = MAXX ( Alvo, [@D] )
RETURN IF ( ISBLANK ( [Receita Líquida] ), "Sem dados neste recorte.", IF ( ISBLANK ( Nome ), "Nenhuma categoria com margem abaixo da média neste recorte.", Nome & ": R$ " & FORMAT ( R / 1000, "#,0", "pt-BR" ) & " mil em receita e margem " & FORMAT ( ABS ( D ), "0.0", "pt-BR" ) & " p.p. abaixo da média." ) )
```

### MX Cor Prescrição

Define a cor de destaque conforme o tipo de venda, com receita ou livre.

```dax
MX Cor Prescrição =
IF ( SELECTEDVALUE ( d_produto[exige_receita] ) = 1, "#FFE3DF", "#D5EFEE" )
```


## 90 Apoio › 03 Metas

### Texto Atingimento Mensal

Retorna o percentual de atingimento de cada mês no mapa de metas, ou a indicação “Sem meta” nos meses de meta zero.

```dax
Texto Atingimento Mensal =
IF ( [Meta Receita] > 0, FORMAT ( [% Atingimento Meta (meses com meta)], "0.0%", "pt-BR" ), "Sem meta" )
```

### Cor Fundo Meta

Define a cor de fundo de cada célula do mapa de metas, de acordo com as faixas de atingimento.

```dax
Cor Fundo Meta =
VAR V = [% Atingimento Meta (meses com meta)] RETURN IF ( ISBLANK ( V ), "#E8EFF1", SWITCH ( TRUE (), V >= 1, "#0D7C7D", V >= 0.95, "#F8DEA0", "#F1A59B" ) )
```

### Cor Texto Meta

Define a cor do texto de cada célula do mapa de metas, mantendo o contraste com o fundo.

```dax
Cor Texto Meta =
IF ( [% Atingimento Meta (meses com meta)] >= 1, "#FFFFFF", "#0B3A44" )
```

### MT Total

Calcula o total realizado, em receita ou quantidade conforme o seletor, dos meses exibidos no mapa de metas.

```dax
MT Total =
VAR Ativo = ISFILTERED ( 'MT Abaixo'[Filtro] )
VAR Indicador = SELECTEDVALUE ( 'MT Indicador'[Indicador], "Receita" )
VAR Meses = FILTER ( VALUES ( d_calendario[ano_mes] ), NOT Ativo || SWITCH ( Indicador, "Quantidade", [Meta Quantidade] > 0 && [Gap Quantidade] < 0, "Ambas", [Meta Receita] > 0 && [Gap Receita Comparável] < 0 && [Meta Quantidade] > 0 && [Gap Quantidade] < 0, [Meta Receita] > 0 && [Gap Receita Comparável] < 0 ) )
VAR Bloco = SELECTEDVALUE ( 'MT Bloco'[Bloco], "RECEITA" )
RETURN IF ( COUNTROWS ( Meses ) > 0, IF ( Bloco = "QUANTIDADE", CALCULATE ( [Quantidade Vendida], KEEPFILTERS ( Meses ) ), CALCULATE ( [Receita Líquida], KEEPFILTERS ( Meses ) ) ) )
```

### MT Comparável

Calcula o realizado apenas nos meses com meta, com a mesma seleção de meses do total.

```dax
MT Comparável =
VAR Ativo = ISFILTERED ( 'MT Abaixo'[Filtro] )
VAR Indicador = SELECTEDVALUE ( 'MT Indicador'[Indicador], "Receita" )
VAR Meses = FILTER ( VALUES ( d_calendario[ano_mes] ), NOT Ativo || SWITCH ( Indicador, "Quantidade", [Meta Quantidade] > 0 && [Gap Quantidade] < 0, "Ambas", [Meta Receita] > 0 && [Gap Receita Comparável] < 0 && [Meta Quantidade] > 0 && [Gap Quantidade] < 0, [Meta Receita] > 0 && [Gap Receita Comparável] < 0 ) )
VAR Bloco = SELECTEDVALUE ( 'MT Bloco'[Bloco], "RECEITA" )
RETURN IF ( COUNTROWS ( Meses ) > 0, IF ( Bloco = "QUANTIDADE", CALCULATE ( [Quantidade em Meses com Meta], KEEPFILTERS ( Meses ) ), CALCULATE ( [Receita em Meses com Meta], KEEPFILTERS ( Meses ) ) ) )
```

### MT Meta

Soma a meta de receita ou de quantidade dos meses exibidos no mapa.

```dax
MT Meta =
VAR Ativo = ISFILTERED ( 'MT Abaixo'[Filtro] )
VAR Indicador = SELECTEDVALUE ( 'MT Indicador'[Indicador], "Receita" )
VAR Meses = FILTER ( VALUES ( d_calendario[ano_mes] ), NOT Ativo || SWITCH ( Indicador, "Quantidade", [Meta Quantidade] > 0 && [Gap Quantidade] < 0, "Ambas", [Meta Receita] > 0 && [Gap Receita Comparável] < 0 && [Meta Quantidade] > 0 && [Gap Quantidade] < 0, [Meta Receita] > 0 && [Gap Receita Comparável] < 0 ) )
VAR Bloco = SELECTEDVALUE ( 'MT Bloco'[Bloco], "RECEITA" )
RETURN IF ( COUNTROWS ( Meses ) > 0, IF ( Bloco = "QUANTIDADE", CALCULATE ( [Meta Quantidade], KEEPFILTERS ( Meses ) ), CALCULATE ( [Meta Receita], KEEPFILTERS ( Meses ) ) ) )
```

### MT Atingimento

Calcula o atingimento da meta nos meses exibidos no mapa.

```dax
MT Atingimento =
VAR Ativo = ISFILTERED ( 'MT Abaixo'[Filtro] )
VAR Indicador = SELECTEDVALUE ( 'MT Indicador'[Indicador], "Receita" )
VAR Meses = FILTER ( VALUES ( d_calendario[ano_mes] ), NOT Ativo || SWITCH ( Indicador, "Quantidade", [Meta Quantidade] > 0 && [Gap Quantidade] < 0, "Ambas", [Meta Receita] > 0 && [Gap Receita Comparável] < 0 && [Meta Quantidade] > 0 && [Gap Quantidade] < 0, [Meta Receita] > 0 && [Gap Receita Comparável] < 0 ) )
VAR Bloco = SELECTEDVALUE ( 'MT Bloco'[Bloco], "RECEITA" )
RETURN IF ( COUNTROWS ( Meses ) > 0, IF ( Bloco = "QUANTIDADE", CALCULATE ( [Atingimento Quantidade], KEEPFILTERS ( Meses ) ), CALCULATE ( [% Atingimento Meta (meses com meta)], KEEPFILTERS ( Meses ) ) ) )
```

### MT Desvio

Calcula a diferença entre o realizado e a meta nos meses exibidos no mapa.

```dax
MT Desvio =
VAR Ativo = ISFILTERED ( 'MT Abaixo'[Filtro] )
VAR Indicador = SELECTEDVALUE ( 'MT Indicador'[Indicador], "Receita" )
VAR Meses = FILTER ( VALUES ( d_calendario[ano_mes] ), NOT Ativo || SWITCH ( Indicador, "Quantidade", [Meta Quantidade] > 0 && [Gap Quantidade] < 0, "Ambas", [Meta Receita] > 0 && [Gap Receita Comparável] < 0 && [Meta Quantidade] > 0 && [Gap Quantidade] < 0, [Meta Receita] > 0 && [Gap Receita Comparável] < 0 ) )
VAR Bloco = SELECTEDVALUE ( 'MT Bloco'[Bloco], "RECEITA" )
RETURN IF ( COUNTROWS ( Meses ) > 0, IF ( Bloco = "QUANTIDADE", CALCULATE ( [Gap Quantidade], KEEPFILTERS ( Meses ) ), CALCULATE ( [Gap Receita Comparável], KEEPFILTERS ( Meses ) ) ) )
```

### MT Fundo Atingimento

Define a cor de fundo do atingimento no rodapé do mapa de metas.

```dax
MT Fundo Atingimento =
VAR V = [MT Atingimento] RETURN IF ( ISBLANK ( V ), "#E8EFF1", SWITCH ( TRUE(), V >= 1,"#B8E2DF", V >= 0.95,"#FCE2A2", "#F8B8AF" ) )
```

### MT Cor Desvio

Define a cor do desvio no rodapé: âmbar para valores negativos e verde para positivos.

```dax
MT Cor Desvio =
VAR V = [MT Desvio] RETURN IF ( ISBLANK ( V ), "#667B8E", IF ( V < 0,"#C57B0B", IF ( V > 0,"#008579","#0B3A44" ) ) )
```


## 90 Apoio › 04 Operação

### OP Pico Horário

Identifica a hora de maior receita no recorte e compõe a frase com esse pico e a média por faixa horária.

```dax
OP Pico Horário =
VAR Horas = ADDCOLUMNS ( ALLSELECTED ( f_vendas[hora] ), "@R", [Receita Líquida] )
VAR Pico = TOPN ( 1, FILTER ( Horas, NOT ISBLANK ( [@R] ) ), [@R], DESC, f_vendas[hora], ASC )
RETURN IF ( ISEMPTY ( Pico ), "Sem vendas neste recorte", "Pico: " & FORMAT ( MAXX ( Pico, f_vendas[hora] ),"00" ) & "h · R$ " & FORMAT ( MAXX ( Pico, [@R] ) / 1000,"0.0","pt-BR" ) & " mil | Média/faixa: R$ " & FORMAT ( [OP Média Receita por Faixa Horária] / 1000,"0.0","pt-BR" ) & " mil" )
```

### OP Cor Diferença Margem

Define a cor do indicador de diferença de margem entre vendas com e sem desconto.

```dax
OP Cor Diferença Margem =
VAR V = [Diferença de Margem Desconto (p.p.)] RETURN IF ( ISBLANK ( V ), "#667B8E", IF ( V < 0,"#C57B0B","#008579" ) )
```

### OP Fundo Diferença Margem

Define a cor de fundo do mesmo indicador.

```dax
OP Fundo Diferença Margem =
VAR V = [Diferença de Margem Desconto (p.p.)] RETURN IF ( ISBLANK ( V ), "#FFFFFF", IF ( V < 0,"#FCE8CC","#DDF1E7" ) )
```


## 90 Apoio › 05 Sazonalidade

### Categoria Maior Amplitude Sazonal

Retorna o nome da categoria com maior amplitude sazonal entre as selecionadas.

```dax
Categoria Maior Amplitude Sazonal =
VAR Categorias =
    ADDCOLUMNS (
        ALLSELECTED ( d_produto[categoria] ),
        "@Amplitude", CALCULATE ( [Amplitude Sazonal] )
    )
VAR CategoriaTopo =
    TOPN (
        1,
        FILTER ( Categorias, NOT ISBLANK ( [@Amplitude] ) ),
        [@Amplitude], DESC,
        d_produto[categoria], ASC
    )
RETURN MAXX ( CategoriaTopo, d_produto[categoria] )
```

### Sazonalidade Período Texto

Retorna o intervalo de anos selecionado na página de sazonalidade, em formato de texto.

```dax
Sazonalidade Período Texto =
VAR AnosSelecionados = ALLSELECTED ( d_calendario[ano] )
VAR AnoInicial = MINX ( AnosSelecionados, d_calendario[ano] )
VAR AnoFinal = MAXX ( AnosSelecionados, d_calendario[ano] )
RETURN
    IF (
        ISEMPTY ( AnosSelecionados ),
        "Período: sem dados",
        "Período: " & FORMAT ( AnoInicial, "0" ) & "–" & FORMAT ( AnoFinal, "0" )
    )
```
