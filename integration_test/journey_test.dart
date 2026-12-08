import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/support/journey.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Jornada completa no Android e reinício limpo', completeJourney);
  testWidgets(
    'Cancelar saída e descartar tentativa no Android',
    abandonJourney,
  );
}
