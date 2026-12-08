# Raciova — Design System

Ember Dark é o tema principal. Ember Light usa a mesma estrutura, tipografia, dimensões e biblioteca de componentes. Use Material 3, pt-BR, dp para layout e fonte escalável. Empacote as fontes e os ícones para uso offline. O símbolo “Raciocínio em expansão” é uma proposta editável no Figma.

## Arquitetura Flutter

| Figma | Flutter | Aplicação |
|---|---|---|
| Primitives / cores | `AppColors` | Constantes de cor opaca compartilhadas pelos dois temas. |
| Semantic / cores de superfície e ação | `ThemeData.colorScheme` | Defina explicitamente os papéis aprovados em cada tema. |
| Semantic / feedback | `ThemeExtension` | Exponha `success`, `warning`, `danger`, `info` e os respectivos papéis `on*` e `*Container`. Mapeie danger ao papel de erro se usado por um widget Material. |
| Primitives / dimensões | `AppSpacing`, `AppRadius`, `AppIconSize` | Números lógicos compartilhados. |
| Text Styles | `TextTheme` e estilo de código | Use os papéis equivalentes e forneça `Code/Default` separadamente. |
| Button Tokens | `FilledButtonThemeData`, `OutlinedButtonThemeData` e tema de botão textual | Resolva o estilo conforme o estado com `WidgetStateProperty`. |
| Auto Layout | `Row`, `Column`, `Expanded`, `Flexible`, `Padding` | Use limites explícitos quando necessário, largura expansível e altura pelo conteúdo. |

Configure `ThemeData(useMaterial3: true)` para os dois temas e encaminhe as cores semânticas aos widgets, preservando os aliases representados nas tabelas. Os papéis do Material sem equivalente no arquivo são uma decisão de implementação e precisam de verificação se aparecerem na interface.

## Cores primitivas

| Família | Tokens e valores |
|---|---|
| ember | 50 #FFF2E8 · 100 #FFE0C8 · 200 #FFCA9F · 300 #FFB27A · 400 #FA9550 · 500 #F47C2C · 600 #D6631B · 700 #A84A12 · 800 #7B350E · 900 #50220B · 950 #301408 |
| Warm Neutral | 50 #FAF7F4 · 100 #F3EEE9 · 200 #E5DCD5 · 300 #C9BDB5 · 400 #A89B92 · 500 #807168 · 600 #5B4E46 · 700 #3A312D · 800 #27211E · 900 #1B1715 · 950 #12100F |
| green | 100 #DCFCE7 · 200 #BBF7D0 · 400 #4ADE80 · 700 #15803D · 800 #166534 · 900 #142D20 · 950 #052E16 |
| yellow | 100 #FEF3C7 · 200 #FDE68A · 400 #FACC15 · 700 #A16207 · 800 #854D0E · 900 #30280F · 950 #322600 |
| Red | 100 #FEE2E2 · 200 #FECACA · 400 #F87171 · 700 #B91C1C · 800 #991B1B · 900 #351A1A · 950 #450A0A |
| Blue | 100 #DBEAFE · 200 #BFDBFE · 400 #60A5FA · 700 #1D4ED8 · 800 #1E40AF · 900 #14263B · 950 #082344 |
| white | white #FFFFFF |
| black | black #000000 |

## Cores semânticas

