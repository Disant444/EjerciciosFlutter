import 'package:flutter/material.dart';

import 'pantallas/ej01_tarjeta_presentacion.dart';
import 'pantallas/ej02_contador_personas.dart';
import 'pantallas/ej03_calculadora_edad.dart';
import 'pantallas/ej04_calculadora_propinas.dart';
import 'pantallas/ej05_conversor_temperatura.dart';
import 'pantallas/ej06_semaforo.dart';
import 'pantallas/ej07_registro_estudiante.dart';
import 'pantallas/ej08_lista_compras.dart';
import 'pantallas/ej09_catalogo_productos.dart';
import 'pantallas/ej10_tareas_pendientes.dart';

void main() {
  runApp(const EjerciciosApp());
}

class EjerciciosApp extends StatelessWidget {
  const EjerciciosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ejercicios Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const PantallaInicio(),
    );
  }
}

/// Datos de cada opción del menú principal.
class EjercicioMenu {
  const EjercicioMenu(this.numero, this.titulo, this.icono, this.constructor);

  final int numero;
  final String titulo;
  final IconData icono;
  final WidgetBuilder constructor;
}

/// Menú principal: lista los 10 ejercicios y navega a cada uno.
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  static final List<EjercicioMenu> ejercicios = <EjercicioMenu>[
    EjercicioMenu(1, 'Tarjeta de presentación', Icons.badge,
        (BuildContext context) => const TarjetaPresentacion()),
    EjercicioMenu(2, 'Contador de personas', Icons.groups,
        (BuildContext context) => const ContadorPersonas()),
    EjercicioMenu(3, 'Calculadora de edad', Icons.cake,
        (BuildContext context) => const CalculadoraEdad()),
    EjercicioMenu(4, 'Calculadora de propinas', Icons.restaurant,
        (BuildContext context) => const CalculadoraPropinas()),
    EjercicioMenu(5, 'Conversor de temperatura', Icons.thermostat,
        (BuildContext context) => const ConversorTemperatura()),
    EjercicioMenu(6, 'Semáforo interactivo', Icons.traffic,
        (BuildContext context) => const Semaforo()),
    EjercicioMenu(7, 'Registro de estudiante', Icons.school,
        (BuildContext context) => const RegistroEstudiante()),
    EjercicioMenu(8, 'Lista de compras', Icons.shopping_cart,
        (BuildContext context) => const ListaCompras()),
    EjercicioMenu(9, 'Catálogo de productos', Icons.storefront,
        (BuildContext context) => const CatalogoProductos()),
    EjercicioMenu(10, 'Tareas pendientes', Icons.checklist,
        (BuildContext context) => const TareasPendientes()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicios Flutter'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: ejercicios.length,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(height: 8),
        itemBuilder: (BuildContext context, int index) {
          final EjercicioMenu ejercicio = ejercicios[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text('${ejercicio.numero}')),
              title: Text(ejercicio.titulo),
              trailing: Icon(ejercicio.icono),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(builder: ejercicio.constructor),
              ),
            ),
          );
        },
      ),
    );
  }
}
