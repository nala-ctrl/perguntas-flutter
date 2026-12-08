import 'package:flutter/material.dart';

import '../../core/design_system/glyphs.dart';
import '../../core/design_system/layout.dart';
import '../../core/design_system/ember_theme.dart';
import '../assessment/domain/assessment_result.dart';
import '../assessment/domain/models/competency.dart';

enum _Filter {
  all('Todas'),
  correct('Corretas'),
  incorrect('Incorretas');

  const _Filter(this.label);
  final String label;
}

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key, required this.result, required this.onOpen});
  final AssessmentResult result;
  final ValueChanged<ReviewedAnswer> onOpen;
  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  var filter = _Filter.all;
  Competency? competency;
  void clear() => setState(() {
    filter = _Filter.all;
    competency = null;
  });
  @override
  Widget build(BuildContext context) {
    final result = widget.result;
    final filtered = result.answers
        .where(
          (a) =>
              (competency == null || a.question.competency == competency) &&
              (filter == _Filter.all ||
                  a.correct == (filter == _Filter.correct)),
        )
        .toList();
    final colors = Theme.of(context).extension<FeedbackColors>()!;
    return ScreenBody(
      children: [
        const BackAction('Diagnóstico'),
        const Heading('Central de revisão'),
        StatPair(
          (result.hits, 'Corretas'),
          (result.answers.length - result.hits, 'Incorretas'),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            Text('Resultado', style: Theme.of(context).textTheme.titleMedium),
            Wrap(
              spacing: 8,
              children: [
                for (final item in _Filter.values)
                  ChoiceChip(
                    label: Text(item.label),
                    selected: filter == item,
                    onSelected: (_) => setState(() => filter = item),
                  ),
              ],
            ),
            Text('Competência', style: Theme.of(context).textTheme.titleMedium),
            OutlinedButton(
              onPressed: () async {
                final picked = await showModalBottomSheet<(Competency?,)>(
                  context: context,
                  isScrollControlled: true,
                  useSafeArea: true,
                  builder: (context) => ListView(
                    shrinkWrap: true,
                    children: [
                      for (final c in [null, ...Competency.values])
                        ListTile(
                          selected: c == competency,
                          trailing: c == competency
                              ? const Icon(Glyphs.check)
                              : null,
                          title: Text(c?.label ?? 'Todas as competências'),
                          onTap: () => Navigator.pop(context, (c,)),
                        ),
                    ],
                  ),
                );
                if (picked != null && mounted) {
                  setState(() => competency = picked.$1);
                }
              },
              child: Text(competency?.label ?? 'Todas as competências'),
            ),
            if ((filter != _Filter.all || competency != null) &&
                filtered.isNotEmpty)
              TextButton(onPressed: clear, child: const Text('Limpar filtros')),
          ],
        ),
        Semantics(
          liveRegion: true,
          child: Heading(
            'Questões encontradas: ${filtered.length}',
            section: true,
          ),
        ),
        if (filtered.isEmpty)
          Panel(
            child: Column(
              spacing: 8,
              children: [
                const Icon(Glyphs.searchX),
                const Text('Nenhuma questão corresponde aos filtros.'),
                const Text('Limpe os filtros para ver todas as questões.'),
                TextButton(
                  onPressed: clear,
                  child: const Text('Limpar filtros'),
                ),
              ],
            ),
          ),
        Column(
          spacing: 8,
          children: [
            for (final a in filtered)
              Material(
                color: Theme.of(context).colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(AppRadius.card),
                child: ListTile(
                  key: ValueKey('revisar-${a.number}'),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.card),
                  ),
                  leading: Icon(
                    a.correct ? Glyphs.circleCheck : Glyphs.circleX,
                    color: (a.correct ? colors.success : colors.danger).color,
                  ),
                  trailing: const Icon(Glyphs.arrowRight, size: 20),
                  title: Text(
                    'Questão ${a.number} · ${a.question.competency.label}',
                  ),
                  subtitle: Text(a.correct ? 'Correta' : 'Incorreta'),
                  onTap: () => widget.onOpen(a),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
