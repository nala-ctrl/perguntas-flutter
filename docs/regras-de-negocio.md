# Raciova — Regras de Negócio

## 1. Objetivo

Este documento estabelece as regras de negócio responsáveis pelo funcionamento da avaliação diagnóstica, pelo processamento das respostas, pela classificação do desempenho e pela geração de recomendações de estudo.

As regras deverão ser respeitadas independentemente da implementação técnica ou da interface utilizada.

## 2. Regras do banco de questões

| ID | Regra |
|---|---|
| RN01 | A avaliação deve possuir exatamente 24 questões. |
| RN02 | A avaliação deve contemplar oito competências de lógica de programação. |
| RN03 | Cada competência deve possuir exatamente três questões. |
| RN04 | Cada questão deve possuir um identificador único. |
| RN05 | Cada questão deve estar associada a uma competência principal. |
| RN06 | Cada questão deve possuir quatro alternativas distintas. |
| RN07 | Apenas uma alternativa por questão deve ser considerada correta. |
| RN08 | Cada questão deve possuir uma explicação educativa da resposta correta. |
| RN09 | O conteúdo deve ser independente de uma linguagem de programação específica. |
| RN10 | Todas as questões devem possuir o mesmo peso na avaliação de sua competência. |

## 3. Regras da avaliação

| ID | Regra |
|---|---|
| RN11 | A avaliação deve começar na primeira questão, sem respostas previamente selecionadas. |
| RN12 | O estudante deve poder selecionar apenas uma alternativa por questão. |
| RN13 | O estudante pode modificar sua seleção antes de confirmar a resposta. |
| RN14 | O avanço para a próxima questão depende da confirmação de uma alternativa. |
| RN15 | Cada resposta confirmada deve estar associada ao identificador da questão correspondente. |
| RN16 | Uma questão não pode possuir mais de uma resposta registrada na mesma avaliação. |
| RN17 | As respostas devem permanecer disponíveis durante a sessão ativa. |
| RN18 | A avaliação não deve revelar acertos, erros, gabaritos ou explicações antes de sua conclusão. |
| RN19 | A avaliação somente será considerada concluída após a confirmação das 24 respostas. |
| RN20 | A avaliação não deve possuir limite obrigatório de tempo. |
| RN21 | O progresso deve corresponder à quantidade de questões respondidas e confirmadas. |

### 3.1. Navegação entre questões

No núcleo essencial do MVP, a avaliação poderá utilizar navegação exclusivamente sequencial.

Caso a funcionalidade de retorno às questões anteriores seja implementada, a resposta anteriormente registrada deverá ser recuperada.

Ao confirmar uma nova alternativa para uma questão já respondida, o sistema deverá substituir a resposta anterior, sem duplicar seu registro.

## 4. Regras de correção

| ID | Regra |
|---|---|
| RN22 | Uma resposta será considerada correta quando corresponder à alternativa correta da questão. |
| RN23 | Uma resposta será considerada incorreta quando não corresponder à alternativa correta. |
| RN24 | Cada resposta correta corresponde a um acerto na competência associada. |
| RN25 | Cada resposta incorreta corresponde a um erro na competência associada. |
| RN26 | Respostas incorretas não devem gerar pontuação negativa. |
| RN27 | Cada questão deve contribuir apenas uma vez para o resultado da avaliação. |

## 5. Regras de cálculo do diagnóstico

### RN28 — Agrupamento por competência

O sistema deve agrupar as respostas de acordo com as competências associadas às questões.

### RN29 — Contabilização

Para cada competência, o sistema deverá identificar:

- Quantidade total de questões.
- Quantidade de respostas corretas.
- Quantidade de respostas incorretas.
- Percentual de aproveitamento.

### RN30 — Cálculo percentual

O percentual de aproveitamento deverá ser calculado utilizando a seguinte fórmula:

**Aproveitamento = (Quantidade de acertos / Total de questões da competência) × 100**

Exemplo:

- Competência: Funções e escopo.
- Total de questões: 3.
- Acertos: 2.
- Erros: 1.
- Aproveitamento: aproximadamente 66,7%.

### RN31 — Precisão

Os cálculos deverão considerar os valores originais, sem arredondamentos intermediários.

O arredondamento deverá ser utilizado apenas para apresentação visual, com até uma casa decimal.

### RN32 — Consistência

A soma dos acertos e erros de cada competência deverá corresponder ao total de questões associadas.

O sistema não deverá gerar um diagnóstico válido caso existam respostas ausentes, duplicadas ou inválidas.

## 6. Regras de classificação

### RN33 — Faixas de desempenho

| Aproveitamento | Classificação |
|---|---|
| De 0% a menos de 50% | Prioridade de estudo |
| De 50% a menos de 80% | Necessita revisão |
| De 80% a 100% | Bom desempenho |

### RN34 — Independência das competências

Cada competência deverá ser classificada individualmente.

Um bom desempenho em determinada competência não deverá compensar um desempenho insuficiente em outra.

### RN35 — Limitações do diagnóstico

As classificações representam exclusivamente o desempenho apresentado nas questões realizadas.

O sistema não deverá apresentar seus resultados como certificação de conhecimento, comprovação de domínio técnico ou avaliação definitiva da capacidade profissional.

