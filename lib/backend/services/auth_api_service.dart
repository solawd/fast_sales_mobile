import '../models/auth.dart';
import 'api_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthApiService extends ApiService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<AuthResponse> login(String username, String password) async {
    final response = await post(
      '/api/auth/login',
      body: AuthRequest(username: username, password: password).toJson(),
    );
    final authResponse = AuthResponse.fromJson(response);
    await _storage.write(key: 'jwt_token', value: authResponse.token);
    return authResponse;
  }
}
