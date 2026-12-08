import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/design_system/ember_theme.dart';
import '../features/home/home_screen.dart';
import '../features/assessment/presentation/instructions_screen.dart';
import '../features/assessment/presentation/assessment_screen.dart';
import '../features/assessment/domain/assessment_result.dart';
import '../features/diagnosis/diagnosis_screen.dart';
import '../features/review/review_screen.dart';
import '../features/review/question_detail_screen.dart';

class RaciovaApp extends StatefulWidget {
  const RaciovaApp({super.key});
  @override
  State<RaciovaApp> createState() => _RaciovaAppState();
}

class _RaciovaAppState extends State<RaciovaApp> {
  final navigatorKey = GlobalKey<NavigatorState>();
  NavigatorState get nav => navigatorKey.currentState!;
  var dark = true;
  late final lightTheme = emberTheme(Brightness.light);
  late final darkTheme = emberTheme(Brightness.dark);
  MaterialPageRoute<void> route(Widget page) =>
      MaterialPageRoute(builder: (_) => page);
  void instructions() {
    nav.pushAndRemoveUntil(
      route(InstructionsScreen(onBegin: begin)),
      (r) => r.isFirst,
    );
  }

  void begin() {
    nav.pushReplacement(
      route(
        AssessmentScreen(
          onExit: () => nav.popUntil((r) => r.isFirst),
          onFinish: diagnose,
        ),
      ),
    );
  }

  void diagnose(AssessmentResult result) {
    nav.pushReplacement(
      route(
        DiagnosisScreen(
          result: result,
          onRestart: instructions,
          onReview: () => review(result),
        ),
      ),
    );
  }

  void review(AssessmentResult result) {
    nav.push(
      route(
        ReviewScreen(
          result: result,
          onOpen: (answer) =>
              nav.push(route(QuestionDetailScreen(answer: answer))),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Raciova',
    debugShowCheckedModeBanner: false,
    navigatorKey: navigatorKey,
    locale: const Locale('pt', 'BR'),
    supportedLocales: const [Locale('pt', 'BR')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: lightTheme,
    darkTheme: darkTheme,
    themeMode: dark ? ThemeMode.dark : ThemeMode.light,
    home: HomeScreen(
      onStart: instructions,
      onToggleTheme: () => setState(() => dark = !dark),
    ),
  );
}