| Token Figma | Dark | Light | Destino |
|---|---|---|---|
| `primary` | #F47C2C | #A84A12 | ColorScheme |
| `on-primary` | #12100F | #FFFFFF | ColorScheme |
| `primary-container` | #50220B | #FFE0C8 | ColorScheme |
| `on-primary-container` | #FFCA9F | #7B350E | ColorScheme |
| `secondary` | #C9BDB5 | #5B4E46 | ColorScheme |
| `on-secondary` | #12100F | #FFFFFF | ColorScheme |
| `Surface Colors/surface` | #12100F | #FAF7F4 | ColorScheme |
| `Surface Colors/surface-container` | #1B1715 | #F3EEE9 | ColorScheme |
| `Surface Colors/surface-container-high` | #27211E | #E5DCD5 | ColorScheme |
| `Surface Colors/surface-container-highest` | #3A312D | #C9BDB5 | ColorScheme |
| `Surface Colors/on-surface` | #F3EEE9 | #3A312D | ColorScheme |
| `Surface Colors/on-surface-variant` | #C9BDB5 | #5B4E46 | ColorScheme |
| `Surface Colors/outline` | #807168 | #807168 | ColorScheme |
| `Surface Colors/outline-variant` | #3A312D | #C9BDB5 | ColorScheme |
| `Sucess/success` | #4ADE80 | #15803D | ThemeExtension |
| `Sucess/on-success` | #052E16 | #FFFFFF | ThemeExtension |
| `Sucess/success-container` | #142D20 | #DCFCE7 | ThemeExtension |
| `Sucess/on-success-container` | #BBF7D0 | #166534 | ThemeExtension |
| `Warning/warning` | #FACC15 | #A16207 | ThemeExtension |
| `Warning/on-warning` | #322600 | #FFFFFF | ThemeExtension |
| `Warning/warning-container` | #30280F | #FEF3C7 | ThemeExtension |
| `Warning/on-warning-container` | #FDE68A | #854D0E | ThemeExtension |
| `Danger/danger` | #F87171 | #B91C1C | ThemeExtension |
| `Danger/on-danger` | #450A0A | #FFFFFF | ThemeExtension |
| `Danger/danger-container` | #351A1A | #FEE2E2 | ThemeExtension |
| `Danger/on-danger-container` | #FECACA | #991B1B | ThemeExtension |
| `Info/info` | #60A5FA | #1D4ED8 | ThemeExtension |
| `Info/on-info` | #082344 | #FFFFFF | ThemeExtension |
| `Info/info-container` | #14263B | #DBEAFE | ThemeExtension |
| `Info/on-info-container` | #BFDBFE | #1E40AF | ThemeExtension |

## Tokens de componente

| Token Figma | Alias ou valor existente |
|---|---|
| `Button Tokens/button primary background` | `primary` |
| `Button Tokens/button primary foreground` | `on-primary` |
| `Button Tokens/button secondary foreground` | `Surface Colors/on-surface` |
| `Button Tokens/button secondary border` | `Surface Colors/outline` |
| `Button Tokens/button radius` | `radius/12` |
| `Button Tokens/button padding-horizontal` | `spacing/16` |
| `Button Tokens/button padding-vertical` | `spacing/12` |
| `Button Tokens/button min-height` | `spacing/touch-target min` |
| `Button Tokens/Cor` | #FFFFFF |
| `Answer Option Tokens/background` | `Surface Colors/surface-container` |
| `Answer Option Tokens/foreground` | `Surface Colors/on-surface` |
| `Answer Option Tokens/border` | `Surface Colors/outline` |
| `Answer Option Tokens/selected - background` | `primary-container` |
| `Answer Option Tokens/radius` | `radius/12` |
| `Answer Option Tokens/padding` | `spacing/16` |
| `Answer Option Tokens/selected - foreground` | `on-primary-container` |
| `Answer Option Tokens/selected - border` | `primary` |
| `Card Tokens/background` | `Surface Colors/surface-container` |
| `Card Tokens/radius` | `radius/12` |
| `Card Tokens/padding` | `spacing/16` |
| `Card Tokens/gap` | `spacing/8` |

O grupo `Sucess` mantém a grafia do Figma. Em Dart, use os nomes semânticos convencionais. `Button Tokens/Cor` é legado e está fora da especificação dos widgets. `Card Tokens/radius` resolve para 12 e foi preservado. Os cards novos usam `radius/16` diretamente.

## Tipografia

| Estilo | Família | Tamanho | Peso | Linha |
|---|---|---:|---:|---:|
| Display/Large | Space Grotesk | 48 | 700 | 56 |
| Display/Medium | Space Grotesk | 40 | 700 | 48 |
| Display/Small | Space Grotesk | 36 | 600 | 44 |
| Headline/Large | Space Grotesk | 32 | 600 | 40 |
| Headline/Medium | Space Grotesk | 28 | 600 | 36 |
| Headline/Small | Space Grotesk | 24 | 600 | 32 |
| Title/Large | Space Grotesk | 22 | 600 | 28 |
| Title/Medium | Inter | 16 | 600 | 24 |
| Title/Small | Inter | 14 | 600 | 20 |
| Body/Large | Inter | 16 | 400 | 24 |
| Body/Medium | Inter | 14 | 400 | 20 |
| Body/Small | Inter | 12 | 400 | 18 |
| Label/Large | Inter | 14 | 600 | 20 |
| Label/Medium | Inter | 12 | 500 | 16 |
| Label/Small | Inter | 11 | 500 | 16 |
| Code/Default | JetBrains Mono | 14 | 400 | 22 |

