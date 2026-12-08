# Raciova — UX/UI Design

## 1. Objetivo

Este documento estabelece os princípios de experiência do usuário, a arquitetura da informação, os fluxos de navegação e as diretrizes de interface do Raciova.

## 2. Público-alvo

Estudantes de programação que possuem conhecimentos teóricos iniciais e desejam identificar dificuldades, consolidar fundamentos e desenvolver autonomia técnica.

## 3. Princípios de experiência

- Minimalismo.
- Clareza das informações.
- Consistência visual e comportamental.
- Prevenção de erros.
- Acessibilidade.
- Controle das ações pelo usuário.
- Comunicação educativa.
- Foco na aprendizagem.

## 4. Arquitetura da informação

O MVP utilizará uma arquitetura de navegação linear, sem barra inferior de navegação ou menu lateral.

A aplicação será composta por cinco telas principais e uma interface secundária.

| ID | Interface | Finalidade |
|---|---|---|
| UI01 | HomeScreen | Apresentação do produto. |
| UI02 | InstructionsScreen | Instruções da avaliação. |
| UI03 | AssessmentScreen | Realização da avaliação. |
| UI04 | DiagnosisScreen | Diagnóstico e recomendações. |
| UI05 | ReviewScreen | Central de revisão das respostas. |
| UI06 | QuestionDetailScreen | Correção detalhada de uma questão. |

## 5. Jornada do usuário

1. Conhecer a proposta do Raciova.
2. Consultar as instruções.
3. Realizar a avaliação diagnóstica.
4. Identificar dificuldades por competência.
5. Consultar recomendações de estudo.
6. Revisar questões e explicações.
7. Direcionar os estudos.
8. Realizar uma nova avaliação, quando desejar.

A jornada foi elaborada com base em hipóteses de comportamento e deverá ser validada com usuários reais.

## 6. Especificações das interfaces

### 6.1. UI01 — Home

**Layout aprovado:** minimalista.

Elementos principais:

- Identidade visual do Raciova.
- Nome do aplicativo.
- Slogan.
- Descrição da proposta de valor.
- Botão de iniciar avaliação.
- Quantidade de questões.
- Quantidade de competências.
- Duração estimada.

A ação principal deverá encaminhar o estudante à tela de instruções.

### 6.2. UI02 — Instruções

**Layout aprovado:** lista objetiva.

As instruções deverão ser apresentadas em uma única interface, contendo:

- Objetivo da avaliação.
- Quantidade de questões e competências.
- Duração estimada.
- Seleção de uma alternativa por questão.
- Ausência de limite obrigatório de tempo.
- Feedback ao finalizar.
- Recomendações de estudo.
- Aviso sobre as limitações do diagnóstico.
- Botão para começar a avaliação.

O usuário deverá poder retornar à Home antes de iniciar.

### 6.3. UI03 — Avaliação

**Layout aprovado:** Card Educacional.

Elementos principais:

- Cabeçalho.
- Ação de saída.
- Número da questão atual.
- Indicador de progresso.
- Cartão contendo o enunciado.
- Bloco de pseudocódigo, quando necessário.
- Quatro alternativas organizadas verticalmente.
- Botão de confirmação.

A tela deverá ser reutilizada para apresentar as 24 questões.

Nenhuma informação sobre a correção das respostas deverá ser apresentada durante a avaliação.

O botão de confirmação deverá permanecer desabilitado enquanto nenhuma alternativa estiver selecionada.

Na última questão, o botão deverá apresentar a ação de finalizar a avaliação.

### 6.4. UI04 — Diagnóstico

**Layout aprovado:** modelo híbrido de categorias e recomendações.

O diagnóstico deverá apresentar:

- Resumo das classificações.
- Competências prioritárias para estudo.
- Competências que necessitam de revisão.
- Competências com bom desempenho.
- Quantidade de acertos por competência.
- Percentual de aproveitamento.
- Recomendações expansíveis.
- Resumo geral da avaliação.
- Acesso à Central de Revisão.
- Opção de iniciar uma nova avaliação.

A interface deverá utilizar divulgação progressiva, permitindo acessar recomendações detalhadas conforme a necessidade do estudante.

As competências deverão ser apresentadas conforme as regras de priorização estabelecidas no documento de regras de negócio.

### 6.5. UI05 — Central de Revisão

**Layout aprovado:** lista com filtros.

Elementos principais:

- Resumo de acertos e erros.
- Filtro por desempenho.
- Filtro por competência.
- Quantidade de questões encontradas.
- Lista resumida das questões.
- Indicação de acerto ou erro.
- Acesso aos detalhes de cada questão.

Os filtros deverão funcionar individualmente ou de maneira combinada.

As seleções deverão ser preservadas quando o estudante retornar dos detalhes de uma questão.

Quando não houver resultados, a interface deverá apresentar uma mensagem informativa e permitir limpar os filtros.

### 6.6. UI06 — Detalhes da questão

Elementos principais:

- Identificação da questão.
- Competência associada.
- Enunciado.
- Pseudocódigo, quando necessário.
- Todas as alternativas.
- Identificação da resposta selecionada.
- Identificação da alternativa correta.
- Explicação educativa.
- Ação de retorno à Central de Revisão.

