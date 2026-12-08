import 'package:flutter/material.dart';

import '../../../core/design_system/ember_theme.dart';
import '../../../core/design_system/glyphs.dart';
import '../../../core/design_system/layout.dart';
import '../data/question_bank.dart';
import '../domain/assessment_session.dart';
import '../domain/assessment_result.dart';
import 'question_widgets.dart';

class AssessmentScreen extends StatefulWidget {
  const AssessmentScreen({
    super.key,
    required this.onFinish,
    required this.onExit,
  });
  final ValueChanged<AssessmentResult> onFinish;
  final VoidCallback onExit;
  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  final session = AssessmentSession(questionBank);
  bool asking = false;
  Future<void> exit() async {
    if (asking || session.completed) return;
    asking = true;
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: const Text('Sair da avaliação?'),
        content: const Text('As respostas desta tentativa serão descartadas.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Continuar avaliação'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.errorContainer,
              foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Sair e descartar'),
          ),
        ],
      ),
    );
    asking = false;
    if (mounted && leave == true) widget.onExit();
  }

  void confirm() {
    if (session.completed || session.selection == null) return;
    setState(session.confirm);
    if (session.completed) widget.onFinish(session.finish());
  }

  @override
  Widget build(BuildContext context) {
    final q = session.current;
    final total = session.questions.length;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) exit();
      },
      child: ScreenBody(
        scrollKey: ValueKey(q.id),
        children: [
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: session.index == 0
                      ? null
                      : () => setState(session.previous),
                  icon: const Icon(Glyphs.arrowLeft, size: 20),
                  label: const Text('Anterior'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: exit,
                  child: const Text('Sair'),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Semantics(
                liveRegion: true,
                child: Text(
                  'Questão ${session.index + 1} de $total',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              Text('${percent(session.progress)} concluído'),
              LinearProgressIndicator(
                value: session.progress,
                semanticsLabel: 'Progresso confirmado',
              ),
            ],
          ),
          const Heading('Avaliação'),
          QuestionCard(q),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.small,
            children: [
              for (final (i, text) in q.options.indexed)
                AnswerOption(
                  key: ValueKey('opcao-$i'),
                  index: i,
                  text: text,
                  selected: session.selection == i,
                  onPressed: () => setState(() => session.select(i)),
                ),
            ],
          ),
          FilledButton(
            onPressed: session.selection == null ? null : confirm,
            child: Text(
              session.index == total - 1
                  ? 'Finalizar avaliação'
                  : 'Confirmar resposta',
            ),
          ),
        ],
      ),
    );
  }
}
