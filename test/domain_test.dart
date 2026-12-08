import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_perguntas/features/assessment/data/question_bank.dart';
import 'package:projeto_perguntas/features/assessment/domain/assessment_result.dart';
import 'package:projeto_perguntas/features/assessment/domain/assessment_session.dart';
import 'package:projeto_perguntas/features/assessment/domain/models/competency.dart';
import 'package:projeto_perguntas/features/assessment/domain/models/question.dart';

void main() {
  test(
    'Banco contém 24 IDs únicos, quatro alternativas e três por competência',
    () {
      expect(questionBank.length, 24);
      expect(questionBank.map((q) => q.id).toSet(), hasLength(24));
      for (final q in questionBank) {
        expect(q.options.toSet(), hasLength(4));
        expect(q.correctAnswerIndex, inInclusiveRange(0, 3));
        expect(q.explanation.trim(), isNotEmpty);
      }
      for (final c in Competency.values) {
        expect(questionBank.where((q) => q.competency == c), hasLength(3));
      }
    },
  );
  test(
    'Questão copia e protege opções, rejeita duplicatas e índice inválido',
    () {
      Question make(List<String> options, int index) => Question(
        id: 'id',
        statement: 'Enunciado',
        options: options,
        correctAnswerIndex: index,
        explanation: 'Explicação',
        competency: Competency.loops,
      );
      final options = ['A', 'B', 'C', 'D'];
      final question = make(options, 0);
      options[0] = 'E';
      expect(question.options.first, 'A');
      expect(() => question.options.clear(), throwsUnsupportedError);
      expect(() => make(['A', 'B', 'C', ' a '], 1), throwsArgumentError);
      expect(() => make(options, 4), throwsRangeError);
    },
  );
  test('Rejeita banco e diagnóstico incompletos, IDs repetidos e respostas inválidas', () {
    expect(
      () => AssessmentSession(questionBank.skip(1).toList()),
      throwsArgumentError,
    );
    expect(
      () => AssessmentSession([questionBank[1], ...questionBank.skip(1)]),
      throwsArgumentError,
    );
    final records = {for (final q in questionBank) q.id: q.correctAnswerIndex};
    expect(
      () => AssessmentResult.fromSession(questionBank, {...records, 'q01': 4}),
      throwsArgumentError,
    );
    records.remove('q01');
    expect(
      () => AssessmentResult.fromSession(questionBank, records),
      throwsArgumentError,
    );
  });
  test('Seleção é provisória e reconfirmação substitui a resposta', () {
    final s = AssessmentSession(questionBank);
    expect(s.confirm, throwsStateError);
    expect(s.finish, throwsStateError);
    expect(() => s.select(-1), throwsRangeError);
    s.select(0);
    s.select(2);
    expect(s.progress, 0);
    s.confirm();
    expect(s.progress, 1 / 24);
    expect(s.selection, isNull);
    s.select(3);
    s.previous();
    expect(s.selection, 2);
    s.select(1);
    s.confirm();
    expect(s.selection, isNull);
    expect(s.progress, 1 / 24);
    while (!s.completed) {
      s.select(0);
      s.confirm();
    }
    expect(s.finish().answers.first.chosen, 1);
    expect(s.confirm, throwsStateError);
    final fresh = AssessmentSession(questionBank);
    expect(fresh.index, 0);
    expect(fresh.selection, isNull);
    expect(fresh.progress, 0);
  });
  for (final target in [
    List.filled(8, 0),
    List.filled(8, 3),
    [3, 2, 3, 2, 1, 1, 2, 0],
  ]) {
    test('Diagnóstico e desempate para $target', () {
      final s = AssessmentSession(questionBank);
      final seen = List.filled(8, 0);
      while (!s.completed) {
        final q = s.current;
        final c = q.competency.index;
        final hit = seen[c]++ < target[c];
        s.select((q.correctAnswerIndex + (hit ? 0 : 1)) % 4);
        s.confirm();
      }
      final result = s.finish();
      expect(result.hits, target.reduce((a, b) => a + b));
      expect(result.fraction, result.hits / 24);
      expect(result.scores.map((s) => s.hits), target);
      expect(result.answers, hasLength(24));
      expect(() => result.answers.clear(), throwsUnsupportedError);
      for (final score in result.scores) {
        expect(score.total, 3);
        expect(score.fraction, target[score.competency.index] / 3);
        expect(
          score.performance,
          [
            Performance.priority,
            Performance.priority,
            Performance.review,
            Performance.strong,
          ][score.hits],
        );
        expect(score.recommendation, contains(score.competency.practice));
      }
      final expectedOrder = [
        for (final hits in [0, 1, 2, 3])
          for (final c in Competency.values)
            if (target[c.index] == hits) c,
      ];
      expect(result.priorities.map((s) => s.competency), expectedOrder);
    });
  }
}
