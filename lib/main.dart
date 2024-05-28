import 'package:flutter/material.dart';
import './questao.dart';
import './resposta.dart';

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
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> perguntas = [
      {
        'texto': 'Qual é sua cor favorita?',
        'resposta': ['Branco', 'Vermelho', 'Amarelo', 'Azul'],
      },
      {
        'texto': 'Qual é o seu animal favorito?',
        'resposta': ['Dog', 'Cat', 'Jacaré', 'Tigre'],
      },
      {
        'texto': 'Qual sua faixa etária ?',
        'resposta': ['8 a 15', '16 a 24', '25 a 40', 'Mais de 40']
      }
    ];

    List<Widget> respostas = [];

    for (String textoResposta
        in perguntas[_perguntaSelecionada].cast()['resposta']) {
      respostas.add(Resposta(textoResposta, _responder));
    }

    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
              title: const Text('Perguntas'), backgroundColor: Colors.blue),
          body: Column(
            children: <Widget>[
              Questao(perguntas[_perguntaSelecionada]['texto'].toString()),
              ...respostas, 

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
