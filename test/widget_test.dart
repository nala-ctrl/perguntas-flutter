import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_perguntas/app/raciova_app.dart';
import 'package:projeto_perguntas/features/assessment/presentation/question_widgets.dart';

import 'support/journey.dart';

void main() {
  testWidgets('Seleção habilita confirmação e pode ser alterada', (
    tester,
  ) async {
    await begin(tester);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
    await press(tester, option(0));
    await press(tester, option(2));
    expect(tester.widget<AnswerOption>(option(0)).selected, isFalse);
    expect(tester.widget<AnswerOption>(option(2)).selected, isTrue);
    expect(
      tester.getSemantics(option(2)).flagsCollection.isSelected,
      Tristate.isTrue,
    );
    expect(
      tester.getSemantics(option(0)).flagsCollection.isSelected,
      Tristate.isFalse,
    );
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNotNull,
    );
    expect(find.text('0% concluído'), findsOneWidget);
  });
  testWidgets('Teclado alcança o tema e permite iniciar a jornada', (
    tester,
  ) async {
    await tester.pumpWidget(const RaciovaApp());
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byTooltip('Ativar tema escuro'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Antes de começar'), findsOneWidget);
  });
  testWidgets('Tema muda e permanece ao navegar', (tester) async {
    await tester.pumpWidget(const RaciovaApp());
    await tester.pumpAndSettle();
    await press(tester, find.byTooltip('Ativar tema claro'));
    await press(tester, find.text('Iniciar avaliação'));
    expect(
      Theme.of(tester.element(find.text('Antes de começar'))).brightness,
      Brightness.light,
    );
    await press(tester, find.text('Início'));
    expect(find.byTooltip('Ativar tema escuro'), findsOneWidget);
  });
  testWidgets('Voltar do Android pede confirmação de abandono', abandonJourney);
  for (final width in [320.0, 390.0, 430.0]) {
    testWidgets(
      'Jornada, filtros e reinício em ${width.toInt()} dp com texto ampliado',
      (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = Size(width, 780);
        tester.platformDispatcher.textScaleFactorTestValue = 1.6;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await completeJourney(tester);
        expect(tester.takeException(), isNull);
      },
    );
  }
  testWidgets('Alvos Android, contraste e rótulos nas ações iniciais', (
    tester,
  ) async {
    await tester.pumpWidget(const RaciovaApp());
    await tester.pumpAndSettle();
    for (final tip in ['Ativar tema claro', 'Ativar tema escuro']) {
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await press(tester, find.byTooltip(tip));
    }
  });
}
