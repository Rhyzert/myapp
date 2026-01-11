import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/patient_journal_entry.dart';

class PatientJournalService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Adiciona um novo registro ao diário do paciente
  Future<void> addJournalEntry(PatientJournalEntry entry) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('Usuário não autenticado.');
    }

    await _firestore
        .collection('patientJournals')
        .doc(user.uid)
        .collection('entries')
        .add(entry.toFirestore());
  }

  // Busca os registros do diário do paciente
  Stream<List<PatientJournalEntry>> getJournalEntries() {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('Usuário não autenticado.');
    }

    return _firestore
        .collection('patientJournals')
        .doc(user.uid)
        .collection('entries')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => PatientJournalEntry.fromFirestore(doc))
            .toList());
  }
}
