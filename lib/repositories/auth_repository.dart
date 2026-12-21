
import '../models/user_role.dart';
import '../services/session_service.dart';

/// Temporary offline authentication used while the Laravel API is being built.
/// Replace the mock responses here with API calls when the backend is ready.
class AuthRepository {
  static const String _demoToken = 'offline_demo_token';
  static const String _demoOwnerPhone = '0900000000';

  Future<UserRole> login({
    required String phone,
    required String password,
  }) async {
    // Simulate network latency so the loading state can be tested.
    await Future.delayed(const Duration(milliseconds: 500));

    final normalizedPhone = phone.trim();
    if (normalizedPhone.isEmpty || password.isEmpty) {
      throw ArgumentError('Phone number and password are required.');
    }

    // MOCK ONLY: the backend will validate credentials and return the real role.
    // Until then, the reserved demo number opens the owner area; other valid
    // numbers open the borrower area. This is not real or secure authentication.
    final role = normalizedPhone == _demoOwnerPhone
        ? UserRole.owner
        : UserRole.borrower;

    await SessionService.saveSession(token: _demoToken, role: role);
    return role;
  }

  Future<UserRole> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    if (name.trim().isEmpty || phone.trim().isEmpty || password.isEmpty) {
      throw ArgumentError('Name, phone number and password are required.');
    }

    // MOCK ONLY: real account creation and duplicate-phone checks belong to API.
    await SessionService.saveSession(
      token: _demoToken,
      role: UserRole.borrower,
    );
    return UserRole.borrower;
  }

  Future<void> logout() async {
    // The real API logout endpoint will be called once the backend is ready.
    await SessionService.clearSession();
  }
}

