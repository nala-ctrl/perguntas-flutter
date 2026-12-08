import 'package:flutter/material.dart';

class Resposta extends StatelessWidget {
  final String respostas;
  final void Function() onSelect;

  const Resposta(this.respostas, this.onSelect, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: Colors.pinkAccent,
        ),
        onPressed: onSelect,
        child: Text(respostas),
      ),
    );
  }
}
