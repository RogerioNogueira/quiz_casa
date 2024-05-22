
import 'package:flutter/material.dart';



void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  void responder() {
    print('Pergunta respondida ! ');
  }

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
              ElevatedButton(
                onPressed: responder,
                child: const Text('Resposta 1'),
              ),
              ElevatedButton(
                onPressed: responder,
                child: const Text('Resposta 2'),
              ),
              ElevatedButton(
                onPressed: responder,
                child: const Text('Respostas 3'),
              ),
              Text(perguntas.elementAt(1)),
            ],
          )),
    );
  }
}
