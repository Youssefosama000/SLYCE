import 'api_client.dart';

class AuthService {
  AuthService._();
  static final AuthService instance = AuthService._();

  final _client = ApiClient.instance;

  Future<Map<String, dynamic>> signIn({
    required String email,
    required String password,
  }) =>
      _client.post('/auth/login', body: {
        'email': email,
        'password': password,
      });

  Future<Map<String, dynamic>> signUp({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) =>
      _client.post('/auth/register', body: {
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'password': password,
      });

  Future<void> signOut() => _client.post('/auth/logout', body: {});

  Future<Map<String, dynamic>> getProfile() => _client.get('/auth/me');
}
