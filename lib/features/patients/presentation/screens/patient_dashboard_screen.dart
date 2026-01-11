import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../auth/data/services/auth_service.dart';

class PatientDashboardScreen extends StatefulWidget {
  const PatientDashboardScreen({super.key});

  @override
  State<PatientDashboardScreen> createState() => _PatientDashboardScreenState();
}

class _PatientDashboardScreenState extends State<PatientDashboardScreen> {
  // Dados de exemplo para os gráficos
  final List<FlSpot> muscleGainData = [
    const FlSpot(0, 1),
    const FlSpot(1, 1.5),
    const FlSpot(2, 1.4),
    const FlSpot(3, 1.8),
    const FlSpot(4, 2.5),
    const FlSpot(5, 2.8),
    const FlSpot(6, 3.5),
  ];

  final List<FlSpot> fatLossData = [
    const FlSpot(0, 10),
    const FlSpot(1, 9.5),
    const FlSpot(2, 9),
    const FlSpot(3, 8),
    const FlSpot(4, 7.5),
    const FlSpot(5, 7),
    const FlSpot(6, 6.5),
  ];

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu Progresso'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => context.go('/journal-entries'),
            tooltip: 'Ver Registros',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authService.signOut(),
            tooltip: 'Sair',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildProgressCard(
            context: context,
            title: 'Ganho de Massa Muscular',
            value: '${muscleGainData.last.y.toStringAsFixed(1)} kg',
            percentage: '+${((muscleGainData.last.y - muscleGainData.first.y) / muscleGainData.first.y * 100).toStringAsFixed(0)}%',
            icon: Icons.fitness_center,
            color: Colors.green,
            chartData: muscleGainData,
          ),
          const SizedBox(height: 16),
          _buildProgressCard(
            context: context,
            title: 'Perda de Gordura',
            value: '${fatLossData.last.y.toStringAsFixed(1)} kg',
            percentage: '${((fatLossData.last.y - fatLossData.first.y) / fatLossData.first.y * 100).toStringAsFixed(0)}%',
            icon: Icons.trending_down,
            color: Colors.red,
            chartData: fatLossData,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/journal'),
        icon: const Icon(Icons.add),
        label: const Text('Adicionar Registro'),
      ),
    );
  }

  Widget _buildProgressCard({
    required BuildContext context,
    required String title,
    required String value,
    required String percentage,
    required IconData icon,
    required Color color,
    required List<FlSpot> chartData,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 32),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(color: color, fontWeight: FontWeight.bold),
                ),
                Text(
                  percentage,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(color: color),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 120,
              child: _buildLineChart(chartData, color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLineChart(List<FlSpot> spots, Color color) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: color,
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: color.withAlpha(51), // Correção de withOpacity para withAlpha
            ),
          ),
        ],
        minX: 0,
        maxX: spots.length.toDouble() - 1,
        minY: spots.map((e) => e.y).reduce((a, b) => a < b ? a : b) - 1,
        maxY: spots.map((e) => e.y).reduce((a, b) => a > b ? a : b) + 1,
      ),
    );
  }
}
