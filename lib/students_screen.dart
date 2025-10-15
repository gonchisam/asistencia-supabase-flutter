import 'package:flutter/material.dart';
import 'package:asistencia_supabase_app/main.dart';
import 'package:asistencia_supabase_app/add_student_screen.dart';
import 'package:asistencia_supabase_app/take_attendance_screen.dart';
import 'package:asistencia_supabase_app/statistics_screen.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  late final Future<List<Map<String, dynamic>>> _studentsFuture;

  @override
  void initState() {
    super.initState();
    _studentsFuture = _getStudents();
  }

  Future<List<Map<String, dynamic>>> _getStudents() async {
    final data = await supabase.from('estudiante').select().order('nombre', ascending: true);
    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Estudiantes'),
        // Sección añadida para el botón de estadísticas
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Ver Estadísticas',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const StatisticsScreen()),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(20.0),
          child: Text(
            'Toca un estudiante para tomar asistencia',
            style: TextStyle(color: Colors.white.withOpacity(0.8)),
          ),
        ),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _studentsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final students = snapshot.data!;
          if (students.isEmpty) {
            return const Center(child: Text('No hay estudiantes registrados.'));
          }

          return ListView.builder(
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(student['nombre']),
                  subtitle: Text('CI: ${student['ci']} - Curso: ${student['curso']}'),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => TakeAttendanceScreen(
                          studentId: student['id'],
                          studentName: student['nombre'],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddStudentScreen()),
          );
          setState(() {
            _studentsFuture = _getStudents();
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}