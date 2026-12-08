import 'package:flutter/material.dart';

import '../../core/design_system/layout.dart';
import '../assessment/domain/assessment_result.dart';
import '../assessment/presentation/question_widgets.dart';

class QuestionDetailScreen extends StatelessWidget {
  const QuestionDetailScreen({super.key, required this.answer});
  final ReviewedAnswer answer;
  @override
  Widget build(BuildContext context) {
    final q = answer.question;
    return ScreenBody(
      children: [
        const BackAction('Revisão'),
        const Heading('Detalhes da questão'),
        Text('Questão ${answer.number} · ${q.competency.label}'),
        QuestionCard(q),
        Column(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (index, text) in q.options.indexed)
              AnswerOption(
                index: index,
                text: text,
                selected: index == answer.chosen,
                correct: index == q.correctAnswerIndex,
              ),
          ],
        ),
        Panel(
          child: Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                answer.correct ? 'Você acertou' : 'Você errou',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(q.explanation),
            ],
          ),
        ),
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Voltar à revisão'),
        ),
      ],
    );
  }
}
