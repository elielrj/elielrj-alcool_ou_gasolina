import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _controllerAlcool = TextEditingController();
  final _controllerGasolina = TextEditingController();
  String _textoComResultado = '';

  void _calcular() {
    final valorDoAlcool = double.tryParse(_controllerAlcool.text.trim());
    final valorDaGasolina = double.tryParse(_controllerGasolina.text.trim());

    if (valorDoAlcool == null || valorDaGasolina == null) {
      setState(() {
        _textoComResultado = 'Valor inválido';
      });
    } else {
      double resultado = valorDoAlcool / valorDaGasolina;

      if (resultado >= 0.7) {
        setState(() {
          _textoComResultado = 'Utilize Gasolina';
        });
      } else {
        setState(() {
          _textoComResultado = 'Utilize Álcool';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("álcool ou Gasolina"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: Image.asset("images/logo.png"),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: Text(
                "Saiba qual a melhor opção para o seu carro",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            TextField(
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: "Preço Álcool, ex: 3.59"),
              style: const TextStyle(fontSize: 22),
              controller: _controllerAlcool,
            ),
            TextField(
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: "Preço Gasolina, ex: 1.59"),
              style: const TextStyle(fontSize: 22),
              controller: _controllerGasolina,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: ElevatedButton(
                onPressed: _calcular,
                child: const Text("Calcular"),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Text(
                _textoComResultado,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
