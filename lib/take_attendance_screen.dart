import 'package:flutter/material.dart';
import 'package:asistencia_supabase_app/main.dart'; // Importamos para usar 'supabase'

class TakeAttendanceScreen extends StatefulWidget {
  final String studentId; // ✅ Ahora espera un texto
  final String studentName;

  const TakeAttendanceScreen({
    super.key,
    required this.studentId,
    required this.studentName,
  });

  @override
  State<TakeAttendanceScreen> createState() => _TakeAttendanceScreenState();
}

class _TakeAttendanceScreenState extends State<TakeAttendanceScreen> {
  bool _isLoading = false;

  // Función para guardar el registro de asistencia.
  Future<void> _saveAttendance(String status) async {
    setState(() {
      _isLoading = true;
    });

    final today = DateTime.now().toIso8601String().substring(0, 10); // Formato YYYY-MM-DD

    try {
      // Usamos .upsert() para evitar duplicados.
      // Si ya existe un registro para este estudiante en esta fecha, lo actualiza.
      // Si no existe, lo inserta.
      await supabase.from('asistencia').upsert({
        'estudiante_id': widget.studentId,
        'fecha': today,
        'estado': status,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Asistencia guardada: $status'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al guardar: ${error.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tomar Asistencia'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(30.0),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Text(
              widget.studentName,
              style: const TextStyle(fontSize: 18, color: Colors.white70),
            ),
          ),
        ),
      ),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Seleccione el estado para hoy:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () => _saveAttendance('Presente'),
                icon: const Icon(Icons.check_circle),
                label: const Text('Presente'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => _saveAttendance('Tarde'),
                icon: const Icon(Icons.hourglass_bottom),
                label: const Text('Tarde'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => _saveAttendance('Ausente'),
                icon: const Icon(Icons.cancel),
                label: const Text('Ausente'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}