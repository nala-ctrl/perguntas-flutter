import 'package:flutter/material.dart';

import '../../../core/design_system/layout.dart';
import '../../../core/design_system/glyphs.dart';
import '../domain/models/competency.dart';

class InstructionsScreen extends StatelessWidget {
  const InstructionsScreen({super.key, required this.onBegin});
  final VoidCallback onBegin;
  @override
  Widget build(BuildContext context) => ScreenBody(
    children: [
      const BackAction('Início'),
      const Heading('Antes de começar'),
      Text(
        'Responda a 24 questões de lógica de programação. Escolha uma das quatro alternativas em cada questão e confirme para avançar.',
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Text(
              'Sem limite de tempo',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const Text(
              'Ao finalizar, você verá seus acertos e recomendações de estudo. O diagnóstico descreve seu desempenho nestas questões.',
            ),
          ],
        ),
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            'Competências avaliadas',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          for (final c in Competency.values) Text('•  ${c.label}'),
        ],
      ),
      FilledButton.icon(
        onPressed: onBegin,
        label: const Text('Começar avaliação'),
        icon: const Icon(Glyphs.arrowRight, size: 20),
        iconAlignment: IconAlignment.end,
      ),
    ],
  );
}
