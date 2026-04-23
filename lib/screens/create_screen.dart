import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateScreen extends StatefulWidget {
  final Map<String, dynamic>? producto;
  const CreateScreen({super.key, this.producto});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _catCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();
  final supabase = Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    if (widget.producto != null) {
      _nombreCtrl.text = widget.producto!['nombre_producto'];
      _catCtrl.text = widget.producto!['categoria'];
      _precioCtrl.text = widget.producto!['precio'].toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    bool esEdicion = widget.producto != null;

    return Scaffold(
      backgroundColor: const Color(0xFFECEFF1),
      appBar: AppBar(
        title: Text(esEdicion ? "Editar Producto" : "Nuevo Producto"),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildInput("Nombre del Producto", _nombreCtrl, Icons.edit),
              const SizedBox(height: 16),
              _buildInput("Categoría", _catCtrl, Icons.category),
              const SizedBox(height: 16),
              _buildInput("Precio", _precioCtrl, Icons.attach_money, isNumber: true),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A237E),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                ),
                onPressed: _guardar,
                child: Text(esEdicion ? "ACTUALIZAR" : "GUARDAR", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController ctrl, IconData icon, {bool isNumber = false}) {
    return TextFormField(
      controller: ctrl,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.indigo),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      ),
      validator: (v) => v!.isEmpty ? "Campo obligatorio" : null,
    );
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    final datos = {
      'nombre_producto': _nombreCtrl.text,
      'categoria': _catCtrl.text,
      'precio': double.parse(_precioCtrl.text),
    };

    if (widget.producto == null) {
      await supabase.from('productos').insert(datos);
    } else {
      await supabase.from('productos').update(datos).eq('id', widget.producto!['id']);
    }
    Navigator.pop(context);
  }
}