import 'package:flutter/material.dart';

enum Prioridad { baja, media, alta }

extension PrioridadTexto on Prioridad {
  String get etiqueta {
    switch (this) {
      case Prioridad.baja:
        return 'Baja';
      case Prioridad.media:
        return 'Media';
      case Prioridad.alta:
        return 'Alta';
    }
  }

  Color get color {
    switch (this) {
      case Prioridad.baja:
        return Colors.green;
      case Prioridad.media:
        return Colors.orange;
      case Prioridad.alta:
        return Colors.red;
    }
  }
}

/// Modelo de una tarea.
class Tarea {
  Tarea({
    required this.titulo,
    required this.descripcion,
    required this.fechaLimite,
    required this.prioridad,
    this.completada = false,
  });

  String titulo;
  String descripcion;
  DateTime fechaLimite;
  Prioridad prioridad;
  bool completada;
}

String formatearFecha(DateTime fecha) {
  final String dia = fecha.day.toString().padLeft(2, '0');
  final String mes = fecha.month.toString().padLeft(2, '0');
  return '$dia/$mes/${fecha.year}';
}

/// Ejercicio 10: Aplicación de tareas pendientes.
class TareasPendientes extends StatefulWidget {
  const TareasPendientes({super.key});

  @override
  State<TareasPendientes> createState() => _TareasPendientesState();
}

class _TareasPendientesState extends State<TareasPendientes> {
  final List<Tarea> _tareas = <Tarea>[];

  int get _completadas => _tareas.where((Tarea t) => t.completada).length;
  int get _pendientes => _tareas.length - _completadas;

  // Requisito 3: el formulario se abre en una segunda pantalla.
  Future<void> _abrirFormulario({Tarea? tarea}) async {
    final Tarea? resultado = await Navigator.push<Tarea>(
      context,
      MaterialPageRoute<Tarea>(
        builder: (_) => FormularioTarea(tarea: tarea),
      ),
    );

    if (resultado == null) {
      return;
    }

    setState(() {
      if (tarea == null) {
        _tareas.add(resultado);
      } else {
        tarea
          ..titulo = resultado.titulo
          ..descripcion = resultado.descripcion
          ..fechaLimite = resultado.fechaLimite
          ..prioridad = resultado.prioridad;
      }
    });
  }

