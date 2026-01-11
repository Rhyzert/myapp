import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/widgets/auth_wrapper.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/patients/presentation/screens/patient_journal_entries_screen.dart';
import '../../features/patients/presentation/screens/patient_journal_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const AuthWrapper();
        },
        routes: <RouteBase>[
          GoRoute(
            path: 'login',
            builder: (BuildContext context, GoRouterState state) {
              return const LoginScreen();
            },
          ),
          GoRoute(
            path: 'home',
            builder: (BuildContext context, GoRouterState state) {
              return const HomeScreen();
            },
          ),
          GoRoute(
            path: 'journal',
            builder: (BuildContext context, GoRouterState state) {
              return const PatientJournalScreen();
            },
          ),
          GoRoute(
            path: 'journal-entries',
            builder: (BuildContext context, GoRouterState state) {
              return const PatientJournalEntriesScreen();
            },
          ),
        ],
      ),
    ],
  );
}
