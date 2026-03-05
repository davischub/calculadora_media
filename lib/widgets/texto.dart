import 'package:flutter/material.dart';

class Textos extends StatelessWidget {

  final String texto;
  final Color cor;

  const Textos(this.texto, this.cor, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(
        color: cor,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}