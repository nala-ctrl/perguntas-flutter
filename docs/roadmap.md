# Raciova — Roadmap

O Raciova evolui do aplicativo de perguntas desenvolvido durante o curso de Flutter. Os requisitos, exemplos e regras anteriores continuam registrados nos documentos de produto.

| Etapa | Estado | Critério de saída |
|---|---|---|
| Definição do MVP | Registrada | Visão, escopo, requisitos, regras de negócio e arquitetura da experiência documentados. |
| Design System e handoff | Auditados no Figma | Dois temas, 12 frames, biblioteca, protótipo demonstrativo e especificações no repositório. Símbolo provisório e limites do mock registrados. |
| Base Flutter | Implementada | Tema Material 3 em dois modos, fontes e Lucide offline, componentes acessíveis e layout em 320, 390 e 430 dp. |
| Domínio e conteúdo | Implementados | Banco offline validado com 24 questões, três por competência, quatro alternativas, gabarito único e explicação. Sessão, substituição de confirmação ao voltar e diagnóstico conforme regras de negócio. |
| Fluxo completo | Integrado | Home, Instruções, Avaliação, Diagnóstico, Central de Revisão e Detalhes integrados. Filtros combinados e preservados no retorno, abandono confirmado e reinício íntegro. |
| Validação Android | Em aceite | Testes unitários e de widgets, TalkBack, texto ampliado, navegação de sistema, execução offline e teste de usabilidade com estudantes. |

## Pendências para entrega

- Aprovar o símbolo e os assets de marca antes do lançamento.
- Revisar o conteúdo educacional com estudantes e especialistas. Os testes de domínio cobrem as três classificações.
- Decidir a apresentação de duração estimada com base em evidência de uso e manter a avaliação sem limite de tempo.
- Verificar o retorno do foco com TalkBack em aparelho físico. Os testes automatizados cobrem filtros preservados, progressão real e escolha diferente da correta.
- Manter recuperação de avaliações incompletas no backlog. O MVP permanece Android-first, em pt-BR, offline, sem conta, APIs externas ou gamificação.

Referências: [escopo](escopo-mvp.md), [design system](design-system.md), [handoff](figma-handoff.md) e [UX/UI](ux-ui.md).
