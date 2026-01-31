import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../constants/app_constants.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/voter/presentation/screens/voter_dashboard_screen.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/voting/presentation/screens/voting_screen.dart';
import '../../features/results/presentation/screens/results_screen.dart';
import '../../data/services/auth_service.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authService = ref.watch(authServiceProvider);
  
  return GoRouter(
    initialLocation: AppConstants.loginRoute,
    redirect: (context, state) async {
      final isAuthenticated = await authService.isAuthenticated();
      final isLoginRoute = state.matchedLocation == AppConstants.loginRoute;
      
      if (!isAuthenticated && !isLoginRoute) {
        return AppConstants.loginRoute;
      }
      
      if (isAuthenticated && isLoginRoute) {
        final role = await authService.getUserRole();
        return role == AppConstants.adminRole 
            ? AppConstants.adminDashboardRoute 
            : AppConstants.voterDashboardRoute;
      }
      
      return null;
    },
    routes: [
      GoRoute(
        path: AppConstants.loginRoute,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppConstants.voterDashboardRoute,
        builder: (context, state) => const VoterDashboardScreen(),
      ),
      GoRoute(
        path: AppConstants.adminDashboardRoute,
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(
        path: AppConstants.votingRoute,
        builder: (context, state) => const VotingScreen(),
      ),
      GoRoute(
        path: AppConstants.resultsRoute,
        builder: (context, state) => const ResultsScreen(),
      ),
    ],
  );
});