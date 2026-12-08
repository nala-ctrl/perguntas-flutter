# Raciova — Engenharia de Requisitos

## 1. Objetivo

Este documento estabelece os requisitos funcionais e não funcionais do Raciova, orientando o desenvolvimento, a validação e os testes da primeira versão do produto.

Os requisitos foram elaborados com base na visão do produto e no escopo do MVP.

## 2. Atores do sistema

### 2.1. Estudante

Usuário principal da aplicação, responsável por:

- Iniciar avaliações.
- Responder às questões.
- Consultar o diagnóstico.
- Revisar respostas.
- Consultar recomendações de estudo.
- Realizar novas avaliações.

O MVP não possuirá contas de usuário nem diferentes níveis de permissão.

## 3. Requisitos funcionais essenciais

### RF01 — Tela inicial

**Prioridade:** Essencial
**Funcionalidade relacionada:** F01

O sistema deve apresentar uma tela inicial contendo a identidade do Raciova, sua finalidade e uma opção para iniciar a avaliação diagnóstica.

**Critério de aceitação:** ao selecionar a opção de iniciar, o usuário deve ser encaminhado às instruções da avaliação.

### RF02 — Instruções da avaliação

**Prioridade:** Essencial
**Funcionalidade relacionada:** F02

O sistema deve apresentar informações sobre:

- Objetivo da avaliação.
- Quantidade de questões.
- Competências avaliadas.
- Duração estimada.
- Funcionamento do diagnóstico.
- Momento de apresentação do feedback.

**Critério de aceitação:** o usuário deve conseguir consultar as instruções antes de iniciar o questionário.

### RF03 — Disponibilização das questões

**Prioridade:** Essencial
**Funcionalidade relacionada:** F03

O sistema deve disponibilizar uma avaliação composta por 24 questões de lógica de programação, distribuídas igualmente entre oito competências.

Cada questão deverá possuir:

- Identificador único.
- Enunciado.
- Competência associada.
- Alternativas.
- Identificação da alternativa correta.
- Explicação da resposta correta.

O enunciado poderá conter trechos de pseudocódigo.

**Critério de aceitação:** o banco de questões deve possuir exatamente três questões para cada competência, totalizando 24 questões.

### RF04 — Seleção de alternativas

**Prioridade:** Essencial
**Funcionalidade relacionada:** F04

O sistema deve permitir que o usuário selecione uma alternativa por questão.

A alternativa selecionada deve possuir uma indicação visual de seleção.

O usuário poderá alterar sua escolha antes de confirmar e avançar.

**Critério de aceitação:** apenas uma alternativa poderá permanecer selecionada por questão.

### RF05 — Acompanhamento do progresso

**Prioridade:** Essencial
**Funcionalidade relacionada:** F05

O sistema deve apresentar o número da questão atual, a quantidade total de questões e uma barra de progresso.

**Critério de aceitação:** ao confirmar uma resposta, o indicador de progresso deve ser atualizado corretamente.

### RF06 — Registro das respostas

**Prioridade:** Essencial
**Funcionalidade relacionada:** F06

O sistema deve armazenar as respostas confirmadas durante a sessão de avaliação, associando cada alternativa selecionada à sua respectiva questão.

O sistema não deve revelar acertos, erros ou explicações durante a avaliação.

**Critérios de aceitação:**

- Cada questão deve possuir, no máximo, uma resposta registrada.
- O usuário não deve avançar sem selecionar uma alternativa.
- As respostas anteriores devem permanecer disponíveis durante a sessão.
- O diagnóstico somente deverá ser apresentado após a confirmação das 24 respostas.

### RF07 — Diagnóstico por competência

**Prioridade:** Essencial
**Funcionalidade relacionada:** F07

O sistema deve calcular e apresentar o desempenho do usuário individualmente para cada competência.

O diagnóstico deverá considerar a quantidade de acertos e o percentual de aproveitamento.

As classificações serão determinadas pelas regras de negócio estabelecidas para o produto.

**Critérios de aceitação:**

- As oito competências devem aparecer no diagnóstico.
- Os resultados devem corresponder às respostas registradas.
- Três acertos em três questões devem representar 100% de aproveitamento.
- Nenhum acerto deve representar 0% de aproveitamento.

### RF08 — Recomendações de estudo

**Prioridade:** Essencial
**Funcionalidade relacionada:** F08

O sistema deve apresentar recomendações de estudo de acordo com o desempenho do usuário em cada competência.

As recomendações devem ser geradas por regras predefinidas, sem dependência de inteligência artificial.

**Critério de aceitação:** competências com menor desempenho devem receber maior prioridade de revisão, conforme as regras de diagnóstico.

### RF09 — Revisão das respostas

**Prioridade:** Essencial
**Funcionalidade relacionada:** F09

Após finalizar a avaliação, o usuário deve conseguir consultar as questões respondidas.

Para cada questão, o sistema deverá apresentar:

- Enunciado.
- Alternativas disponíveis.
- Alternativa escolhida pelo usuário.
- Alternativa correta.
- Indicação de acerto ou erro.
- Explicação educativa.
- Competência associada.

**Critério de aceitação:** todas as 24 questões devem estar disponíveis para revisão após a conclusão da avaliação.

### Requisitos complementares da Central de Revisão

- O sistema deve permitir filtrar as questões por desempenho: todas, corretas e incorretas.
- O sistema deve permitir filtrar as questões por competência.
- Os filtros devem funcionar individualmente ou de maneira combinada.
- O sistema deve permitir acessar os detalhes de cada questão.
- Os filtros selecionados devem ser preservados ao retornar dos detalhes.
- Caso nenhum resultado corresponda aos filtros, o sistema deve apresentar uma mensagem informativa e permitir limpar os filtros.

