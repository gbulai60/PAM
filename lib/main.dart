import 'package:flutter/material.dart';

void main() {
  runApp(const SpeedCalculatorApp());
}

class SpeedCalculatorApp extends StatelessWidget {
  const SpeedCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator viteză medie',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SpeedCalculatorPage(),
    );
  }
}

class SpeedCalculatorPage extends StatefulWidget {
  const SpeedCalculatorPage({super.key});

  @override
  State<SpeedCalculatorPage> createState() => _SpeedCalculatorPageState();
}

class _SpeedCalculatorPageState extends State<SpeedCalculatorPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _distanceController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  double? _result;

  @override
  void dispose() {
    _distanceController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  double? _parseDouble(String input) {
    if (input.isEmpty) return null;
    final normalized = input.replaceAll(',', '.');
    return double.tryParse(normalized);
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;

    final distance = _parseDouble(_distanceController.text);
    final time = _parseDouble(_timeController.text);

    if (distance == null || time == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Introduceți valori numerice valide.')),
      );
      return;
    }

    if (time == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Timpul nu poate fi 0 (împărțire la zero).')),
      );
      return;
    }

    final speed = distance / time;

    setState(() {
      _result = speed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator viteză medie')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Introduceți distanța (km) și timpul (ore):',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 12),

              // Câmp pentru distanță
              TextFormField(
                controller: _distanceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Distanța (km)',
                  border: OutlineInputBorder(),
                  hintText: 'Ex: 120.5 sau 120,5',
                ),
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) return 'Introduceți distanța.';
                  final parsed = _parseDouble(v);
                  if (parsed == null) return 'Valoare numerică invalidă.';
                  if (parsed < 0) return 'Distanța nu poate fi negativă.';
                  return null;
                },
              ),

              const SizedBox(height: 12),

              // Câmp pentru timp
              TextFormField(
                controller: _timeController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Timpul (ore)',
                  border: OutlineInputBorder(),
                  hintText: 'Ex: 2 sau 1.5 sau 1,5',
                ),
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) return 'Introduceți timpul.';
                  final parsed = _parseDouble(v);
                  if (parsed == null) return 'Valoare numerică invalidă.';
                  if (parsed < 0) return 'Timpul nu poate fi negativ.';
                  return null;
                },
              ),

              const SizedBox(height: 18),

              ElevatedButton(
                onPressed: _calculate,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.0),
                  child: Text('Calculează', style: TextStyle(fontSize: 16)),
                ),
              ),

              const SizedBox(height: 18),

              // Afișare rezultat
              if (_result != null)
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      'Viteza medie: ${_result!.toStringAsFixed(2)} km/h',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),

              const Spacer(),
              const Text(
                'Notă: Introducerea acceptă "," sau "." ca separator zecimal. Timpul trebuie exprimat în ore.',
                style: TextStyle(fontSize: 12, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
