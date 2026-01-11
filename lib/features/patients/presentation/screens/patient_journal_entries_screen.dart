import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../data/services/patient_journal_service.dart';
import '../../domain/entities/patient_journal_entry.dart';

class PatientJournalEntriesScreen extends StatelessWidget {
  const PatientJournalEntriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final journalService = Provider.of<PatientJournalService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Registros'),
      ),
      body: StreamBuilder<List<PatientJournalEntry>>(
        stream: journalService.getJournalEntries(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Nenhum registro encontrado.'));
          }

          final entries = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              final date = entry.timestamp.toDate();
              final formattedDate = DateFormat('dd/MM/yyyy HH:mm').format(date);

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        formattedDate,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const Divider(height: 20, thickness: 1),
                      _buildInfoRow(context, Icons.monitor_weight, 'Peso', '${entry.weight} kg'),
                      _buildInfoRow(context, Icons.straighten, 'Cintura', '${entry.waist} cm'),
                      _buildInfoRow(context, Icons.square_foot, 'Quadril', '${entry.hip} cm'),
                      if (entry.notes != null && entry.notes!.isNotEmpty)
                        _buildInfoRow(context, Icons.note, 'Notas', entry.notes!),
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

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              '$label: ',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
