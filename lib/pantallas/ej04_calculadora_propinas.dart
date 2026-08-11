import 'package:flutter/material.dart';

/// Ejercicio 4: Calculadora de propinas.
class CalculadoraPropinas extends StatefulWidget {
  const CalculadoraPropinas({super.key});

  @override
  State<CalculadoraPropinas> createState() => _CalculadoraPropinasState();
}

class _CalculadoraPropinasState extends State<CalculadoraPropinas> {
  final TextEditingController _montoCtrl = TextEditingController();

  // Requisito 2 y 3: porcentajes disponibles en un DropdownButton.
  static const List<int> porcentajes = <int>[5, 10, 15, 20];
  int _porcentaje = 10;

  double? _propina;
  double? _total;
  String _error = '';

  @override
  void dispose() {
    _montoCtrl.dispose();
    super.dispose();
  }

  void _calcular() {
    final double? monto = double.tryParse(_montoCtrl.text.trim());

    // Requisitos 1 y 6: el monto debe ser un número mayor que cero.
    if (monto == null || monto <= 0) {
      setState(() {
        _error = 'Escriba un monto válido mayor que cero.';
        _propina = null;
        _total = null;
      });
      return;
    }

    setState(() {
      _error = '';
      _propina = monto * _porcentaje / 100;
      _total = monto + _propina!;
    });
  }

  // Requisito 5: botón para reiniciar la calculadora.
  void _reiniciar() {
    _montoCtrl.clear();
    setState(() {
      _porcentaje = 10;
      _propina = null;
      _total = null;
      _error = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('4. Calculadora de propinas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TextField(
              controller: _montoCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Monto de la cuenta',
                prefixText: 'RD\$ ',
                prefixIcon: Icon(Icons.receipt_long),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              initialValue: _porcentaje,
              decoration: const InputDecoration(
                labelText: 'Porcentaje de propina',
                prefixIcon: Icon(Icons.percent),
                border: OutlineInputBorder(),
              ),
              items: porcentajes
                  .map((int p) => DropdownMenuItem<int>(
                        value: p,
                        child: Text('$p %'),
                      ))
                  .toList(),
              onChanged: (int? valor) {
                if (valor != null) {
                  setState(() {
                    _porcentaje = valor;
                    _propina = null;
                    _total = null;
                  });
                }
              },
            ),
            const SizedBox(height: 24),
            Row(
              children: <Widget>[
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _calcular,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Calcular'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _reiniciar,
                    icon: const Icon(Icons.restart_alt),
                    label: const Text('Reiniciar'),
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
                  title:
                      Text(_error, style: const TextStyle(color: Colors.red)),
                ),
              ),
            // Requisito 4: resultados con dos posiciones decimales.
            if (_propina != null && _total != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: <Widget>[
                      _FilaResultado(
                        titulo: 'Propina ($_porcentaje %)',
                        valor: 'RD\$ ${_propina!.toStringAsFixed(2)}',
                      ),
                      const Divider(),
                      _FilaResultado(
                        titulo: 'Total a pagar',
                        valor: 'RD\$ ${_total!.toStringAsFixed(2)}',
                        destacado: true,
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

class _FilaResultado extends StatelessWidget {
  const _FilaResultado({
    required this.titulo,
    required this.valor,
    this.destacado = false,
  });

  final String titulo;
  final String valor;
  final bool destacado;

  @override
  Widget build(BuildContext context) {
    final TextStyle estilo = TextStyle(
      fontSize: destacado ? 20 : 16,
      fontWeight: destacado ? FontWeight.bold : FontWeight.normal,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(titulo, style: estilo),
          Text(valor, style: estilo),
        ],
      ),
    );
  }
}
