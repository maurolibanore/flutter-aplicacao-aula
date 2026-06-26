import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculadoraIMC(),
    );
  }
}

class CalculadoraIMC extends StatefulWidget {
  const CalculadoraIMC({super.key});

  @override
  State<StatefulWidget> createState() {
    return CalculadoraIMCState();
  }
}

class CalculadoraIMCState extends State<CalculadoraIMC> {
  final pesoController = TextEditingController();
  final alturaController = TextEditingController();

  String resultado = 'Informe seus dados';

  void calcular() {
    double peso = double.tryParse(pesoController.text.replaceAll(',', '.')) ?? 0.0;
    double altura = double.tryParse(alturaController.text.replaceAll(',', '.')) ?? 0.0;

    // verificacao de erros 
    if (peso <= 0 || altura <= 0) {
      setState(() {
        resultado = 'Por favor, insira valores válidos.';
      });
      return;
    }

    double imc = peso / (altura * altura);
    String classificacao = '';

    if (imc < 18.5) {
      classificacao = 'Abaixo do peso';
    } else if (imc < 24.9) {
      classificacao = 'Peso normal';
    } else if (imc < 29.9) {
      classificacao = 'Sobrepeso';
    } else {
      classificacao = 'Obesidade';
    }

    setState(() {
      resultado = 'IMC: ${imc.toStringAsFixed(2)}\n($classificacao)';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
        backgroundColor: Colors.teal.shade200, 
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly, 
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TextField(
                controller: pesoController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Digite seu peso (ex: 70.5)",
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TextField(
                controller: alturaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Digite sua altura em metros (ex: 1.75)",
                ),
              ),
            ),
            
            ElevatedButton(
              onPressed: calcular,
              child: const Text('Calcular IMC', style: TextStyle(fontSize: 22)),
            ),
            
            Text(
              resultado,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26),
            )
          ],
        ),
      ),
    );
  }
}