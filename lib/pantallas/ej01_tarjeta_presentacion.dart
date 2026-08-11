import 'package:flutter/material.dart';

/// Ejercicio 1: Tarjeta de presentación personal.
class TarjetaPresentacion extends StatelessWidget {
  const TarjetaPresentacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('1. Tarjeta de presentación'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // Requisito 1: la fotografía se muestra en forma circular.
              const CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage('assets/img/perfil.png'),
              ),
              const SizedBox(height: 16),
              // Requisito 2: el nombre tiene un tamaño de letra mayor.
              const Text(
                'Dionis Alberto Santos Duran',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Desarrollador de aplicaciones móviles',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 20),
              // Requisito 5: una Card agrupa los datos de contacto.
              Card(
                elevation: 3,
                child: Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxWidth: 420),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 16),
                  child: const Column(
                    children: <Widget>[
                      // Requisito 3: teléfono y correo con sus iconos.
                      _FilaDato(icono: Icons.phone, texto: '+1 809 555 1234'),
                      Divider(),
                      _FilaDato(
                          icono: Icons.email, texto: 'sdionis665@gmail.com'),
                      Divider(),
                      _FilaDato(
                          icono: Icons.location_city,
                          texto: 'Santo Domingo, República Dominicana'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Estudiante de desarrollo de software apasionado por crear '
                  'aplicaciones móviles sencillas y útiles. Me gusta aprender '
                  'cosas nuevas y trabajar en equipo.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, height: 1.4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Fila reutilizable: icono + texto.
class _FilaDato extends StatelessWidget {
  const _FilaDato({required this.icono, required this.texto});

  final IconData icono;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: <Widget>[
          Icon(icono, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(child: Text(texto, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
