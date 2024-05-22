import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> perguntas = [
      'Qual é sua cor favorita?',
      'Qual é o seu animal favorito?',
    ];

    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
              title: const Text('Perguntas'), backgroundColor: Colors.blue),
          body: Column(
            children: <Widget>[
              Text(perguntas.elementAt(0)),
              const ElevatedButton(
                child: Text('Resposta 1'),
                onPressed: null,
              ),
              const ElevatedButton(
                child: Text('Resposta 2'),
                onPressed: null,
              ),
              const ElevatedButton(
                child: Text('Resposta 3'),
                onPressed: null,
              ),
              Text(perguntas.elementAt(1)),
            ],
          )
      ),
    );
  }
}
