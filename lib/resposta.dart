import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Resposta extends StatelessWidget {
  final String respostas;

  const Resposta(this.respostas, {super.key});

  @override
    Widget build(BuildContext context) {
      // TODO: implement build
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor:Colors.blueAccent
        ),
        onPressed: () {},
        child: Text(respostas)
      );
    }
}
