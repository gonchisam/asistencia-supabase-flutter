import 'package:asistencia_supabase_app/students_screen.dart'; // <--- AÑADE ESTA LÍNEA
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// ... el resto de tus imports

Future<void> main() async {
  // 1. Asegura que Flutter esté inicializado antes de llamar a código nativo.
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inicializa Supabase.
  await Supabase.initialize(
    url: 'https://dlxfiqnhsqoijewaceed.supabase.co',      // URL
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRseGZpcW5oc3FvaWpld2FjZWVkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk2OTU5NDgsImV4cCI6MjA3NTI3MTk0OH0.6SgV9G8s9xrzkmYkt9oq1xFph5Ky8VS9zRPmJP6HGxk', // ◀️ Pega tu anon key aquí
  );

  // 3. Inicia la aplicación Flutter.
  runApp(const MyApp());
}

// instancia global para acceder
// al cliente de Supabase desde cualquier parte de tu app.
final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Asistencia',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const StudentsScreen(),
    );
  }
}

// página de inicio
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Asistencia con Supabase'),
      ),
      body: Center(
        child: Text(
          '¡App conectada correctamente!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}