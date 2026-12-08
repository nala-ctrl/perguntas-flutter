# Flutter no Raciova

| Conceito | Exemplo do projeto | Pergunta para guiar a leitura |
|---|---|---|
| Composição e callbacks | HomeScreen recebe onStart e onToggleTheme | Quem escolhe a próxima rota? |
| Estado efêmero | AssessmentScreen e ReviewScreen | Que estado precisa durar além de uma reconstrução? |
| Tema Material 3 | emberTheme e FeedbackColors | Como a mesma árvore muda contornos, texto e estados entre claro e escuro? |
| Constraints e rolagem | SafeArea, ConstrainedBox e SingleChildScrollView em ScreenBody | Onde textos longos podem aumentar a altura da página? |
| Semântica | Heading e AnswerOption | Como o leitor identifica a alternativa selecionada? |
| Navigator | RaciovaApp e QuestionDetailScreen | Compare o tempo de vida da revisão com o da avaliação concluída. |
| Interceptação de retorno | PopScope em AssessmentScreen | Quando o resultado do diálogo autoriza descartar? |
| Assets e localização | pubspec.yaml e MaterialApp | Quais recursos a instalação leva para funcionar em português e offline? |
| Testes de widgets | press em test/support/journey.dart | Por que tornar o elemento visível antes de tocar? |