A revisão deverá permitir compreender o raciocínio necessário para chegar à resposta correta.

## 7. Estados dos componentes

### 7.1. Alternativas durante a avaliação

- Disponível.
- Selecionada.

Os estados de acerto e erro não deverão ser apresentados durante a avaliação.

### 7.2. Alternativas durante a revisão

- Alternativa correta.
- Alternativa incorreta selecionada.
- Alternativa correta selecionada.
- Alternativa não selecionada.

### 7.3. Botões

- Habilitado.
- Desabilitado.
- Pressionado.
- Focado, quando aplicável.

### 7.4. Componentes expansíveis

- Recolhido.
- Expandido.

## 8. Fluxos excepcionais

| Situação | Comportamento |
|---|---|
| Nenhuma alternativa selecionada | Desabilitar a ação de confirmação. |
| Confirmações repetidas | Impedir registros duplicados. |
| Tentativa de sair da avaliação | Apresentar diálogo de confirmação. |
| Saída cancelada | Preservar integralmente a sessão atual. |
| Saída confirmada | Descartar as respostas e retornar à Home. |
| Encerramento do aplicativo | Não garantir recuperação da sessão no núcleo essencial do MVP. |
| Nenhum resultado nos filtros | Apresentar estado vazio e opção de limpar filtros. |
| Todas as respostas corretas | Recomendar atividades de aprofundamento. |
| Todas as respostas incorretas | Recomendar revisão dos fundamentos. |
| Banco de questões inválido | Impedir o início da avaliação e informar o problema. |
| Nova avaliação | Reinicializar os dados da sessão anterior e retornar às instruções. |

O salvamento automático de avaliações incompletas permanece como funcionalidade desejável no backlog.

## 9. UX Writing

Os textos deverão ser:

- Objetivos.
- Compreensíveis.
- Educativos.
- Consistentes.
- Orientados à ação.

A comunicação não deverá associar resultados negativos à incapacidade pessoal do estudante.

Classificações utilizadas:

- Prioridade de estudo.
- Necessita revisão.
- Bom desempenho.

As ações deverão utilizar rótulos claros, como:

- Iniciar avaliação.
- Começar avaliação.
- Continuar.
- Finalizar avaliação.
- Revisar respostas.
- Nova avaliação.
- Continuar avaliação.
- Sair e descartar.
- Limpar filtros.

## 10. Acessibilidade

A aplicação deverá considerar as seguintes diretrizes:

- Área de toque mínima de 48 × 48 dp para controles interativos no Android.
- Contraste mínimo de 4,5:1 para textos normais.
- Contraste mínimo de 3:1 para textos grandes.
- Identificação de estados utilizando textos, ícones e cores.
- Compatibilidade com ampliação de texto.
- Descrições semânticas para controles interativos.
- Ordem de leitura e navegação consistente.
- Compatibilidade com o leitor de tela TalkBack.
- Respeito às áreas seguras dos dispositivos.
- Conteúdo rolável quando necessário.

Verifique a acessibilidade nos dois temas. O Figma cobre a referência visual; TalkBack, áreas seguras e a ampliação de texto exigem teste Android.

## 11. Responsividade

As interfaces deverão ser adaptáveis a diferentes dimensões de smartphones.

Larguras iniciais de referência para testes:

- 320 pixels lógicos.
- 390 pixels lógicos.
- 430 pixels lógicos.

Essas dimensões representam cenários de teste, não limites fixos de layout.

Os componentes deverão acomodar enunciados extensos, alternativas longas e ampliação de texto.

## 12. Validação de usabilidade

Os testes deverão verificar se o estudante consegue:

- Compreender a finalidade do aplicativo.
- Iniciar uma avaliação sem auxílio.
- Selecionar e confirmar respostas.
- Identificar seu progresso.
- Cancelar uma saída acidental.
- Compreender as classificações do diagnóstico.
- Encontrar recomendações de estudo.
- Localizar questões utilizando os filtros.
- Consultar explicações.
- Iniciar uma nova avaliação.

Os problemas identificados deverão ser registrados e utilizados para melhorar a experiência.

## 13. UI Design e Design System

A biblioteca e as seis telas de referência estão no Figma em Ember Dark e Ember Light. A direção visual é Developer Dark, com Material 3, Space Grotesk, Inter, JetBrains Mono e ícones Lucide. O símbolo vetorial permanece como proposta.

O protótipo demonstra seleção, confirmação, abandono, diagnóstico, filtros, revisão e retorno. O cenário de revisão abre os detalhes da questão 24. O resultado de 18/24 é fixo. A implementação deve calcular o resultado a partir da tentativa real.

Consulte o [Design System](design-system.md) e o [handoff do Figma](figma-handoff.md) para tokens, componentes, IDs e lacunas de validação.

## 14. Referências

- Flutter — Accessibility: https://docs.flutter.dev/ui/accessibility
- Flutter — UI Design & Styling: https://docs.flutter.dev/ui/accessibility/ui-design-and-styling

## 15. Status da documentação

A arquitetura de navegação e os layouts das interfaces foram definidos durante o planejamento do produto.

As decisões originais de produto permanecem registradas acima. As telas no Figma exemplificam o MVP; a validação de usabilidade com estudantes permanece pendente. A duração estimada prevista no planejamento ainda depende de validação.
