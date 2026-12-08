import 'package:flutter/widgets.dart';

class Resultado extends StatefulWidget {
  const Resultado({super.key});

  @override
  State<Resultado> createState() => _ResultadoState();
}

class _ResultadoState extends State<Resultado> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Parabéns! Você respondeu tudo.',
        style: TextStyle(fontSize: 28),
      ),
    );
  }
}
