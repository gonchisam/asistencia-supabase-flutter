import 'package:flutter/material.dart';
import 'package:asistencia_supabase_app/main.dart'; // Para usar 'supabase'

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  late final Future<List<Map<String, dynamic>>> _statsFuture;

  @override
  void initState() {
    super.initState();
    // Consultamos la VIEW 'student_stats' en lugar de una tabla.
    _statsFuture = supabase.from('student_stats').select().order('nombre');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estadísticas de Asistencia'),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _statsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final stats = snapshot.data!;
          if (stats.isEmpty) {
            return const Center(child: Text('No hay datos para mostrar.'));
          }

          return ListView.builder(
            itemCount: stats.length,
            itemBuilder: (context, index) {
              final studentStat = stats[index];
              final percentage = studentStat['attendance_percentage'];
              // Convertimos el número a double para que sea más seguro
              final double percentageDouble = (percentage is int) ? percentage.toDouble() : percentage;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        studentStat['nombre'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Porcentaje de Asistencia: ${percentageDouble.toStringAsFixed(1)}%',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      // Barra de progreso para una mejor visualización
                      LinearProgressIndicator(
                        value: percentageDouble / 100, // El valor debe ser entre 0.0 y 1.0
                        backgroundColor: Colors.grey[300],
                        color: percentageDouble > 80 ? Colors.green : (percentageDouble > 50 ? Colors.orange : Colors.red),
                        minHeight: 10,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}