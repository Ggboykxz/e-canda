import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource dataSource;

  AuthRepositoryImpl({required this.dataSource});

  UserEntity _mapToEntity(Map<String, dynamic> data) {
    return UserEntity(
      id: data['uid'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'],
      firstName: data['firstName'] ?? '',
      lastName: data['lastName'] ?? '',
      photoUrl: data['photoUrl'],
      role: UserRole.values.firstWhere(
        (r) => r.name == data['role'],
        orElse: () => UserRole.client,
      ),
      isEmailVerified: data['isEmailVerified'] ?? false,
      isPhoneVerified: data['isPhoneVerified'] ?? false,
      isActive: data['isActive'] ?? true,
      createdAt: data['createdAt'] != null
          ? DateTime.parse(data['createdAt'])
          : DateTime.now(),
      updatedAt: data['updatedAt'] != null
          ? DateTime.parse(data['updatedAt'])
          : null,
    );
  }

  @override
  Future<AuthResult> signUp(SignUpParams params) async {
    final data = await dataSource.signUp(
      params.email,
      params.password,
      params.firstName,
      params.lastName,
      params.phone,
      params.role,
    );
    return AuthResult(user: _mapToEntity(data));
  }

  @override
  Future<AuthResult> signIn(SignInParams params) async {
    final data = await dataSource.signIn(params.email, params.password);
    return AuthResult(user: _mapToEntity(data));
  }

  @override
  Future<void> signOut() async {
    await dataSource.signOut();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final data = await dataSource.getCurrentUser();
    if (data == null) return null;
    return _mapToEntity(data);
  }

  @override
  Future<UserEntity> updateProfile(UpdateProfileParams params) async {
    final currentUser = await dataSource.getCurrentUser();
    if (currentUser == null) {
      throw Exception('Utilisateur non connecté');
    }

    final updateData = <String, dynamic>{};
    if (params.firstName != null) updateData['firstName'] = params.firstName;
    if (params.lastName != null) updateData['lastName'] = params.lastName;
    if (params.phone != null) updateData['phone'] = params.phone;
    if (params.photoUrl != null) updateData['photoUrl'] = params.photoUrl;

    await dataSource.updateProfile(currentUser['uid'], updateData);

    final updatedDoc = await dataSource.getCurrentUser();
    return _mapToEntity(updatedDoc!);
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await dataSource.sendPasswordResetEmail(email);
  }

  @override
  Future<bool> isEmailVerified() async {
    return await dataSource.isEmailVerified();
  }

  @override
  Future<void> sendPhoneVerificationCode(String phone) async {
    // Implement with Firebase Phone Auth
  }

  @override
  Future<void> verifyPhoneCode(String phone, String code) async {
    // Implement with Firebase Phone Auth
  }

  @override
  Stream<UserEntity?> get authStateChanges {
    return dataSource.authStateChanges?.map((data) {
      if (data == null) return null;
      return _mapToEntity(data);
    });
  }

  @override
  Future<AuthResult> signInWithGoogle() async {
    final data = await dataSource.signInWithGoogle();
    return AuthResult(user: _mapToEntity(data));
  }

  @override
  Future<AuthResult> signInWithFacebook() async {
    final data = await dataSource.signInWithFacebook();
    return AuthResult(user: _mapToEntity(data));
  }
}