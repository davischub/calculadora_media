import 'package:ex0403/widgets/input_texto.dart';
import 'package:flutter/material.dart';
import 'package:ex0403/widgets/texto.dart';
import 'package:ex0403/widgets/botoes.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  String titulo = 'Cálculo da Média:';

  final TextEditingController _nomeController    = TextEditingController();
  final TextEditingController _provaController   = TextEditingController();
  final TextEditingController _projetoController = TextEditingController();
  final TextEditingController _listasController  = TextEditingController();
  double? _media;
  bool?   _aprovado;
  _click() {
    final prova   = double.tryParse(_provaController.text)   ?? 0;
    final projeto = double.tryParse(_projetoController.text) ?? 0;
    final listas  = double.tryParse(_listasController.text)  ?? 0;

    final resultado = (projeto * 0.5) + (prova * 0.3) + listas;

    // setState avisa o Flutter que os dados mudaram e redesenha a tela
    setState(() {
      _media    = resultado;
      _aprovado = resultado >= 6.0;
    });
  }
  _body() {
    return SingleChildScrollView( // permite rolar a tela se o conteúdo for grande
      child: Container(
        width: double.infinity, // ocupa toda a largura da tela
        color: Colors.white,
        padding: const EdgeInsets.all(16), // espaçamento interno
        child: Column(
          children: [

            Textos(titulo, Colors.black),
            InputTexto('Nome', 'Digite seu nome', controller: _nomeController),
            InputTexto('Prova', 'Digite a nota da prova', controller: _provaController),
            InputTexto('Projeto', 'Digite a nota do projeto', controller: _projetoController),
            InputTexto('Listas', 'Digite a nota das listas', controller: _listasController),
            Botoes('Calcular', onPressed: _click),

            if (_media != null)
              Textos(
                '${_nomeController.text} ${_aprovado! ? 'aprovado' : 'reprovado'} com ${_media!.toStringAsFixed(2)}',
                _aprovado! ? Colors.blue : Colors.red,
              ),

          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cálculo da Média'),
      ),
      body: _body(),
    );
  }
}

