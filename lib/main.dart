import 'package:flutter/material.dart';
import 'package:projeto_perguntas/resultado.dart';

import './questionario.dart';

void main() => runApp(const PerguntaApp());

class PerguntaApp extends StatefulWidget {
  const PerguntaApp({super.key});

  @override
  State<PerguntaApp> createState() => _PerguntaAppState();
}

class _PerguntaAppState extends State<PerguntaApp> {
  int _perguntaSelecionada = 0;

  final List<Map<String, Object>> _perguntas = const [
    {
      'texto': 'Qual é a sua cor favorita?',
      'respostas': ['Preto', 'Vermelho', 'Verde', 'Branco'],
    },
    {
      'texto': 'Qual é o seu animal favorito?',
      'respostas': ['Coelho', 'Cobra', 'Elefante', 'Corvo'],
    },
    {
      'texto': 'Qual é o sua cidade favorita?',
      'respostas': ['Londres', 'Sao Paulo', 'Portugal', 'Hong Kong'],
    },
  ];

  void _responder() {
    setState(() {
      _perguntaSelecionada++;
    });
    debugPrint('Pergunta atual: $_perguntaSelecionada');
  }

  @override
  Widget build(BuildContext context) {
    final bool temPerguntaSelecionada =
        _perguntaSelecionada < _perguntas.length;
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Perguntas')),
        body: temPerguntaSelecionada
            ? Questionario(
                perguntas: _perguntas,
                perguntaSelecionada: _perguntaSelecionada,
                responder: _responder,
              )
            : Resultado(),
      ),
    );
  }
}