## 7. Regras de recomendações de estudo

### RN36 — Recomendações por competência

Cada competência deverá possuir recomendações de estudo previamente definidas.

### RN37 — Priorização

As competências com menor aproveitamento deverão receber maior prioridade de estudo.

### RN38 — Ordenação

As competências deverão ser ordenadas do menor para o maior percentual de aproveitamento na apresentação das prioridades.

Em caso de empate, deverá ser preservada a ordem original das competências.

### RN39 — Adequação das recomendações

| Classificação | Recomendação |
|---|---|
| Prioridade de estudo | Revisar os fundamentos e realizar exercícios introdutórios. |
| Necessita revisão | Revisar os erros e praticar exercícios direcionados. |
| Bom desempenho | Consolidar o conhecimento por meio de atividades práticas. |

### RN40 — Diagnóstico satisfatório

Caso todas as competências apresentem bom desempenho, o sistema deverá recomendar atividades práticas e aprofundamento dos conhecimentos.

### RN41 — Geração local

As recomendações deverão ser geradas localmente, utilizando regras predefinidas, sem dependência de serviços externos ou inteligência artificial.

## 8. Regras de apresentação dos resultados

| ID | Regra |
|---|---|
| RN42 | O diagnóstico deverá apresentar todas as oito competências avaliadas. |
| RN43 | Cada competência deverá apresentar a quantidade de acertos, o percentual e sua classificação. |
| RN44 | O sistema deverá destacar os assuntos prioritários para estudo. |
| RN45 | As classificações deverão ser identificadas por textos, não exclusivamente por cores. |
| RN46 | O estudante deverá conseguir consultar a revisão das 24 questões após concluir a avaliação. |
| RN47 | A revisão deverá apresentar a resposta selecionada, a resposta correta, a explicação e a competência associada. |

## 9. Regras de reinicialização

| ID | Regra |
|---|---|
| RN48 | O estudante deverá poder iniciar uma nova avaliação após consultar o diagnóstico. |
| RN49 | Uma nova avaliação deverá reinicializar o índice da questão atual. |
| RN50 | As alternativas selecionadas anteriormente deverão ser removidas da nova sessão. |
| RN51 | Os registros de respostas da sessão anterior não deverão interferir na nova avaliação. |
| RN52 | Os resultados calculados anteriormente não deverão ser reutilizados como resultados da nova sessão. |
| RN53 | O banco de questões deverá permanecer disponível após a reinicialização. |

## 10. Exemplo de diagnóstico

| Competência | Acertos | Aproveitamento | Classificação |
|---|---:|---:|---|
| Variáveis e tipos de dados | 3/3 | 100% | Bom desempenho |
| Operadores e expressões | 2/3 | 66,7% | Necessita revisão |
| Estruturas condicionais | 3/3 | 100% | Bom desempenho |
| Estruturas de repetição | 2/3 | 66,7% | Necessita revisão |
| Funções e escopo | 1/3 | 33,3% | Prioridade de estudo |
| Estruturas de dados básicas | 1/3 | 33,3% | Prioridade de estudo |
| Algoritmos e resolução de problemas | 2/3 | 66,7% | Necessita revisão |
| Interpretação de código e Debug | 0/3 | 0% | Prioridade de estudo |

### Resumo

- Total de questões: 24.
- Total de acertos: 14.
- Total de erros: 10.
- Aproveitamento geral: aproximadamente 58,3%.
- Competências com bom desempenho: 2.
- Competências que necessitam de revisão: 3.
- Competências prioritárias: 3.

### Ordem recomendada de estudo

1. Interpretação de código e Debug.
2. Funções e escopo.
3. Estruturas de dados básicas.
4. Operadores e expressões.
5. Estruturas de repetição.
6. Algoritmos e resolução de problemas.

As competências com bom desempenho poderão receber sugestões de aprofundamento.

## 11. Restrições do MVP

- Não utilizar pontuações competitivas.
- Não apresentar rankings.
- Não utilizar sistemas de recompensas.
- Não depender de conexão com a internet.
- Não depender de inteligência artificial.
- Não exigir identificação ou cadastro do estudante.
- Não exigir persistência permanente dos resultados no núcleo essencial.

## 12. Validação das regras

As regras de negócio deverão ser verificadas por meio de testes unitários, testes de widgets e testes manuais.

Deverão ser contemplados, principalmente:

- Avaliações com todas as respostas corretas.
- Avaliações com todas as respostas incorretas.
- Avaliações com resultados variados.
- Limites das faixas de classificação.
- Tentativas de finalizar avaliações incompletas.
- Registros duplicados ou inválidos.
- Substituição de respostas, quando disponível.
- Ordenação das prioridades de estudo.
- Reinicialização da avaliação.
- Consistência entre diagnóstico e respostas registradas.

## 13. Controle de alterações

As regras poderão ser revisadas conforme a evolução do produto, os resultados dos testes de software e o feedback dos estudantes.

As faixas de classificação e a quantidade de questões constituem critérios iniciais do MVP e não possuem validação científica ou psicométrica.

Alterações deverão ser documentadas e acompanhadas de atualizações nos testes correspondentes.
