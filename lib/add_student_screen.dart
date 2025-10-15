import 'package:flutter/material.dart';
import 'package:asistencia_supabase_app/main.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  // Una 'key' para identificar y validar nuestro formulario.
  final _formKey = GlobalKey<FormState>();

  // Controladores para obtener el texto de los campos.
  final _ciController = TextEditingController();
  final _nombreController = TextEditingController();
  final _cursoController = TextEditingController();

  bool _isLoading = false;

  // Función para guardar los datos en Supabase.
  Future<void> _addStudent() async {
    // 1. Valida el formulario. Si no es válido, no hace nada.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // 2. Inserta los datos en la tabla 'estudiante'.
      await supabase.from('estudiante').insert({
        'ci': _ciController.text,
        'nombre': _nombreController.text,
        'curso': _cursoController.text,
      });

      // 3. Muestra un mensaje de éxito.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Estudiante guardado con éxito')),
        );
        // 4. Cierra la pantalla del formulario.
        Navigator.of(context).pop();
      }
    } catch (error) {
      // 5. Si hay un error, muéstralo.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar: $error')),
        );
      }
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Añadir Nuevo Estudiante'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _ciController,
                decoration: const InputDecoration(labelText: 'Cédula de Identidad (CI)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, ingrese el CI';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(labelText: 'Nombre Completo'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, ingrese el nombre';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _cursoController,
                decoration: const InputDecoration(labelText: 'Curso'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor, ingrese el curso';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              _isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                onPressed: _addStudent,
                child: const Text('Guardar Estudiante'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}