class AppConstants {
  static const String appName = 'Blockchain Voting';
  static const String baseUrl = 'http://localhost:8000/api';
  
  // Routes
  static const String loginRoute = '/login';
  static const String voterDashboardRoute = '/voter';
  static const String adminDashboardRoute = '/admin';
  static const String votingRoute = '/voting';
  static const String resultsRoute = '/results';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userRoleKey = 'user_role';
  static const String userIdKey = 'user_id';
  
  // User Roles
  static const String adminRole = 'admin';
  static const String voterRole = 'voter';
}