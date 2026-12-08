# Dart no Raciova

| Conceito | Onde observar | Experimento de leitura |
|---|---|---|
| Parâmetros nomeados, final e nulabilidade | Question em lib/features/assessment/domain/models/question.dart | Compare o enunciado obrigatório com codeSnippet opcional. |
| Cópia defensiva | Question e AssessmentResult | Uma lista final ainda aceita alterações em seus elementos. Localize onde a implementação copia e protege a lista. |
| Enum com campos | Competency no mesmo diretório | A ordem de declaração resolve empates no diagnóstico. |
| Map tipado, encapsulamento e getters | AssessmentSession em lib/features/assessment/domain/assessment_session.dart | Acompanhe duas confirmações do mesmo ID e preveja o tamanho do mapa. |
| Factory e construtor privado | AssessmentResult em lib/features/assessment/domain/assessment_result.dart | Identifique em que ponto uma resposta ausente impede a construção do resultado. |
| Coleções, predicados e ordenação | scores e priorities de AssessmentResult | Compare ordem curricular com ordem de estudo. |
| Switch exaustivo | CompetencyScore.performance | Relacione 0, 1, 2 e 3 acertos às três classificações. |
| Records e destructuring | StatPair em lib/core/design_system/layout.dart | Identifique os dois valores de cada estatística. |
| Future e ciclo de vida | Diálogo em assessment_screen.dart | Explique por que o código consulta mounted depois de aguardar a decisão. |
