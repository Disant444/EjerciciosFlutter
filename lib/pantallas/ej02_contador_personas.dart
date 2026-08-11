import 'package:flutter/material.dart';

/// Ejercicio 2: Contador de personas.
class ContadorPersonas extends StatefulWidget {
  const ContadorPersonas({super.key});

  @override
  State<ContadorPersonas> createState() => _ContadorPersonasState();
}

class _ContadorPersonasState extends State<ContadorPersonas> {
  static const int capacidadMaxima = 20;

  // Requisito 1: el contador comienza en cero.
  int _personas = 0;

  void _agregar() {
    setState(() => _personas++);
  }

  void _restar() {
    // Requisito 2: no se permite un valor menor que cero.
    if (_personas > 0) {
      setState(() => _personas--);
    }
  }

  // Requisito 4: confirmación antes de reiniciar.
  Future<void> _reiniciar() async {
    final bool? confirmado = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Reiniciar contador'),
          content: const Text('¿Seguro que desea colocar el contador en cero?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Reiniciar'),
            ),
          ],
        );
      },
    );

    if (confirmado == true) {
      setState(() => _personas = 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool capacidadAlcanzada = _personas >= capacidadMaxima;

    return Scaffold(
      appBar: AppBar(
        title: const Text('2. Contador de personas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('Personas dentro del lugar',
                  style: TextStyle(fontSize: 18)),
              const SizedBox(height: 12),
              Text(
                '$_personas',
                style: TextStyle(
                  fontSize: 96,
                  fontWeight: FontWeight.bold,
                  color: capacidadAlcanzada
                      ? Colors.red
                      : Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              // Requisito 5: mensaje al llegar a 20 personas.
              if (capacidadAlcanzada)
                const Text(
                  'Capacidad alcanzada',
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  FilledButton.icon(
                    onPressed: _agregar,
                    icon: const Icon(Icons.person_add),
                    label: const Text('Agregar'),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.tonalIcon(
                    onPressed: _personas > 0 ? _restar : null,
                    icon: const Icon(Icons.person_remove),
                    label: const Text('Restar'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _reiniciar,
                icon: const Icon(Icons.restart_alt),
                label: const Text('Reiniciar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
