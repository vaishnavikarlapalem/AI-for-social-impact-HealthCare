class AuthService {
  // Stubbed auth methods — wire to real backend later
  Future<bool> loginWithEmail(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return true;
  }

  Future<bool> sendOtp(String phone) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return true;
  }
}

