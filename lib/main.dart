import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/read_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Conexión con supabase
  await Supabase.initialize(
    url: 'https://ywelsdsbzckbmorribin.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl3ZWxzZHNiemNrYm1vcnJpYmluIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY4OTEwNzAsImV4cCI6MjA5MjQ2NzA3MH0.kogYA8qJepRtYR_o3rUt2U-N2p80HZSgx5naPGvyJ9M',
  );

  runApp(const GroceryApp());
}

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Inventario de Productos',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const ReadScreen(),
    );
  }
}