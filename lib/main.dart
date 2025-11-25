import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // este es para el botn de salir
import 'dart:math';

void main() {
  runApp(const MiEcuacionApp());
}

class MiEcuacionApp extends StatelessWidget {
  const MiEcuacionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Cuadrática',
      debugShowCheckedModeBanner:
          false, // Quita eso feo que dice en la esquina "Debug"
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: const PantallaCalculadora(),
    );
  }
}

class PantallaCalculadora extends StatefulWidget {
  const PantallaCalculadora({super.key});

  @override
  State<PantallaCalculadora> createState() => _PantallaCalculadoraState();
}

class _PantallaCalculadoraState extends State<PantallaCalculadora> {
  // Controladores
  final TextEditingController _ctrlA = TextEditingController();
  final TextEditingController _ctrlB = TextEditingController();
  final TextEditingController _ctrlC = TextEditingController();

  String _resultado = '';
  bool _mostrarInputs = false;

  // BOTÓN 1: SOLICITAR LA ECUACION
  void _solicitarEcuacion() {
    setState(() {
      _mostrarInputs = true;
      _resultado = "Ingresa los valores y presiona Ejecutar.";
    });
  }

  // BOTÓN 2: EJECUTAR LA ECUACION
  void _calcularRaices() {
    if (_ctrlA.text.isEmpty || _ctrlB.text.isEmpty || _ctrlC.text.isEmpty) {
      setState(() {
        _resultado = "Faltan datos. Llena a, b y c.";
      });
      return;
    }

    double a = double.tryParse(_ctrlA.text) ?? 0;
    double b = double.tryParse(_ctrlB.text) ?? 0;
    double c = double.tryParse(_ctrlC.text) ?? 0;

    if (a == 0) {
      setState(() {
        _resultado = "No es una ecuación cuadrática (a = 0).";
      });
      return;
    }

    double discriminante = (b * b) - (4 * a * c);

    if (discriminante > 0) {
      double x1 = (-b + sqrt(discriminante)) / (2 * a);
      double x2 = (-b - sqrt(discriminante)) / (2 * a);
      setState(() {
        _resultado =
            "x1 = ${x1.toStringAsFixed(2)}\nx2 = ${x2.toStringAsFixed(2)}";
      });
    } else if (discriminante == 0) {
      double x = -b / (2 * a);
      setState(() {
        _resultado = "Raíz única: x = ${x.toStringAsFixed(2)}";
      });
    } else {
      double parteReal = -b / (2 * a);
      double parteImaginaria = sqrt(discriminante.abs()) / (2 * a);
      setState(() {
        _resultado =
            "Raíces Imaginarias:\n${parteReal.toStringAsFixed(2)} ± ${parteImaginaria.toStringAsFixed(2)}i";
      });
    }
  }

  // BOTÓN 3: SALIR DE DE LA APLICACION
  void _salirDeLaApp() {
    // Con esta funcion cerramos la aplicacion
    SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ecuación Segundo Grado'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Se muestra al presionar Botón 1
            if (_mostrarInputs) ...[
              const Text(
                "ax² + bx + c = 0",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: _crearInput(_ctrlA, "a")),
                  const SizedBox(width: 10),
                  Expanded(child: _crearInput(_ctrlB, "b")),
                  const SizedBox(width: 10),
                  Expanded(child: _crearInput(_ctrlC, "c")),
                ],
              ),
            ] else
              Expanded(
                child: Center(
                  child: Text(
                    "Pulsa 'Solicitar' para iniciar",
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // AQUI SE MUESTRA EL RESULTADO
            Container(
              padding: const EdgeInsets.all(15),
              width: double.infinity,
              color: Colors.grey[100],
              child: Text(
                _resultado,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, color: Colors.indigo),
              ),
            ),

            const Spacer(),

            // Botón 1: Solicitar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _solicitarEcuacion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[100],
                ),
                child: const Text(
                  "1. SOLICITAR ECUACIÓN",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Botón 2: Ejecutar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _mostrarInputs
                    ? _calcularRaices
                    : null, // Se activa solo si hay inputs
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text("2. EJECUTAR"),
              ),
            ),
            const SizedBox(height: 10),

            // Botón 3: Salir
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _salirDeLaApp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                ),
                child: const Text("3. SALIR"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _crearInput(TextEditingController ctrl, String label) {
    return TextField(
      controller: ctrl,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
        signed: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
