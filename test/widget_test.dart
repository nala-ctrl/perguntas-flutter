import 'package:flutter_test/flutter_test.dart';
import 'package:projeto_perguntas/main.dart';

void main() {
  testWidgets('Exibe a primeira pergunta', (tester) async {
    await tester.pumpWidget(const PerguntaApp());

    expect(find.text('Qual é a sua cor favorita?'), findsOneWidget);

    expect(find.text('Preto'), findsOneWidget);
  });

  testWidgets('Avança pelas perguntas até o resultado', (tester) async {
    await tester.pumpWidget(const PerguntaApp());

    await tester.tap(find.text('Preto'));
    await tester.pumpAndSettle();

    expect(find.text('Qual é o seu animal favorito?'), findsOneWidget);

    await tester.tap(find.text('Coelho'));
    await tester.pumpAndSettle();

    expect(find.text('Qual é o sua cidade favorita?'), findsOneWidget);

    await tester.tap(find.text('Londres'));
    await tester.pumpAndSettle();

    expect(find.text('Parabéns! Você respondeu tudo.'), findsOneWidget);
  });
}
