import 'package:cloud_firestore/cloud_firestore.dart';

class PatientJournalEntry {
  final String? id;
  final String patientId;
  final Timestamp timestamp;
  final double weight;
  final double waist;
  final double hip;
  final String? notes;

  PatientJournalEntry({
    this.id,
    required this.patientId,
    required this.timestamp,
    required this.weight,
    required this.waist,
    required this.hip,
    this.notes,
  });

  factory PatientJournalEntry.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PatientJournalEntry(
      id: doc.id,
      patientId: data['patientId'] as String,
      timestamp: data['timestamp'] as Timestamp,
      weight: (data['weight'] as num).toDouble(),
      waist: (data['waist'] as num).toDouble(),
      hip: (data['hip'] as num).toDouble(),
      notes: data['notes'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'patientId': patientId,
      'timestamp': timestamp,
      'weight': weight,
      'waist': waist,
      'hip': hip,
      'notes': notes,
    };
  }
}
