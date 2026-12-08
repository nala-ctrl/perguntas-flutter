# Estado do Raciova

## Etapa atual

Entrega 06 em validação. As seis telas estão integradas em develop. A sessão começa na Home, termina com diagnóstico calculado e permite revisar a tentativa ou começar outra. O banco offline contém 24 questões, quatro alternativas e três questões por competência.

| Entrega | Resultado disponível |
|---|---|
| 01 · Fundação | Auditoria no commit 9ab6576 com Question local em andamento. Campos preservados no modelo ampliado. Governança, critérios e fronteiras registrados. |
| 02 · Motor | Banco, confirmação por ID, volta à resposta anterior e resultado imutável. Sete testes unitários para integridade, pontuação, substituição e reinício. |
| 03 · Design System | Material 3 Ember Dark/Light, tipografia, Lucide, licenças e exportações da marca do Figma. Cards novos com raio 16. |
| 04 · Jornada | Instruções, progresso por confirmação, diálogo de abandono e finalização apenas com as 24 respostas. |
| 05 · Resultados | Oito competências, recomendações ordenadas, revisão filtrada, contagem e detalhes por resposta. |
| 06 · Qualidade | Verificações automatizadas e APK debug. Aceite de uso e acessibilidade física em aberto. |

## Validação local

Última execução em 8 de dezembro de 2026.

| Verificação | Resultado |
|---|---|
| dart format lib test integration_test | 21 arquivos formatados ou conferidos |
| flutter analyze | Aprovada, nenhuma ocorrência |
| flutter test | 15 aprovados, 0 reprovados. Sete de domínio e oito de widgets. |
| flutter test integration_test -d emulator-5584 | 2 aprovados, 0 reprovados. Android 14 (API 34), x86_64, modo avião confirmado com adb. Jornada completa e reinício, cancelamento e confirmação de abandono. |
| flutter build apk --debug | Aprovado após a integração com a entrada lib/main.dart. APK em build/app/outputs/flutter-apk/app-debug.apk. Símbolos, fontes e licenças conferidos byte a byte no pacote. |
| Inspeção visual | Seis telas em dois temas com renderizações Flutter a 390 dp e comparação com Figma. Inspeção de viewport e estados selecionados, sem comparação pixel a pixel. |
| TalkBack, fluidez e gestos em aparelho físico, tempo de conclusão e usabilidade com estudantes | Não executados. Roteiro em docs/learning/06-testing-guide.md. |

Flutter 3.47.2 e Dart 3.13.2. Testes de widget percorrem a jornada em 320, 390 e 430 dp com escala de texto 1,6. A Home tem cobertura automática de contraste, rótulos e tamanho mínimo de toque nos dois temas. A análise estática passou após a correção de um lint. A barra de progresso usa o valor semântico nativo do Flutter e apresenta o percentual localizado em texto.

O handoff foi consultado por MCP. A inspeção visual comparou o primeiro viewport das seis telas a 390 dp nas duas paletas, com fontes locais. Os dados da tentativa, os contadores, a troca de tema e as informações exigidas no diagnóstico explicam diferenças em relação ao protótipo. O teste de teclado cobre a Home. Faltam inspeção com TalkBack e avaliação da experiência em hardware físico.

## Arquivos e revisão de mudanças

A implementação está em lib/app, lib/core/design_system e lib/features. O ponto de entrada e a suíte de widgets substituem o fluxo demonstrativo do baseline. Os quatro widgets antigos de preferências pessoais foram retirados. O histórico conserva a versão original. Android recebeu o nome de exibição Raciova. Fontes, licenças e símbolos estão em assets. O manifesto principal preserva o identificador com.example.projeto_perguntas. As permissões INTERNET dos manifests debug/profile já pertenciam ao suporte de depuração do Flutter.

A relação de arquivos de código com responsabilidades está no [roteiro de leitura](docs/learning/04-code-reading-roadmap.md). As alterações de dependências estão em pubspec.yaml e pubspec.lock. README, AGENTS.md, roadmap, backlog e os seis guias de formação completam a entrega.

Sugestões de mensagens para a revisão humana:

- `feat(assessment): implementar banco e motor de avaliação offline`
- `feat(ui): integrar temas Ember e jornada de avaliação`
- `feat(review): apresentar diagnóstico e revisão da tentativa`
- `test(android): cobrir jornada offline e acessibilidade`
- `docs: registrar decisões, validação e roteiro de formação`

## Continuidade

A próxima entrega é o aceite em Android físico com o roteiro de [validação](docs/learning/06-testing-guide.md), seguido de revisão pedagógica e observação com estudantes. A duração estimada e a marca final dependem dessas decisões de produto. A tentativa e a preferência de tema duram a sessão do aplicativo.

Base local 9ab6576 em develop, tag v0.1.0-baseline. Alterações aguardam revisão para commit. Consulte [backlog](docs/backlog-tecnico.md) e [decisões](docs/decisoes-tecnicas.md).
