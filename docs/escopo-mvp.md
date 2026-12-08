# Raciova — Escopo do MVP

## 1. Objetivo

Desenvolver uma primeira versão funcional do Raciova, capaz de realizar uma avaliação diagnóstica geral de lógica de programação, identificar dificuldades por competência e apresentar recomendações de estudo.

O MVP deverá permitir a validação inicial da proposta de valor do produto com estudantes de programação.

## 2. Características da primeira versão

- Plataforma mobile.
- Desenvolvimento em Flutter e Dart.
- Interface em português brasileiro.
- Funcionamento offline.
- Avaliação diagnóstica geral.
- Banco local de 24 questões.
- Oito competências avaliadas.
- Três questões por competência.
- Feedback apresentado após a conclusão da avaliação.
- Diagnóstico baseado em regras previamente definidas.
- Ausência de autenticação e serviços externos.

## 3. Priorização das funcionalidades

As funcionalidades foram classificadas utilizando o método MoSCoW.

### 3.1. Must Have — Essenciais

Funcionalidades indispensáveis para a entrega do MVP.

| ID | Funcionalidade | Descrição |
|---|---|---|
| F01 | Tela inicial | Apresentar o aplicativo e permitir iniciar uma avaliação. |
| F02 | Introdução à avaliação | Explicar a finalidade, duração estimada e funcionamento da avaliação. |
| F03 | Banco de questões | Disponibilizar 24 questões de lógica de programação. |
| F04 | Seleção de alternativas | Permitir a escolha de uma alternativa por questão. |
| F05 | Barra de progresso | Informar o andamento da avaliação. |
| F06 | Registro das respostas | Armazenar as alternativas selecionadas durante a sessão. |
| F07 | Diagnóstico por competência | Calcular e apresentar o desempenho individual por competência. |
| F08 | Recomendações de estudo | Sugerir conteúdos com base nas dificuldades identificadas. |
| F09 | Revisão das respostas | Apresentar respostas escolhidas, respostas corretas e explicações. |
| F10 | Reiniciar avaliação | Permitir a realização de uma nova avaliação. |

### 3.2. Should Have — Importantes

Funcionalidades relevantes, mas que não impedem a entrega do MVP.

| ID | Funcionalidade | Descrição |
|---|---|---|
| F11 | Tema claro e escuro | Oferecer diferentes modos de aparência. |
| F12 | Navegação entre questões | Permitir retornar às questões anteriores antes de finalizar a avaliação. |

### 3.3. Could Have — Desejáveis

Funcionalidades que poderão ser implementadas conforme a disponibilidade de tempo e recursos.

| ID | Funcionalidade | Descrição |
|---|---|---|
| F13 | Histórico de avaliações | Armazenar resultados anteriores para acompanhamento da evolução. |
| F14 | Questões aleatórias | Variar a ordem ou seleção das questões. |
| F15 | Avaliação incompleta | Permitir salvar o progresso e continuar posteriormente. |

### 3.4. Won't Have — Fora do MVP

As seguintes funcionalidades não fazem parte do escopo da primeira versão:

- Cadastro e autenticação de usuários.
- Banco de dados online.
- Sincronização entre dispositivos.
- Inteligência artificial.
- Ranking de estudantes.
- Conquistas, níveis e gamificação.

## 4. Conteúdo educacional

A avaliação será composta pelas seguintes competências:

| Competência | Quantidade |
|---|---:|
| Variáveis e tipos de dados | 3 |
| Operadores e expressões | 3 |
| Estruturas condicionais | 3 |
| Estruturas de repetição | 3 |
| Funções e escopo | 3 |
| Estruturas de dados básicas | 3 |
| Algoritmos e resolução de problemas | 3 |
| Interpretação de código e Debug | 3 |
| **Total** | **24** |

As questões deverão avaliar compreensão conceitual, interpretação de algoritmos, identificação de erros e resolução de problemas.

O conteúdo deverá ser independente de uma linguagem de programação específica, utilizando pseudocódigo quando necessário.

## 5. Fluxo principal

1. O usuário acessa a tela inicial.
2. O usuário inicia uma avaliação.
3. O aplicativo apresenta as instruções.
4. O usuário responde às 24 questões.
5. O aplicativo registra as respostas.
6. O aplicativo finaliza a avaliação.
7. O sistema calcula o desempenho por competência.
8. O usuário visualiza seu diagnóstico.
9. O usuário recebe recomendações de estudo.
10. O usuário pode revisar as questões respondidas.
11. O usuário pode iniciar uma nova avaliação.

## 6. Restrições do MVP

- A avaliação deverá funcionar sem conexão com a internet.
- As questões serão disponibilizadas localmente.
- O diagnóstico não dependerá de inteligência artificial.
- O feedback de acertos e erros não será apresentado durante a avaliação.
- O desenvolvimento deverá priorizar simplicidade, legibilidade e manutenibilidade.
- A arquitetura deverá ser proporcional à complexidade do produto.

## 7. Critérios de conclusão

O MVP será considerado funcional quando:

- As dez funcionalidades essenciais estiverem implementadas.
- O usuário conseguir completar a avaliação sem interrupções causadas por erros.
- As respostas forem registradas corretamente.
- O diagnóstico for calculado corretamente para todas as competências.
- As recomendações corresponderem ao desempenho apresentado.
- O usuário conseguir revisar as respostas.
- Uma nova avaliação puder ser iniciada sem reutilizar indevidamente os dados da avaliação anterior.
- A aplicação funcionar offline.
- Não existirem erros na análise estática do código.
- Os principais fluxos possuírem testes automatizados.
- A documentação do projeto estiver atualizada.

## 8. Limitações

A avaliação possui apenas três questões por competência, oferecendo um diagnóstico preliminar do desempenho do estudante.

Os resultados não representam uma certificação de conhecimento ou comprovação de capacidade profissional.

As regras de diagnóstico e a qualidade das questões deverão ser avaliadas e refinadas por meio de testes e feedback de usuários.

## 9. Controle de escopo

Novas funcionalidades deverão ser avaliadas considerando:

- Alinhamento com a proposta de valor.
- Necessidades do público-alvo.
- Complexidade técnica.
- Impacto sobre o prazo de desenvolvimento.
- Benefício para a experiência do usuário.

Funcionalidades que não sejam indispensáveis para a validação inicial do produto deverão ser direcionadas ao backlog de versões futuras.