Use espaçamento entre letras e parágrafos igual a zero. Para reproduzir a altura de linha em Flutter, use a razão altura/tamanho no `TextStyle`. Inclua os pesos das três famílias em assets. Space Grotesk 600 usa o eixo variável `wght`. O código deve respeitar quebras e indentação, permitir seleção quando apropriado e acomodar linhas extensas sem cortar conteúdo.

## Espaçamento e geometria

- Espaçamento: 4, 8, 12, 16, 24, 32, 40, 48, 64. Use 16 para margens laterais e cards, 24 ou 32 entre seções.
- Raio: 0, 4, 8, 12, 16, 24, 32 e circular. O token de zero está nomeado `radius/o` no arquivo. Use 12 para botões e alternativas, 16 para cards, 8 para filtros e 24 para diálogos.
- Ícones Lucide outlined: 16, 20, 24, 32, 48, 64. Use 24 como referência e 16 ou 20 para composição compacta. Preservar vetores, traços consistentes e semântica da ação.
- Alvos de toque: mínimo de 48 × 48 dp. Garanta foco visível, ordem de leitura, nomes acessíveis, escalonamento de texto, SafeArea e rolagem. Teste com TalkBack nos dois temas.
- Contraste: 4,5:1 para texto normal e 3:1 para texto grande e elementos gráficos funcionais. O texto de feedback usa `on-surface`. Ícone, rótulo e estado comunicam a classificação juntos.
- Progresso: trilho com 8 dp e raio 8. A largura preenchida representa uma fração do trilho, conforme dados confirmados.

## Contrato dos widgets

| Componente | Especificação |
|---|---|
| Button | Primary com primary/onPrimary; Secondary com contorno outline e texto onSurface; Destructive com dangerContainer/onDangerContainer; Text com primary. Estados Default, Pressed, Focused e Disabled. Pressed aplica superfície elevada ou container da ação; Focused usa contorno de 2 dp; Disabled usa surfaceContainerHigh/onSurfaceVariant. Altura mínima 48, paddings 16 horizontal e 12 vertical; ícones opcionais e rótulo editável. |
| Icon Button | Área de 48 × 48, raio 12, glyph Lucide e descrição semântica. Default, Pressed, Focused e Disabled; mantém foco distinto e ação desabilitada sem callback. |
| Answer Option | Default, Selected, Correct, Incorrect e Disabled. Tile expansível, padding 16 e raio 12. Default usa os tokens de alternativa. Selected usa primaryContainer/onPrimaryContainer e contorno primary. Correct e Incorrect usam containers, contornos e rótulos próprios. Estados de correção exclusivos da revisão. |
| Assessment Progress | Questão atual, total e percentual textual. Barra determinada por respostas confirmadas ÷ 24, com valor acessível independente do número atual da questão. |
| Question Card | Enunciado com altura intrínseca, padding 16, raio 16. Code Block opcional. |
| Code Block | JetBrains Mono 14/22, superfície alta, raio 8, padding 12, números de linha opcionais. Preserve indentação no texto original. |
| Competency Card | Ícone, nome, acertos de três, barra por proporção e indicador de desempenho. Use rótulo e ícone além de cor. Exponha pontuação e percentual na semântica; regras completas em `regras-de-negocio.md`. |
| Feedback Indicator | Success, Warning, Danger e Info. Ícone de estado e rótulo em onSurface. |
| Filter Chip | Default, Selected e Disabled. Altura de toque 48, raio 8. Selected usa primaryContainer e sinal de seleção. Permita Wrap com ampliação de texto. |
| Review Item | Correct e Incorrect. Enunciado resumido ou identificação, competência, rótulo de resultado e ícone. Abrir detalhes da questão correspondente. |
| Recommendation Item | Collapsed e Expanded. Preserve título, mostre ou oculte a descrição e exponha expanded ao leitor de tela. |
| Confirmation Dialog | Título, descrição, ação principal e secundária; raio 24. Cancelar preserva a tentativa. Confirmar descarta a tentativa e retorna à Home. |
| Empty State | Ícone, título explicativo e orientação de recuperação. Use uma ação acessível para limpar filtros. |

Veja [handoff do Figma](figma-handoff.md), [decisões de UX](ux-ui.md) e [regras de negócio](regras-de-negocio.md).
