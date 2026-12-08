# Decisões técnicas

## Sessão e resultado

A tentativa exige rascunho, substituição ao voltar e fechamento após 24 confirmações. Assessment possui Question, Competency, AssessmentSession e AssessmentResult. A sessão associa o identificador da questão ao índice escolhido. O resultado copia as respostas em ordem e agrega acertos por competência. A ordenação de prioridades usa a ordem declarada do enum para empates. O arredondamento pertence à apresentação.

Consideramos um estado global compartilhado e persistência local. A tentativa vive em uma única rota, por isso setState acompanha as mutações da sessão em Dart puro. Revisão e diagnóstico recebem um resultado imutável. Encerrar o processo encerra a tentativa. Iniciar outra cria uma sessão a partir do mesmo banco.

## Conteúdo e apresentação

O banco em Dart permite verificar tipos na compilação e validar a distribuição por testes. JSON adicionaria desserialização e caminhos de erro para um catálogo fixo distribuído com o app. A revisão reutiliza QuestionCard e AnswerOption da apresentação de Assessment. A navegação fica na composição do aplicativo com Navigator do SDK. Detalhes usam uma rota sobre a central, preservando filtros e rolagem. A rota concluída sai da pilha.

## Recursos locais

O SDK instalado fornece flutter_localizations para os controles Material em pt-BR e integration_test para automação Android. Ambos acompanham a versão e licença BSD do Flutter. Não houve atualização do SDK. O asset Cupertino anterior saiu junto com a interface demonstrativa. Fontes e ícones locais evitam carregamento remoto e pacotes adicionais em execução. Documentação consultada: [localização](https://docs.flutter.dev/ui/internationalization), [integração](https://docs.flutter.dev/testing/integration-tests) e [Lucide Static](https://lucide.dev/guide/static).

Space Grotesk usa os cortes 600 e 700 do pacote otf-space-grotesk. Inter usa a fonte variável do Google Fonts. JetBrains Mono Regular acompanha o JetBrains Runtime do Android Studio. Lucide usa a fonte de lucide-static 0.468.0 e os codepoints do CSS dessa versão. As licenças OFL, ISC e MIT acompanham os assets em assets/licenses/. O símbolo provisório foi exportado dos dois componentes de marca da Home em resolução 3×. A origem continua editável no Figma.

## Divergências resolvidas

- O token legado Button Tokens/Cor não tem papel no contrato dos widgets. Botões usam os pares primary/onPrimary. Cards novos usam 16 dp segundo o handoff; o alias legado de 12 dp permanece documentado na referência.
- A estimativa de duração solicitada em RF02 depende de medição com estudantes. A interface comunica a ausência de limite, conforme o handoff. Uma estimativa numérica continua pendente de evidência.
- A Home acomoda a troca de tema ao lado da marca. Ambos os temas reaproveitam o mesmo layout. A preferência dura enquanto o processo estiver ativo.
- Diagnóstico e revisão exibem percentuais, acertos e contagem filtrada calculados. O exemplo 18/24 do protótipo serve para inspeção visual. As classificações descrevem o desempenho observado nas três questões de cada competência.
