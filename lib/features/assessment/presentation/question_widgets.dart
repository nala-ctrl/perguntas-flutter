import 'package:flutter/material.dart';

import '../../../core/design_system/ember_theme.dart';
import '../../../core/design_system/glyphs.dart';
import '../../../core/design_system/layout.dart';
import '../domain/models/question.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard(this.question, {super.key});
  final Question question;
  @override
  Widget build(BuildContext context) => Panel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Text(
          question.statement,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        if (question.codeSnippet case final code?)
          DecoratedBox(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SelectableText(code, style: codeStyle),
            ),
          ),
      ],
    ),
  );
}

class AnswerOption extends StatelessWidget {
  const AnswerOption({
    super.key,
    required this.index,
    required this.text,
    required this.selected,
    this.correct,
    this.onPressed,
  });
  final int index;
  final String text;
  final bool selected;
  // Null during an attempt. A reviewed answer always supplies its correction.
  final bool? correct;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final feedback = Theme.of(context).extension<FeedbackColors>()!;
    final tone = correct == true
        ? feedback.success
        : correct == false && selected
        ? feedback.danger
        : null;
    final background =
        tone?.container ??
        (selected ? colors.primaryContainer : colors.surfaceContainer);
    final foreground =
        tone?.onContainer ??
        (selected ? colors.onPrimaryContainer : colors.onSurface);
    final border = tone?.color ?? (selected ? colors.primary : colors.outline);
    final label = String.fromCharCode(65 + index);
    final status = correct == true
        ? (selected ? 'Sua resposta · Resposta correta' : 'Resposta correta')
        : selected && correct == false
        ? 'Sua resposta · Incorreta'
        : null;
    final icon = correct == true
        ? Glyphs.circleCheck
        : selected && correct == false
        ? Glyphs.circleX
        : selected
        ? Glyphs.circleDot
        : Glyphs.circle;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.control),
      side: BorderSide(color: border, width: selected || tone != null ? 2 : 1),
    );
    final body = Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: tone?.color ?? foreground, size: 20),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: foreground),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(text, style: TextStyle(color: foreground)),
                if (status != null)
                  Text(
                    status,
                    style: Theme.of(context).textTheme.labelMedium
                        ?.copyWith(color: foreground),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    return Semantics(
      button: correct == null,
      selected: correct == null ? selected : null,
      inMutuallyExclusiveGroup: correct == null,
      enabled: correct == null ? onPressed != null : null,
      child: Material(
        color: background,
        shape: shape,
        child: correct != null
            ? body
            : InkWell(customBorder: shape, onTap: onPressed, child: body),
      ),
    );
  }
}
