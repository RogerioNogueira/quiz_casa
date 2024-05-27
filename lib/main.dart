import 'package:flutter/material.dart';
import 'package:quiz_casa/resposta.dart';
import './questao.dart';
import './respostas.dart';

void main() {
  runApp(const PerguntaApp());
}

class _PerguntaAppState extends State<PerguntaApp> {
  var _perguntaSelecionada = 0;

  void _responder() {
    setState(() {
      _perguntaSelecionada++;
    });

    print('Pergunta respondida ! ');
    print(_perguntaSelecionada);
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
              Questao(perguntas.elementAt(_perguntaSelecionada)),
              Resposta('Resposta 1'),
              Resposta('Resposta 2'),
              Resposta('Resposta 3'),
              
            ],
          )),
    );
  }
}

class PerguntaApp extends StatefulWidget {
  const PerguntaApp({super.key});

  @override
  _PerguntaAppState createState() {
    return _PerguntaAppState();
  }
}
