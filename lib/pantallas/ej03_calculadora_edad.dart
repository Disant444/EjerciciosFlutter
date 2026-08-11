import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Ejercicio 3: Calculadora de edad.
class CalculadoraEdad extends StatefulWidget {
  const CalculadoraEdad({super.key});

  @override
  State<CalculadoraEdad> createState() => _CalculadoraEdadState();
}

class _CalculadoraEdadState extends State<CalculadoraEdad> {
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _anioCtrl = TextEditingController();

  String _resultado = '';
  String _error = '';

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _anioCtrl.dispose();
    super.dispose();
  }

  void _calcular() {
    final String nombre = _nombreCtrl.text.trim();
    final String textoAnio = _anioCtrl.text.trim();
    final int anioActual = DateTime.now().year;

    // Requisito 1: el nombre no puede quedar vacío.
    if (nombre.isEmpty) {
      _mostrarError('Debe escribir su nombre.');
      return;
    }

    // Requisito 2: el año debe ser un valor numérico.
    final int? anio = int.tryParse(textoAnio);
    if (anio == null) {
      _mostrarError('El año de nacimiento debe ser un número.');
      return;
    }

    // Requisito 4: el año debe ser mayor que 1900.
    if (anio <= 1900) {
      _mostrarError('El año debe ser mayor que 1900.');
      return;
    }

    // Requisito 3: el año no puede ser mayor que el año actual.
    if (anio > anioActual) {
      _mostrarError('El año no puede ser mayor que $anioActual.');
      return;
    }

    setState(() {
      _error = '';
      _resultado = '$nombre, tienes aproximadamente ${anioActual - anio} años.';
    });
  }

  // Requisito 5: mensaje de error si los datos son incorrectos.
  void _mostrarError(String mensaje) {
    setState(() {
      _error = mensaje;
      _resultado = '';
    });
  }

  // Requisito 6: botón para limpiar todos los campos.
  void _limpiar() {
    _nombreCtrl.clear();
    _anioCtrl.clear();
    setState(() {
      _resultado = '';
      _error = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('3. Calculadora de edad'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TextField(
              controller: _nombreCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _anioCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: const InputDecoration(
                labelText: 'Año de nacimiento',
                prefixIcon: Icon(Icons.calendar_today),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: <Widget>[
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _calcular,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Calcular edad'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _limpiar,
                    icon: const Icon(Icons.cleaning_services),
                    label: const Text('Limpiar'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (_error.isNotEmpty)
              Card(
                color: Colors.red.shade50,
                child: ListTile(
                  leading: const Icon(Icons.error, color: Colors.red),
                  title: Text(_error,
                      style: const TextStyle(color: Colors.red)),
                ),
              ),
            if (_resultado.isNotEmpty)
              Card(
                color: Colors.green.shade50,
                child: ListTile(
                  leading: const Icon(Icons.check_circle, color: Colors.green),
                  title: Text(
                    _resultado,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
