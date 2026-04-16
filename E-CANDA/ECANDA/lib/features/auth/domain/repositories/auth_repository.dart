import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<AuthResult> signUp(SignUpParams params);
  Future<AuthResult> signIn(SignInParams params);
  Future<void> signOut();
  Future<UserEntity?> getCurrentUser();
  Future<UserEntity> updateProfile(UpdateProfileParams params);
  Future<void> sendPasswordResetEmail(String email);
  Future<bool> isEmailVerified();
  Future<void> sendPhoneVerificationCode(String phone);
  Future<void> verifyPhoneCode(String phone, String code);
  Stream<UserEntity?> get authStateChanges;
  Future<AuthResult> signInWithGoogle();
  Future<AuthResult> signInWithFacebook();
}