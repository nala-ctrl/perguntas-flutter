# Guia dos testes

| Arquivo | Comportamento observado |
|---|---|
| test/domain_test.dart | Integridade do catálogo, cópia das opções, entradas inválidas, seleção provisória, reconfirmação e reinício. Tentativas com 0, 24 e 14 acertos verificam totais, classificações e ordem das prioridades. |
| test/widget_test.dart | Habilitação de ações, seleção exclusiva e semântica, foco por teclado na Home, temas, abandono e jornada em 320, 390 e 430 dp com texto a 160%. A Home passa pelas diretrizes automáticas de toque, rótulo e contraste em ambos os temas. |
| test/support/journey.dart | Cenários compartilhados percorrem as seis telas. Uma resposta incorreta gera 23/24. O filtro, a explicação, a limpeza do estado vazio e o reinício são conferidos pela interface. |
| integration_test/journey_test.dart | Executa o fluxo completo e o abandono com o binding conectado ao Android. |

## Executar e investigar

```bash
flutter test test/domain_test.dart
flutter test test/widget_test.dart
flutter devices
flutter test integration_test -d ID_ANDROID
```

Substitua ID_ANDROID pelo identificador listado. Para reproduzir a validação offline, ative modo avião no aparelho de teste antes da jornada. Para investigar uma falha, execute o arquivo com `--plain-name` seguido do nome do cenário. A primeira expectativa ou exceção indica o comportamento que divergiu.

## Roteiro manual em Android físico

1. Com TalkBack ligado, navegue pela ordem de leitura de cada tela. Escute a alternativa selecionada, o progresso confirmado e os rótulos de acerto e erro nos detalhes. Verifique se o foco volta ao item da lista.
2. Aumente a fonte e o tamanho de exibição. Role até o final de um código e de uma questão longa. Verifique o acesso às ações nos dois temas e no diálogo de abandono.
3. Use o gesto de voltar durante a tentativa, cancele e confira o rascunho. Com teclado externo, confira foco visível e ativação de opções, filtros e recomendações.
4. Em modo avião, termine uma tentativa e revise uma resposta. Observe fluidez em hardware físico. Registre modelo, Android, tema, configuração, resultado e falhas em PROJECT_STATUS.md.
5. Em sessão com estudantes, observe entendimento das instruções e recomendações e meça o tempo de conclusão para subsidiar a estimativa de duração.
