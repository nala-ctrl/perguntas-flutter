# Raciova

Aplicativo Android-first em pt-BR para diagnóstico educacional offline de lógica. Comece por PROJECT_STATUS.md e docs/backlog-tecnico.md. Consulte requisitos e regras de negócio antes de UX, escopo, design/handoff, decisões técnicas e código. Registre divergências.

Organize por funcionalidade. Assessment possui banco, sessão e resultado em Dart puro. Diagnosis e Review consomem o resultado concluído. Mantenha interações locais na apresentação e use os papéis semânticos do tema Ember. Preserve tipos explícitos nas fronteiras, coleções imutáveis e pseudocódigo consistente.

Use o SDK instalado e o lockfile. Justifique dependências com documentação, compatibilidade, manutenção e licença. Preserve a execução offline, a privacidade, o package Dart e os identificadores Android. Histórico, sincronização e retomada após encerrar o processo ficam fora desta entrega.

Trabalhe em develop e preserve alterações locais e a tag de baseline. Deixe commits para autorização explícita e sugira mensagens Conventional Commits. Publicação, push, reescrita de histórico e merge em main exigem orientação da proprietária.

Valide com `dart format lib test integration_test`, `flutter analyze`, `flutter test`, `flutter build apk --debug` e `flutter test integration_test -d ID_ANDROID`. Verifique 320, 390 e 430 dp, texto ampliado e semântica. Registre separadamente validações manuais em Android.

Considere pronta a funcionalidade integrada com dados reais, estados e navegação cobertos, análise limpa, conformidade visual verificada e documentação atualizada. Atualize status e backlog conforme a evidência.
