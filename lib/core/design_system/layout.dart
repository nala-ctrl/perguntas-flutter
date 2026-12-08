import 'package:flutter/material.dart';

import 'ember_theme.dart';
import 'glyphs.dart';

String percent(double fraction) {
  final rounded = (fraction * 100).toStringAsFixed(1);
  return '${rounded.replaceFirst(RegExp(r'\.0$'), '').replaceAll('.', ',')}%';
}

class ScreenBody extends StatelessWidget {
  const ScreenBody({super.key, required this.children, this.scrollKey});
  final List<Widget> children;
  final Key? scrollKey;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: SingleChildScrollView(
            key: scrollKey,
            padding: const EdgeInsets.all(AppSpacing.inset),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.section,
              children: children,
            ),
          ),
        ),
      ),
    ),
  );
}

class Panel extends StatelessWidget {
  const Panel({
    super.key,
    required this.child,
    this.hero = false,
    this.padding,
  });
  final Widget child;
  final bool hero;
  final double? padding;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: hero ? colors.primaryContainer : colors.surfaceContainer,
      borderRadius: BorderRadius.circular(hero ? 24 : AppRadius.card),
      child: Padding(
        padding: EdgeInsets.all(padding ?? (hero ? 24 : AppSpacing.inset)),
        child: child,
      ),
    );
  }
}

class Heading extends StatelessWidget {
  const Heading(this.text, {super.key, this.section = false});
  final String text;
  final bool section;
  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      text,
      style: section
          ? Theme.of(context).textTheme.titleLarge
          : Theme.of(context).textTheme.headlineLarge,
    ),
  );
}

class BackAction extends StatelessWidget {
  const BackAction(this.label, {super.key, this.onPressed});
  final String label;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) => TextButton.icon(
    onPressed: onPressed ?? () => Navigator.pop(context),
    icon: const Icon(Glyphs.arrowLeft, size: 20),
    label: Text(label),
  );
}

class StatPair extends StatelessWidget {
  const StatPair(this.first, this.second, {super.key});
  final (int, String) first, second;
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      for (final (value, label) in [first, second])
        Expanded(
          child: Panel(
            padding: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text('$value', style: Theme.of(context).textTheme.titleMedium),
                Text(label, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ),
    ],
  );
}
