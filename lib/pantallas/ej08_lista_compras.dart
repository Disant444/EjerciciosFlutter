import 'package:flutter/material.dart';

/// Modelo de datos sencillo para un producto de la lista de compras.
class ItemCompra {
  ItemCompra({required this.nombre, this.comprado = false});

  final String nombre;
  bool comprado;
}

/// Ejercicio 8: Lista de compras.
class ListaCompras extends StatefulWidget {
  const ListaCompras({super.key});

  @override
  State<ListaCompras> createState() => _ListaComprasState();
}

class _ListaComprasState extends State<ListaCompras> {
  final TextEditingController _productoCtrl = TextEditingController();
  final List<ItemCompra> _productos = <ItemCompra>[];

  @override
  void dispose() {
    _productoCtrl.dispose();
    super.dispose();
  }

  // Requisito 1: no se agregan productos con nombre vacío.
  void _agregar() {
    final String nombre = _productoCtrl.text.trim();
    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Escriba el nombre del producto.')),
      );
      return;
    }
    setState(() {
      _productos.add(ItemCompra(nombre: nombre));
      _productoCtrl.clear();
    });
  }

  // Requisito 6: confirmación antes de eliminar.
  Future<void> _eliminar(int indice) async {
    final bool? confirmado = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Eliminar producto'),
          content: Text('¿Desea eliminar "${_productos[indice].nombre}"?'),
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
      setState(() => _productos.removeAt(indice));
    }
  }

  // Requisito 8: eliminar todos los productos comprados.
  void _eliminarComprados() {
    setState(() => _productos.removeWhere((ItemCompra p) => p.comprado));
  }

  int get _pendientes => _productos.where((ItemCompra p) => !p.comprado).length;

  @override
  Widget build(BuildContext context) {
    final bool hayComprados = _productos.any((ItemCompra p) => p.comprado);

    return Scaffold(
      appBar: AppBar(
        title: const Text('8. Lista de compras'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: <Widget>[
          IconButton(
            tooltip: 'Eliminar comprados',
            onPressed: hayComprados ? _eliminarComprados : null,
            icon: const Icon(Icons.delete_sweep),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _productoCtrl,
                    onSubmitted: (_) => _agregar(),
                    decoration: const InputDecoration(
                      labelText: 'Producto',
                      prefixIcon: Icon(Icons.shopping_basket),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton.icon(
                  onPressed: _agregar,
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar'),
                ),
              ],
            ),
          ),
          // Requisito 7: cantidad de productos pendientes.
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Text(
              'Pendientes: $_pendientes de ${_productos.length}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: _productos.isEmpty
                ? const Center(child: Text('No hay productos en la lista.'))
                // Requisito 2: los productos se muestran en un ListView.
                : ListView.builder(
                    itemCount: _productos.length,
                    itemBuilder: (BuildContext context, int index) {
                      final ItemCompra producto = _productos[index];
                      return CheckboxListTile(
                        // Requisito 3: cada producto tiene un Checkbox.
                        value: producto.comprado,
                        onChanged: (bool? valor) =>
                            setState(() => producto.comprado = valor ?? false),
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(
                          producto.nombre,
                          // Requisito 4: texto tachado si fue comprado.
                          style: TextStyle(
                            decoration: producto.comprado
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: producto.comprado ? Colors.grey : null,
                          ),
                        ),
                        // Requisito 5: botón para eliminar el producto.
                        secondary: IconButton(
                          onPressed: () => _eliminar(index),
                          icon: const Icon(Icons.delete, color: Colors.red),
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
