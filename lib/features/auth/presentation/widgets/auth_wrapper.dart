import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../data/services/auth_service.dart';
import '../screens/login_screen.dart';
import '../../../patients/presentation/screens/patient_dashboard_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context, listen: false);

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasData) {
          // Por enquanto, todos os usuários são redirecionados para o painel do paciente.
          return const PatientDashboardScreen(); 
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}
