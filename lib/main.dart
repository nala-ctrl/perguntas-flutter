import 'package:flutter/material.dart';
import 'package:projeto_perguntas/questao.dart';
import 'package:projeto_perguntas/resposta.dart';


main() => runApp(PerguntaApp());

class _PerguntaAppState extends State<PerguntaApp> {
  var _perguntaSelecionada = 0;

  void _responder() {
    setState(() {
      _perguntaSelecionada++;
    });
    debugPrint('Pergunta atual: $_perguntaSelecionada');
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final perguntas = [
      'Qual e a sua cor favorita?',
      'Qual e o seu animal favorito?',
    ];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Perguntas'),
        ),
        body: Column(
          children: <Widget>[
            Questao((perguntas[_perguntaSelecionada])),
            Resposta('resposta 1'),
            Resposta('resposta 2'),
            Resposta('resposta 3'),
          ],
        ),
      ),
    );
  }
}

class PerguntaApp extends StatefulWidget {
  _PerguntaAppState createState() {
    return _PerguntaAppState();
  }
}