  // Requisito 9: confirmación antes de eliminar.
  Future<void> _eliminar(Tarea tarea) async {
    final bool? confirmado = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Eliminar tarea'),
          content: Text('¿Desea eliminar "${tarea.titulo}"?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (confirmado == true) {
      setState(() => _tareas.remove(tarea));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('10. Tareas pendientes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // Requisito 2: botón flotante para agregar nuevas tareas.
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirFormulario,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: <Widget>[
          // Requisito 10: totales en la parte superior.
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                _Contador(titulo: 'Total', valor: _tareas.length),
                _Contador(titulo: 'Pendientes', valor: _pendientes),
                _Contador(titulo: 'Completadas', valor: _completadas),
              ],
            ),
          ),
          Expanded(
            // Requisito 1: pantalla principal con la lista de tareas.
            child: _tareas.isEmpty
                ? const Center(child: Text('No hay tareas registradas.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _tareas.length,
                    itemBuilder: (BuildContext context, int index) {
                      final Tarea tarea = _tareas[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: Checkbox(
                            value: tarea.completada,
                            onChanged: (bool? valor) => setState(
                                () => tarea.completada = valor ?? false),
                          ),
                          title: Text(
                            tarea.titulo,
                            // Requisito 7: texto tachado si está completada.
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              decoration: tarea.completada
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              color: tarea.completada ? Colors.grey : null,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              if (tarea.descripcion.isNotEmpty)
                                Text(tarea.descripcion),
                              const SizedBox(height: 4),
                              Row(
                                children: <Widget>[
                                  const Icon(Icons.event, size: 16),
                                  const SizedBox(width: 4),
                                  Text(formatearFecha(tarea.fechaLimite)),
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: tarea.prioridad.color
                                          .withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      tarea.prioridad.etiqueta,
                                      style: TextStyle(
                                        color: tarea.prioridad.color,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // Requisito 8: opciones para editar y eliminar.
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              IconButton(
                                onPressed: () => _abrirFormulario(tarea: tarea),
                                icon: const Icon(Icons.edit),
                              ),
                              IconButton(
                                onPressed: () => _eliminar(tarea),
                                icon: const Icon(Icons.delete,
                                    color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _Contador extends StatelessWidget {
  const _Contador({required this.titulo, required this.valor});

  final String titulo;
  final int valor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text('$valor',
            style:
                const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(titulo),
      ],
    );
  }
}

/// Segunda pantalla: formulario para agregar o editar una tarea.
class FormularioTarea extends StatefulWidget {
  const FormularioTarea({super.key, this.tarea});

  final Tarea? tarea;

  @override
  State<FormularioTarea> createState() => _FormularioTareaState();
}

class _FormularioTareaState extends State<FormularioTarea> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _tituloCtrl;
  late final TextEditingController _descripcionCtrl;

  DateTime? _fechaLimite;
  Prioridad _prioridad = Prioridad.media;
  bool _intentoGuardar = false;

  @override
  void initState() {
    super.initState();
    _tituloCtrl = TextEditingController(text: widget.tarea?.titulo ?? '');
    _descripcionCtrl =
        TextEditingController(text: widget.tarea?.descripcion ?? '');
    _fechaLimite = widget.tarea?.fechaLimite;
    _prioridad = widget.tarea?.prioridad ?? Prioridad.media;
  }

  @override
  void dispose() {
    _tituloCtrl.dispose();
    _descripcionCtrl.dispose();
    super.dispose();
  }

  // Requisito 5: la fecha se selecciona con showDatePicker.
  Future<void> _seleccionarFecha() async {
    final DateTime hoy = DateTime.now();
    final DateTime? fecha = await showDatePicker(
      context: context,
      initialDate: _fechaLimite ?? hoy,
      firstDate: DateTime(hoy.year - 1),
      lastDate: DateTime(hoy.year + 5),
    );
    if (fecha != null) {
      setState(() => _fechaLimite = fecha);
    }
  }

  void _guardar() {
    setState(() => _intentoGuardar = true);

    // Requisito 4: el título y la fecha límite son obligatorios.
    if (!_formKey.currentState!.validate() || _fechaLimite == null) {
      return;
    }

    Navigator.pop(
      context,
      Tarea(
        titulo: _tituloCtrl.text.trim(),
        descripcion: _descripcionCtrl.text.trim(),
        fechaLimite: _fechaLimite!,
        prioridad: _prioridad,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool esEdicion = widget.tarea != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(esEdicion ? 'Editar tarea' : 'Nueva tarea'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: <Widget>[
            TextFormField(
              controller: _tituloCtrl,
              decoration: const InputDecoration(
                labelText: 'Título',
                prefixIcon: Icon(Icons.title),
                border: OutlineInputBorder(),
              ),
              validator: (String? v) {
                if (v == null || v.trim().isEmpty) {
                  return 'El título es obligatorio.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descripcionCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _seleccionarFecha,
              icon: const Icon(Icons.calendar_month),
              label: Text(
                _fechaLimite == null
                    ? 'Seleccionar fecha límite'
                    : 'Fecha límite: ${formatearFecha(_fechaLimite!)}',
              ),
            ),
            if (_intentoGuardar && _fechaLimite == null)
              const Padding(
                padding: EdgeInsets.only(top: 8, left: 8),
                child: Text('La fecha límite es obligatoria.',
                    style: TextStyle(color: Colors.red, fontSize: 12)),
              ),
            const SizedBox(height: 16),
            // Requisito 6: la prioridad se selecciona desde una lista desplegable.
            DropdownButtonFormField<Prioridad>(
              initialValue: _prioridad,
              decoration: const InputDecoration(
                labelText: 'Prioridad',
                prefixIcon: Icon(Icons.flag),
                border: OutlineInputBorder(),
              ),
              items: Prioridad.values
                  .map((Prioridad p) => DropdownMenuItem<Prioridad>(
                        value: p,
                        child: Text(p.etiqueta),
                      ))
                  .toList(),
              onChanged: (Prioridad? valor) {
                if (valor != null) {
                  setState(() => _prioridad = valor);
                }
              },
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: _guardar,
              icon: const Icon(Icons.save),
              label: Text(esEdicion ? 'Guardar cambios' : 'Agregar tarea'),
            ),
          ],
        ),
      ),
    );
  }
}
