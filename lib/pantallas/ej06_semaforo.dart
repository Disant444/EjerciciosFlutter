import 'package:flutter/material.dart';

enum Luz { rojo, amarillo, verde }

/// Ejercicio 6: Semáforo interactivo.
class Semaforo extends StatefulWidget {
  const Semaforo({super.key});

  @override
  State<Semaforo> createState() => _SemaforoState();
}

class _SemaforoState extends State<Semaforo> {
  // Requisitos 1 y 5: variable de estado que inicia en rojo.
  Luz _luzActual = Luz.rojo;

  // Orden: Rojo -> Verde -> Amarillo -> Rojo
  void _cambiarLuz() {
    setState(() {
      if (_luzActual == Luz.rojo) {
        _luzActual = Luz.verde;
      } else if (_luzActual == Luz.verde) {
        _luzActual = Luz.amarillo;
      } else {
        _luzActual = Luz.rojo;
      }
    });
  }

  // Requisito 3: mensaje según la luz activa.
  String get _mensaje {
    switch (_luzActual) {
      case Luz.rojo:
        return 'Deténgase';
      case Luz.amarillo:
        return 'Prepárese';
      case Luz.verde:
        return 'Puede avanzar';
    }
  }

  Color get _colorActual {
    switch (_luzActual) {
      case Luz.rojo:
        return Colors.red;
      case Luz.amarillo:
        return Colors.amber;
      case Luz.verde:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('6. Semáforo interactivo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Requisito 2: cada luz es un Container circular.
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: <Widget>[
                    _CirculoLuz(
                      color: Colors.red,
                      encendida: _luzActual == Luz.rojo,
                    ),
                    const SizedBox(height: 16),
                    _CirculoLuz(
                      color: Colors.amber,
                      encendida: _luzActual == Luz.amarillo,
                    ),
                    const SizedBox(height: 16),
                    _CirculoLuz(
                      color: Colors.green,
                      encendida: _luzActual == Luz.verde,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  // Requisito 6: icono relacionado con tránsito.
                  Icon(Icons.traffic, color: _colorActual, size: 32),
                  const SizedBox(width: 8),
                  Text(
                    _mensaje,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: _colorActual,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: _cambiarLuz,
                icon: const Icon(Icons.change_circle),
                label: const Text('Cambiar luz'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Círculo de una luz del semáforo (apagada = tonalidad opaca).
class _CirculoLuz extends StatelessWidget {
  const _CirculoLuz({required this.color, required this.encendida});

  final Color color;
  final bool encendida;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: encendida ? color : color.withValues(alpha: 0.2),
        boxShadow: encendida
            ? <BoxShadow>[
                BoxShadow(
                  color: color.withValues(alpha: 0.7),
                  blurRadius: 24,
                  spreadRadius: 4,
                ),
              ]
            : null,
      ),
    );
  }
}
