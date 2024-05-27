import 'package:flutter/material.dart';

class Resposta extends StatelessWidget {
  final String texto = '';

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(backgroundColor: Colors.blue),
      onPressed: null,
      child: Text(texto),
    );
  }
}
