# Arquitetura em execução

O ponto de entrada em lib/main.dart monta RaciovaApp. Em lib/app/raciova_app.dart, a composição conecta callbacks das telas ao Navigator. O widget de Home conhece a ação de iniciar. A composição conhece a rota de destino.

| Área em lib/ | Responsabilidade | Dados que atravessam a fronteira |
|---|---|---|
| core/design_system | Paleta, tipografia, ícones e layout adaptável | Brightness, texto e widgets filhos |
| features/assessment/data | Catálogo compilado no app | Lista protegida de Question |
| features/assessment/domain | Invariantes da sessão e agregação | Questões, índices confirmados e resultado |
| features/assessment/presentation | Instruções e interação com a tentativa | Comandos de selecionar, confirmar, voltar e sair |
| features/diagnosis | Resumo, cartões e prioridades | AssessmentResult |
| features/review | Filtros e explicação de cada questão | Mesmo resultado e um ReviewedAnswer |
| features/home | Apresentação e ações iniciais | Callbacks da aplicação |

## Siga uma resposta

1. AssessmentScreen cria AssessmentSession com o banco. Selecionar altera o índice provisório.
2. Confirmar grava o índice sob o ID da questão. O progresso divide o número de IDs registrados pelo número de questões.
3. Voltar restaura a escolha confirmada. Reconfirmar substitui o valor associado ao mesmo ID.
4. Ao completar, finish cria uma fotografia da tentativa. A rota de avaliação dá lugar ao diagnóstico.
5. Um filtro restringe os ReviewedAnswer exibidos. Abrir detalhes mantém a rota da lista na pilha. Nova avaliação cria outra sessão.

Os testes de domínio exercitam a sequência sem renderizar widgets. Para acompanhar uma interação real, comece em test/support/journey.dart e siga os callbacks.
