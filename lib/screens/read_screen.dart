import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'create_screen.dart';

class ReadScreen extends StatefulWidget {
  const ReadScreen({super.key});

  @override
  State<ReadScreen> createState() => _ReadScreenState();
}

class _ReadScreenState extends State<ReadScreen> {
  final supabase = Supabase.instance.client;

  // Función para forzar la actualización manual
  Future<void> _refreshData() async {
    setState(() {}); 
  }

  void _confirmarEliminacion(int id, String nombre) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirmar acción"),
        content: Text("¿Eliminar '$nombre' permanentemente?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red[900]),
            onPressed: () async {
              await supabase.from('productos').delete().eq('id', id);
              if (mounted) Navigator.pop(context);
            },
            child: const Text("Eliminar", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECEFF1), // Fondo Gris Azulado muy claro
      appBar: AppBar(
        title: const Text("Inventario de Productos", style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: const Color(0xFF1A237E), // Azul Cobalto
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshData, // BOTÓN DE ACTUALIZAR
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData, // ACTUALIZAR AL DESLIZAR
        child: StreamBuilder<List<Map<String, dynamic>>>(
          stream: supabase.from('productos').stream(primaryKey: ['id']).order('nombre_producto'),
          builder: (context, snapshot) {
            if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
            final productos = snapshot.data!;

            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final item = productos[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blueGrey.shade100),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.inventory, color: Color(0xFF1A237E)),
                    title: Text(item['nombre_producto'], style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${item['categoria']} | \$${item['precio']}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(icon: const Icon(Icons.edit, color: Colors.indigo), 
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => CreateScreen(producto: item)))),
                        IconButton(icon: const Icon(Icons.delete_outline, color: Colors.redAccent), 
                          onPressed: () => _confirmarEliminacion(item['id'], item['nombre_producto'])),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1A237E),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const CreateScreen())),
      ),
    );
  }
}