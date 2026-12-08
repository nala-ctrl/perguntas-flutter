import 'models/competency.dart';
import 'models/question.dart';

class ReviewedAnswer {
  const ReviewedAnswer._(this.question, this.number, this.chosen);
  final Question question;
  final int number;
  final int chosen;
  bool get correct => chosen == question.correctAnswerIndex;
}

enum Performance {
  priority('Prioridade de estudo', 'Revise os fundamentos. Para começar,'),
  review('Necessita revisão', 'Revisite os erros. Para praticar,'),
  strong('Bom desempenho', 'Aprofunde a prática. Em um novo problema,');

  const Performance(this.label, this.guidance);
  final String label;
  final String guidance;
}

class CompetencyScore {
  const CompetencyScore._(this.competency, this.hits, this.total);
  final Competency competency;
  final int hits;
  final int total;
  int get misses => total - hits;
  double get fraction => hits / total;
  Performance get performance => switch (hits) {
    3 => Performance.strong,
    2 => Performance.review,
    _ => Performance.priority,
  };
  String get recommendation =>
      '${performance.guidance} ${competency.practice}.';
}

class AssessmentResult {
  AssessmentResult._(this.answers, this.scores, this.priorities);

  factory AssessmentResult.fromSession(
    List<Question> questions,
    Map<String, int> recorded,
  ) {
    if (questions.length != 24 ||
        recorded.length != 24 ||
        questions.map((q) => q.id).toSet().length != 24) {
      throw ArgumentError('Resultado incompleto ou com questões repetidas.');
    }
    final answers = <ReviewedAnswer>[];
    for (final (i, q) in questions.indexed) {
      final selected = recorded[q.id];
      if (selected == null || selected < 0 || selected >= q.options.length) {
        throw ArgumentError('Resposta inválida para ${q.id}.');
      }
      answers.add(ReviewedAnswer._(q, i + 1, selected));
    }
    final scores = <CompetencyScore>[];
    for (final competency in Competency.values) {
      final group = answers.where((a) => a.question.competency == competency);
      if (group.length != 3) throw ArgumentError('Distribuição inválida.');
      scores.add(
        CompetencyScore._(
          competency,
          group.where((a) => a.correct).length,
          group.length,
        ),
      );
    }
    final priorities = [...scores]
      ..sort((a, b) {
        final order = a.fraction.compareTo(b.fraction);
        return order == 0
            ? a.competency.index.compareTo(b.competency.index)
            : order;
      });
    return AssessmentResult._(
      List.unmodifiable(answers),
      List.unmodifiable(scores),
      List.unmodifiable(priorities),
    );
  }
  final List<ReviewedAnswer> answers;
  final List<CompetencyScore> scores;
  final List<CompetencyScore> priorities;
  int get hits => answers.where((a) => a.correct).length;
  double get fraction => hits / answers.length;
}
