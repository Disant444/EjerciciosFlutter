import 'package:flutter/material.dart';

/// Ejercicio 7: Formulario de registro de estudiante.
class RegistroEstudiante extends StatefulWidget {
  const RegistroEstudiante({super.key});

  @override
  State<RegistroEstudiante> createState() => _RegistroEstudianteState();
}

class _RegistroEstudianteState extends State<RegistroEstudiante> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _matriculaCtrl = TextEditingController();
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _correoCtrl = TextEditingController();
  final TextEditingController _edadCtrl = TextEditingController();

  static const List<String> carreras = <String>[
    'Ingeniería en Sistemas',
    'Ingeniería Industrial',
    'Medicina',
    'Derecho',
    'Administración de Empresas',
  ];

  String? _carrera;
  String? _sexo;
  bool _aceptaTerminos = false;
  // Los errores de sexo y términos solo se muestran tras intentar registrar.
  bool _intentoRegistro = false;

  @override
  void dispose() {
    _matriculaCtrl.dispose();
    _nombreCtrl.dispose();
    _correoCtrl.dispose();
    _edadCtrl.dispose();
    super.dispose();
  }

  void _registrar() {
    final bool formularioValido = _formKey.currentState!.validate();

    setState(() => _intentoRegistro = true);

    // Requisito 7: no se completa el registro si existen errores.
    if (!formularioValido || _sexo == null || !_aceptaTerminos) {
      return;
    }

    showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Registro exitoso'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Matrícula: ${_matriculaCtrl.text.trim()}'),
              Text('Nombre: ${_nombreCtrl.text.trim()}'),
              Text('Correo: ${_correoCtrl.text.trim()}'),
              Text('Carrera: $_carrera'),
              Text('Edad: ${_edadCtrl.text.trim()}'),
              Text('Sexo: $_sexo'),
              const Text('Términos: aceptados'),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
            // Requisito 8: opción para limpiar el formulario tras registrar.
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                _limpiar();
              },
              child: const Text('Limpiar formulario'),
            ),
          ],
        );
      },
    );
  }

  void _limpiar() {
    _formKey.currentState!.reset();
    _matriculaCtrl.clear();
    _nombreCtrl.clear();
    _correoCtrl.clear();
    _edadCtrl.clear();
    setState(() {
      _carrera = null;
      _sexo = null;
      _aceptaTerminos = false;
      _intentoRegistro = false;
    });
  }

  // Requisito 1: todos los campos son obligatorios.
  String? _obligatorio(String? valor, String campo) {
    if (valor == null || valor.trim().isEmpty) {
      return 'La $campo es obligatoria.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('7. Registro de estudiante'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: <Widget>[
            TextFormField(
              controller: _matriculaCtrl,
              decoration: const InputDecoration(
                labelText: 'Matrícula',
                prefixIcon: Icon(Icons.badge),
                border: OutlineInputBorder(),
              ),
              validator: (String? v) => _obligatorio(v, 'matrícula'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nombreCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre completo',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              validator: (String? v) {
                if (v == null || v.trim().isEmpty) {
                  return 'El nombre es obligatorio.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Requisito 3: el correo debe contener @ y un punto.
            TextFormField(
              controller: _correoCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Correo electrónico',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
              validator: (String? v) {
                final String correo = v?.trim() ?? '';
                if (correo.isEmpty) {
                  return 'El correo es obligatorio.';
                }
                if (!correo.contains('@') || !correo.contains('.')) {
                  return 'El correo debe contener @ y un punto.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Requisito 4: la carrera se selecciona desde una lista desplegable.
            DropdownButtonFormField<String>(
              initialValue: _carrera,
              decoration: const InputDecoration(
                labelText: 'Carrera',
                prefixIcon: Icon(Icons.school),
                border: OutlineInputBorder(),
              ),
              items: carreras
                  .map((String c) =>
                      DropdownMenuItem<String>(value: c, child: Text(c)))
                  .toList(),
              onChanged: (String? valor) => setState(() => _carrera = valor),
              validator: (String? v) =>
                  v == null ? 'Seleccione una carrera.' : null,
            ),
            const SizedBox(height: 16),
            // Requisito 2: la edad debe ser un número mayor que cero.
            TextFormField(
              controller: _edadCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad',
                prefixIcon: Icon(Icons.cake),
                border: OutlineInputBorder(),
              ),
              validator: (String? v) {
                final String texto = v?.trim() ?? '';
                if (texto.isEmpty) {
                  return 'La edad es obligatoria.';
                }
                final int? edad = int.tryParse(texto);
                if (edad == null || edad <= 0) {
                  return 'La edad debe ser un número mayor que cero.';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // Requisito 5: el sexo se selecciona con botones de opción.
            const Text('Sexo', style: TextStyle(fontWeight: FontWeight.bold)),
            RadioGroup<String>(
              groupValue: _sexo,
              onChanged: (String? valor) => setState(() => _sexo = valor),
              child: const Column(
                children: <Widget>[
                  RadioListTile<String>(
                    value: 'Masculino',
                    title: Text('Masculino'),
                  ),
                  RadioListTile<String>(
                    value: 'Femenino',
                    title: Text('Femenino'),
                  ),
                ],
              ),
            ),
            if (_intentoRegistro && _sexo == null)
              const Padding(
                padding: EdgeInsets.only(left: 16),
                child: Text('Seleccione el sexo.',
                    style: TextStyle(color: Colors.red, fontSize: 12)),
              ),
            const SizedBox(height: 8),
            // Requisito 6: los términos se aceptan mediante un Checkbox.
            CheckboxListTile(
              value: _aceptaTerminos,
              onChanged: (bool? valor) =>
                  setState(() => _aceptaTerminos = valor ?? false),
              title: const Text('Acepto los términos y condiciones'),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            if (_intentoRegistro && !_aceptaTerminos)
              const Padding(
                padding: EdgeInsets.only(left: 16),
                child: Text('Debe aceptar los términos y condiciones.',
                    style: TextStyle(color: Colors.red, fontSize: 12)),
              ),
            const SizedBox(height: 24),
            Row(
              children: <Widget>[
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _registrar,
                    icon: const Icon(Icons.save),
                    label: const Text('Registrar'),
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
          ],
        ),
      ),
    );
  }
}
