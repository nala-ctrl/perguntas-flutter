import 'competency.dart';

class Question {
  final String id;
  final String statement;
  final List<String> options;
  final int correctAnswerIndex;
  final String explanation;
  final String? codeSnippet;
  final Competency competency;

  Question({
    required this.id,
    required this.statement,
    required List<String> options,
    required this.correctAnswerIndex,
    required this.explanation,
    this.codeSnippet,
    required this.competency,
  }) : options = List.unmodifiable(options) {
    final distinct = options
        .map((option) => option.trim().toLowerCase())
        .toSet();
    if (id.trim().isEmpty ||
        statement.trim().isEmpty ||
        explanation.trim().isEmpty ||
        options.length != 4 ||
        distinct.length != 4 ||
        distinct.contains('')) {
      throw ArgumentError('Questão inválida: $id');
    }
    RangeError.checkValidIndex(
      correctAnswerIndex,
      options,
      'correctAnswerIndex',
    );
  }
}
