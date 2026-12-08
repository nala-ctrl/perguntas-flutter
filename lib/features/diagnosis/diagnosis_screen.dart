import 'package:flutter/material.dart';

import '../../core/design_system/ember_theme.dart';
import '../../core/design_system/glyphs.dart';
import '../../core/design_system/layout.dart';
import '../assessment/domain/assessment_result.dart';
import '../assessment/domain/models/competency.dart';

class DiagnosisScreen extends StatelessWidget {
  const DiagnosisScreen({
    super.key,
    required this.result,
    required this.onReview,
    required this.onRestart,
  });
  final AssessmentResult result;
  final VoidCallback onReview, onRestart;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onPrimaryContainer;
    return ScreenBody(
      children: [
        const Heading('Seu diagnóstico'),
        const Text('Use este resultado para decidir o que estudar primeiro.'),
        Panel(
          hero: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 8,
            children: [
              Text(
                percent(result.fraction),
                style: theme.textTheme.displayLarge?.copyWith(color: ink),
              ),
              Text(
                '${result.hits} de ${result.answers.length} acertos',
                style: TextStyle(color: ink),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            const Heading('Desempenho por competência', section: true),
            Text(
              [
                for (final p in Performance.values)
                  '${result.scores.where((s) => s.performance == p).length} · ${p.label}',
              ].join('\n'),
            ),
            for (final score in result.scores) _ScoreCard(score),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            const Heading('Por onde estudar', section: true),
            for (final score in result.priorities)
              Material(
                color: theme.colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(AppRadius.card),
                child: ExpansionTile(
                  key: PageStorageKey(score.competency),
                  shape: const Border(),
                  collapsedShape: const Border(),
                  title: Text(score.competency.label),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [Text(score.recommendation)],
                ),
              ),
          ],
        ),
        FilledButton(
          onPressed: onReview,
          child: const Text('Revisar respostas'),
        ),
        OutlinedButton(
          onPressed: onRestart,
          child: const Text('Nova avaliação'),
        ),
      ],
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard(this.score);
  final CompetencyScore score;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<FeedbackColors>()!;
    final (tone, icon) = switch (score.performance) {
      Performance.priority => (colors.danger, Glyphs.circleX),
      Performance.review => (colors.warning, Glyphs.triangleAlert),
      Performance.strong => (colors.success, Glyphs.circleCheck),
    };
    final glyph = switch (score.competency) {
      Competency.variables => Glyphs.braces,
      Competency.operators => Glyphs.terminal,
      Competency.conditions => Glyphs.gitBranch,
      Competency.loops => Glyphs.repeat,
      Competency.functions => Glyphs.code,
      Competency.structures => Glyphs.database,
      Competency.algorithms => Glyphs.network,
      Competency.debugging => Glyphs.bug,
    };
    return MergeSemantics(
      child: Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            Row(
              spacing: 8,
              children: [
                Icon(glyph, size: 20),
                Expanded(
                  child: Text(
                    score.competency.label,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            Text(
              '${score.hits} de ${score.total} acertos · ${percent(score.fraction)}',
            ),
            ExcludeSemantics(
              child: LinearProgressIndicator(
                value: score.fraction,
                color: tone.color,
              ),
            ),
            Row(
              spacing: 8,
              children: [
                Icon(icon, color: tone.color, size: 20),
                Expanded(child: Text(score.performance.label)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
