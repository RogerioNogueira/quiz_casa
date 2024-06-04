import 'package:flutter/material.dart';

class Resultado extends StatelessWidget {
  final int pontuacao;

  const Resultado(this.pontuacao, {super.key});

  String get fraseResultado {
    if (pontuacao < 8) {
      return 'Dá pra melhorar !';
    } else if (pontuacao < 12) {
      return 'É..você é bom';
    } else if (pontuacao < 16) {
      return 'Sensacional !';
    } else {
      return 'Amostradinho!\n vou logo fazer sua passagem ';
    }
  }

  

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(fraseResultado,
          style: const TextStyle(
            fontSize: 28,
          ),
          textAlign: TextAlign.center),
    );
  }
}

 
