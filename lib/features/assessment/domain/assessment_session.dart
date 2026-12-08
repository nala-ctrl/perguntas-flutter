import 'assessment_result.dart';
import 'models/competency.dart';
import 'models/question.dart';

class AssessmentSession {
  AssessmentSession(List<Question> bank) : questions = List.unmodifiable(bank) {
    if (questions.length != 24 ||
        questions.map((q) => q.id).toSet().length != 24 ||
        Competency.values.any(
          (c) => questions.where((q) => q.competency == c).length != 3,
        )) {
      throw ArgumentError(
        'O banco deve conter três questões únicas por competência.',
      );
    }
  }

  final List<Question> questions;
  final _confirmed = <String, int>{};
  int _index = 0;
  int? _selection;
  bool get completed => _confirmed.length == questions.length;
  int get index => _index;
  int? get selection => _selection;
  Question get current => questions[index];
  double get progress => _confirmed.length / questions.length;

  void select(int index) {
    _requireActive();
    _selection = RangeError.checkValidIndex(index, current.options);
  }

  void previous() {
    _requireActive();
    if (_index > 0) _moveTo(_index - 1);
  }

  void confirm() {
    _requireActive();
    final option = _selection;
    if (option == null) throw StateError('Escolha uma alternativa.');
    _confirmed[current.id] = option;
    if (!completed) _moveTo(_index + 1);
  }

  AssessmentResult finish() {
    if (!completed) throw StateError('A tentativa está incompleta.');
    return AssessmentResult.fromSession(questions, _confirmed);
  }

  void _moveTo(int index) {
    _index = index;
    _selection = _confirmed[current.id];
  }

  void _requireActive() {
    if (completed) throw StateError('A tentativa foi concluída.');
  }
}
