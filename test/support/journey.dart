import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_perguntas/app/raciova_app.dart';
import 'package:projeto_perguntas/features/assessment/data/question_bank.dart';

Future<void> press(WidgetTester tester, Finder target) async {
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> begin(WidgetTester tester) async {
  await tester.pumpWidget(const RaciovaApp());
  await tester.pumpAndSettle();
  await press(tester, find.text('Iniciar avaliação'));
  expect(find.text('Sem limite de tempo'), findsOneWidget);
  await press(tester, find.text('Começar avaliação'));
}

Finder option(int index) => find.byKey(ValueKey('opcao-$index'));

Future<void> completeJourney(WidgetTester tester) async {
  await begin(tester);
  for (final (i, q) in questionBank.indexed) {
    expect(find.text('Questão ${i + 1} de 24'), findsOneWidget);
    expect(find.text(q.explanation), findsNothing);
    final chosen = i == 0
        ? (q.correctAnswerIndex + 1) % 4
        : q.correctAnswerIndex;
    await press(tester, option(chosen));
    await press(
      tester,
      find.text(i == 23 ? 'Finalizar avaliação' : 'Confirmar resposta'),
    );
  }
  expect(find.text('23 de 24 acertos'), findsOneWidget);
  expect(find.text('95,8%'), findsOneWidget);
  await press(tester, find.byType(ExpansionTile).first);
  expect(find.textContaining('escolha tipos para'), findsOneWidget);
  await press(tester, find.text('Revisar respostas'));
  expect(find.text('Questões encontradas: 24'), findsOneWidget);
  await press(tester, find.widgetWithText(ChoiceChip, 'Incorretas'));
  expect(find.text('Questões encontradas: 1'), findsOneWidget);
  await press(tester, find.text('Todas as competências'));
  await press(tester, find.widgetWithText(ListTile, 'Variáveis e tipos'));
  await press(tester, find.byKey(const ValueKey('revisar-1')));
  expect(find.text(questionBank.first.explanation), findsOneWidget);
  expect(find.text('Sua resposta · Incorreta'), findsOneWidget);
  expect(find.text('Resposta correta'), findsOneWidget);
  await press(tester, find.text('Voltar à revisão'));
  expect(find.text('Questões encontradas: 1'), findsOneWidget);
  expect(
    tester
        .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Incorretas'))
        .selected,
    isTrue,
  );
  await press(tester, find.widgetWithText(OutlinedButton, 'Variáveis e tipos'));
  await press(tester, find.widgetWithText(ListTile, 'Repetições'));
  expect(find.text('Nenhuma questão corresponde aos filtros.'), findsOneWidget);
  await press(tester, find.text('Limpar filtros'));
  expect(find.text('Questões encontradas: 24'), findsOneWidget);
  await press(tester, find.text('Diagnóstico'));
  await press(tester, find.text('Nova avaliação'));
  await press(tester, find.text('Começar avaliação'));
  expect(find.text('Questão 1 de 24'), findsOneWidget);
  expect(find.text('0% concluído'), findsOneWidget);
  expect(
    tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
    isNull,
  );
}

Future<void> abandonJourney(WidgetTester tester) async {
  await begin(tester);
  await press(tester, option(1));
  await press(tester, find.text('Confirmar resposta'));
  await press(tester, option(3));
  await tester.binding.handlePopRoute();
  await tester.pumpAndSettle();
  expect(find.text('Sair da avaliação?'), findsOneWidget);
  await press(tester, find.text('Continuar avaliação'));
  expect(find.text('Questão 2 de 24'), findsOneWidget);
  expect(find.text('4,2% concluído'), findsOneWidget);
  expect(
    tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
    isNotNull,
  );
  await press(tester, find.text('Anterior'));
  expect(find.text('Questão 1 de 24'), findsOneWidget);
  expect(find.text('4,2% concluído'), findsOneWidget);
  await press(tester, find.text('Sair'));
  await press(tester, find.text('Sair e descartar'));
  expect(find.text('Iniciar avaliação'), findsOneWidget);
  await press(tester, find.text('Iniciar avaliação'));
  await press(tester, find.text('Começar avaliação'));
  expect(find.text('0% concluído'), findsOneWidget);
  expect(
    tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
    isNull,
  );
}