**Critério de aceitação:** o estudante deve conseguir localizar, por exemplo, todas as questões incorretas relacionadas à competência Funções e Escopo, consultar suas explicações e retornar à lista filtrada.

### RF10 — Reiniciar avaliação

**Prioridade:** Essencial
**Funcionalidade relacionada:** F10

O sistema deve permitir que o usuário realize uma nova avaliação.

Ao iniciar uma nova sessão, os dados temporários da avaliação anterior devem ser reinicializados.

**Critérios de aceitação:**

- A avaliação deve retornar à primeira questão.
- As alternativas anteriores não devem permanecer selecionadas.
- As respostas e os resultados da sessão anterior não devem interferir no novo diagnóstico.

## 4. Requisitos funcionais complementares

Os requisitos desta seção não são obrigatórios para a entrega do núcleo essencial do MVP.

| ID | Requisito | Prioridade |
|---|---|---|
| RF11 | Permitir a utilização de temas claro e escuro. | Importante |
| RF12 | Permitir retornar às questões anteriores e alterar respostas antes da conclusão. | Importante |
| RF13 | Armazenar e consultar o histórico de avaliações. | Desejável |
| RF14 | Permitir a apresentação de questões em ordem aleatória, preservando a distribuição por competência. | Desejável |
| RF15 | Permitir salvar uma avaliação incompleta e retomá-la posteriormente. | Desejável |

## 5. Requisitos não funcionais

### RNF01 — Disponibilidade offline

O núcleo essencial do aplicativo deve funcionar sem conexão com a internet.

**Verificação:** realizar uma avaliação completa com o dispositivo em modo avião.

### RNF02 — Usabilidade

A interface deve apresentar instruções claras, navegação consistente e feedback visual das interações.

**Verificação:** realizar testes de usabilidade com estudantes do público-alvo.

### RNF03 — Acessibilidade

A aplicação deve apresentar textos legíveis, contraste adequado, identificação acessível dos componentes interativos e suporte à ampliação de texto.

Informações sobre acertos, erros e desempenho não devem depender exclusivamente de cores.

**Verificação:** testar a interface com ampliação de texto, leitor de tela e avaliação de contraste.

### RNF04 — Responsividade

A interface deve adaptar-se a diferentes dimensões de telas de smartphones.

**Verificação:** testar as principais telas em larguras de referência de 320, 390 e 430 pixels lógicos, sem cortes ou sobreposições que impeçam o uso.

### RNF05 — Performance

As interações e transições entre questões devem ocorrer sem travamentos perceptíveis.

**Verificação:** avaliar a execução em um dispositivo Android físico e em ambiente de desenvolvimento.

Metas quantitativas de performance poderão ser definidas após as primeiras medições.

### RNF06 — Manutenibilidade

O código deve possuir responsabilidades bem definidas, nomenclatura consistente e componentes reutilizáveis quando adequado.

A lógica de diagnóstico deve ser separada da apresentação visual, permitindo sua evolução e validação independente.

**Verificação:** realizar revisões de código e manter as decisões técnicas documentadas.

### RNF07 — Privacidade

O núcleo essencial do MVP não deve exigir cadastro, coletar dados pessoais ou transmitir respostas para servidores externos.

**Verificação:** revisar as dependências, permissões e funcionalidades implementadas.

### RNF08 — Confiabilidade

O sistema deve preservar a consistência das respostas e dos resultados durante uma sessão ativa de avaliação.

**Verificação:** testar o fluxo completo, os limites da lista de questões, o cálculo dos resultados e a reinicialização.

A persistência após o encerramento do aplicativo será uma funcionalidade complementar.

### RNF09 — Qualidade de código

O código Dart deve seguir as convenções de formatação da linguagem.

A aplicação não deve possuir erros de análise estática nem falhas nos testes automatizados implementados.

**Verificação:** executar os comandos `dart format`, `flutter analyze` e `flutter test`.

### RNF10 — Consistência visual

A interface deve utilizar Material Design 3 e manter consistência entre cores, tipografia, espaçamentos, componentes e estados de interação.

**Verificação:** comparar as interfaces implementadas com as especificações do Design System do produto.

### RNF11 — Compatibilidade

A primeira versão deverá priorizar a plataforma Android, utilizando Flutter e Dart.

A compatibilidade com outras plataformas poderá ser avaliada posteriormente.

**Verificação:** executar e testar o aplicativo em ambiente Android.

### RNF12 — Idioma e clareza pedagógica

O conteúdo inicial deve ser apresentado em português brasileiro, utilizando linguagem acessível aos estudantes de programação.

O pseudocódigo deverá seguir convenções consistentes, evitando ambiguidades que comprometam a interpretação das questões.

**Verificação:** realizar revisão técnica e pedagógica do banco de questões.

## 6. Restrições

- Não utilizar autenticação no MVP.
- Não depender de banco de dados online.
- Não utilizar inteligência artificial para gerar diagnósticos.
- Não implementar rankings ou sistemas competitivos.
- Não apresentar feedback de correção durante a avaliação.
- Não apresentar o diagnóstico como certificação de domínio técnico.

## 7. Validação dos requisitos

Cada requisito essencial deverá ser validado antes da conclusão do MVP.

A validação será realizada por meio de:

- Testes unitários.
- Testes de widgets.
- Testes de integração, quando necessários.
- Análise estática.
- Testes manuais.
- Revisão do conteúdo educacional.
- Avaliação de usabilidade.

## 8. Controle de alterações

Alterações nos requisitos deverão ser avaliadas considerando seu impacto sobre o escopo, a experiência do usuário, as regras de negócio e a complexidade técnica.

Os requisitos poderão evoluir conforme os resultados dos testes e o feedback dos usuários.
