import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class SignUp {
  final AuthRepository repository;

  SignUp(this.repository);

  Future<AuthResult> call(SignUpParams params) async {
    return await repository.signUp(params);
  }
}

class SignIn {
  final AuthRepository repository;

  SignIn(this.repository);

  Future<AuthResult> call(SignInParams params) async {
    return await repository.signIn(params);
  }
}

class SignOut {
  final AuthRepository repository;

  SignOut(this.repository);

  Future<void> call() async {
    await repository.signOut();
  }
}

class GetCurrentUser {
  final AuthRepository repository;

  GetCurrentUser(this.repository);

  Future<UserEntity?> call() async {
    return await repository.getCurrentUser();
  }
}

class UpdateProfile {
  final AuthRepository repository;

  UpdateProfile(this.repository);

  Future<UserEntity> call(UpdateProfileParams params) async {
    return await repository.updateProfile(params);
  }
}

class SendPasswordResetEmail {
  final AuthRepository repository;

  SendPasswordResetEmail(this.repository);

  Future<void> call(String email) async {
    await repository.sendPasswordResetEmail(email);
  }
}

class IsEmailVerified {
  final AuthRepository repository;

  IsEmailVerified(this.repository);

  Future<bool> call() async {
    return await repository.isEmailVerified();
  }
}

class SignInWithGoogle {
  final AuthRepository repository;

  SignInWithGoogle(this.repository);

  Future<AuthResult> call() async {
    return await repository.signInWithGoogle();
  }
}

class SignInWithFacebook {
  final AuthRepository repository;

  SignInWithFacebook(this.repository);

  Future<AuthResult> call() async {
    return await repository.signInWithFacebook();
  }
}