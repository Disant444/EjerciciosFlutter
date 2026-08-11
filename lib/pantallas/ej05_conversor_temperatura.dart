import 'package:flutter/material.dart';

enum TipoConversion { celsiusAFahrenheit, fahrenheitACelsius }

/// Ejercicio 5: Conversor de temperatura.
class ConversorTemperatura extends StatefulWidget {
  const ConversorTemperatura({super.key});

  @override
  State<ConversorTemperatura> createState() => _ConversorTemperaturaState();
}

class _ConversorTemperaturaState extends State<ConversorTemperatura> {
  final TextEditingController _tempCtrl = TextEditingController();

  TipoConversion _tipo = TipoConversion.celsiusAFahrenheit;
  String _resultado = '';
  String _error = '';

  @override
  void dispose() {
    _tempCtrl.dispose();
    super.dispose();
  }

  void _convertir() {
    // Requisito 3: validar que el campo contenga un número.
    final double? valor = double.tryParse(_tempCtrl.text.trim());
    if (valor == null) {
      setState(() {
        _error = 'Debe escribir un número válido.';
        _resultado = '';
      });
      return;
    }

    final double convertido;
    final String unidad;
    if (_tipo == TipoConversion.celsiusAFahrenheit) {
      convertido = (valor * 9 / 5) + 32;
      unidad = '°F';
    } else {
      convertido = (valor - 32) * 5 / 9;
      unidad = '°C';
    }

    setState(() {
      _error = '';
      // Requisitos 4 y 5: dos decimales e indicar la unidad.
      _resultado = '${convertido.toStringAsFixed(2)} $unidad';
    });
  }

  // Requisito 6: al cambiar el tipo de conversión se limpia el resultado.
  void _cambiarTipo(TipoConversion? nuevo) {
    if (nuevo == null) {
      return;
    }
    setState(() {
      _tipo = nuevo;
      _resultado = '';
      _error = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('5. Conversor de temperatura'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Requisito 1: campo para introducir la temperatura.
            TextField(
              controller: _tempCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                  decimal: true, signed: true),
              decoration: const InputDecoration(
                labelText: 'Temperatura',
                prefixIcon: Icon(Icons.thermostat),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            // Requisito 2: las dos opciones de conversión.
            Card(
              child: RadioGroup<TipoConversion>(
                groupValue: _tipo,
                onChanged: _cambiarTipo,
                child: const Column(
                  children: <Widget>[
                    RadioListTile<TipoConversion>(
                      value: TipoConversion.celsiusAFahrenheit,
                      title: Text('Celsius a Fahrenheit'),
                    ),
                    RadioListTile<TipoConversion>(
                      value: TipoConversion.fahrenheitACelsius,
                      title: Text('Fahrenheit a Celsius'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Requisito 7: botón Convertir.
            FilledButton.icon(
              onPressed: _convertir,
              icon: const Icon(Icons.swap_horiz),
              label: const Text('Convertir'),
            ),
            const SizedBox(height: 24),
            if (_error.isNotEmpty)
              Card(
                color: Colors.red.shade50,
                child: ListTile(
                  leading: const Icon(Icons.error, color: Colors.red),
                  title:
                      Text(_error, style: const TextStyle(color: Colors.red)),
                ),
              ),
            if (_resultado.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: <Widget>[
                      const Text('Resultado', style: TextStyle(fontSize: 16)),
                      const SizedBox(height: 8),
                      Text(
                        _resultado,
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
