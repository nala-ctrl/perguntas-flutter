import 'package:flutter/material.dart';

import '../../core/design_system/layout.dart';
import '../../core/design_system/glyphs.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onStart,
    required this.onToggleTheme,
  });
  final VoidCallback onStart, onToggleTheme;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final ink = theme.colorScheme.onPrimaryContainer;
    return ScreenBody(
      children: [
        Panel(
          hero: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'assets/brand/${dark ? 'simbolo' : 'simbolo-claro'}.png',
                    width: 96,
                    height: 96,
                    excludeFromSemantics: true,
                  ),
                  IconButton(
                    onPressed: onToggleTheme,
                    tooltip: dark ? 'Ativar tema claro' : 'Ativar tema escuro',
                    icon: Icon(dark ? Glyphs.sun : Glyphs.moon, color: ink),
                  ),
                ],
              ),
              Text(
                'Raciova',
                style: theme.textTheme.displaySmall?.copyWith(color: ink),
              ),
              Text(
                'Descubra o que você sabe. Aprenda o que falta.',
                style: theme.textTheme.bodyLarge?.copyWith(color: ink),
              ),
            ],
          ),
        ),
        const Heading('Conheça seus fundamentos.'),
        Text(
          'Identifique seus pontos fortes em lógica de programação e saiba o que estudar primeiro.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const StatPair((24, 'Questões'), (8, 'Competências')),
        FilledButton.icon(
          onPressed: onStart,
          label: const Text('Iniciar avaliação'),
          icon: const Icon(Glyphs.arrowRight, size: 20),
          iconAlignment: IconAlignment.end,
        ),
      ],
    );
  }
}
