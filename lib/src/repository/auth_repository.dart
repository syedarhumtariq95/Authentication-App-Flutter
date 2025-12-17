import 'package:authentication/src/models/user_model.dart';
import 'package:authentication/src/services/auth_provider.dart';

class AuthRepository {
  final AuthProvider authProvider;

  AuthRepository({required this.authProvider});

  Future<AppUser> signUp({
    required String email,
    required String password,
    required String name,
    required int age,
    required String gender,
  }) {
    return authProvider.signUp(
      email: email,
      password: password,
      name: name,
      age: age,
      gender: gender,
    );
  }

  Future<AppUser> login({
    required String email,
    required String password,
  }) {
    return authProvider.login(email: email, password: password);
  }

  Future<void> logout() {
    return authProvider.logout();
  }
}
