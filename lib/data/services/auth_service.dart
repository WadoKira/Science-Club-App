import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dio/dio.dart';
import '../models/user.dart';
import '../../core/constants/app_constants.dart';

final authServiceProvider = Provider<AuthService>((ref) => AuthService());

class AuthService {
  final _storage = const FlutterSecureStorage();
  final _dio = Dio(BaseOptions(baseUrl: AppConstants.baseUrl));
  
  Future<bool> login(String email, String password, String role) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
        'role': role,
      });
      
      if (response.statusCode == 200) {
        final data = response.data;
        await _storage.write(key: AppConstants.tokenKey, value: data['token']);
        await _storage.write(key: AppConstants.userRoleKey, value: role);
        await _storage.write(key: AppConstants.userIdKey, value: data['user']['id']);
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
  
  Future<bool> isAuthenticated() async {
    final token = await _storage.read(key: AppConstants.tokenKey);
    return token != null;
  }
  
  Future<String?> getUserRole() async {
    return await _storage.read(key: AppConstants.userRoleKey);
  }
  
  Future<String?> getUserId() async {
    return await _storage.read(key: AppConstants.userIdKey);
  }
  
  Future<String?> getToken() async {
    return await _storage.read(key: AppConstants.tokenKey);
  }
  
  Future<void> logout() async {
    await _storage.deleteAll();
  }
}