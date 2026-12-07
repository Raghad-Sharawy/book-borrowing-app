import '../models/user_role.dart';
import '../services/session_service.dart';

class AuthRepository {
  Future<UserRole> login({
    required String phone,
    required String password,
  }) async {
    // Later: replace this with a real API call (POST /login).
    // The backend will return the token and the role.
    await Future.delayed(const Duration(milliseconds: 800));

    // Temporary rule: this number is the owner, any other number is a borrower
    final role = phone == '0900000000' ? UserRole.owner : UserRole.borrower;

    await SessionService.saveToken('fake_token');
    await SessionService.saveRole(role);
    return role;
  }

  Future<UserRole> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    // Later: replace this with a real API call (POST /register)
    await Future.delayed(const Duration(milliseconds: 800));

    await SessionService.saveToken('fake_token');
    await SessionService.saveRole(UserRole.borrower);
    return UserRole.borrower;
  }

  Future<void> logout() async {
    // Later: also call the backend logout endpoint (POST /logout)
    await SessionService.clearSession();
  }
}
