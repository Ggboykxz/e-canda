import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../../core/errors/exceptions.dart';
import '../../domain/entities/user_entity.dart';

abstract class AuthDataSource {
  Future<Map<String, dynamic>> signUp(String email, String password, String firstName, String lastName, String? phone, UserRole role);
  Future<Map<String, dynamic>> signIn(String email, String password);
  Future<void> signOut();
  Future<Map<String, dynamic>?> getCurrentUser();
  Future<void> updateProfile(String uid, Map<String, dynamic> data);
  Future<void> sendPasswordResetEmail(String email);
  Future<bool> isEmailVerified();
  Stream<Map<String, dynamic>?> get authStateChanges;
  Future<Map<String, dynamic>> signInWithGoogle();
  Future<Map<String, dynamic>> signInWithFacebook();
}

class AuthDataSourceImpl implements AuthDataSource {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final GoogleSignIn _googleSignIn;

  AuthDataSourceImpl({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
    GoogleSignIn? googleSignIn,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn.standard();

  @override
  Future<Map<String, dynamic>> signUp(String email, String password, String firstName, String lastName, String? phone, UserRole role) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw AuthException(message: 'Erreur lors de la création du compte');
      }

      final uid = credential.user!.uid;
      final userData = {
        'uid': uid,
        'email': email,
        'phone': phone,
        'firstName': firstName,
        'lastName': lastName,
        'role': role.name,
        'isEmailVerified': false,
        'isPhoneVerified': false,
        'isActive': true,
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      };

      await _firestore.collection('users').doc(uid).set(userData);

      if (role == UserRole.vendor || role == UserRole.delivery) {
        await _firestore.collection('users').doc(uid).update({'status': 'pending'});
      }

      return userData;
    } on FirebaseAuthException catch (e) {
      throw AuthException(message: _getAuthErrorMessage(e.code), code: e.code);
    }
  }

  @override
  Future<Map<String, dynamic>> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw AuthException(message: 'Erreur lors de la connexion');
      }

      final uid = credential.user!.uid;
      final doc = await _firestore.collection('users').doc(uid).get();

      if (!doc.exists) {
        throw AuthException(message: 'Utilisateur non trouvé');
      }

      return doc.data()!;
    } on FirebaseAuthException catch (e) {
      throw AuthException(message: _getAuthErrorMessage(e.code), code: e.code);
    }
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
  }

  @override
  Future<Map<String, dynamic>?> getCurrentUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    return doc.data();
  }

  @override
  Future<void> updateProfile(String uid, Map<String, dynamic> data) async {
    await _firestore.collection('users').doc(uid).update({
      ...data,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<bool> isEmailVerified() async {
    return _auth.currentUser?.emailVerified ?? false;
  }

  @override
  Stream<Map<String, dynamic>?> get authStateChanges {
    return _auth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      final doc = await _firestore.collection('users').doc(user.uid).get();
      return doc.data();
    });
  }

  @override
  Future<Map<String, dynamic>> signInWithGoogle() async {
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      throw AuthException(message: 'Connexion Google annulée');
    }

    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await _auth.signInWithCredential(credential);
    final user = userCredential.user!;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    if (!doc.exists) {
      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'email': user.email,
        'firstName': user.displayName?.split(' ').first,
        'lastName': user.displayName?.split(' ').last,
        'photoUrl': user.photoURL,
        'role': UserRole.client.name,
        'isEmailVerified': user.emailVerified,
        'isPhoneVerified': false,
        'isActive': true,
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      });
    }

    final updatedDoc = await _firestore.collection('users').doc(user.uid).get();
    return updatedDoc.data()!;
  }

  @override
  Future<Map<String, dynamic>> signInWithFacebook() async {
    final facebookAuth = FacebookAuthProvider();
    final userCredential = await _auth.signInWithPopup(facebookAuth);
    final user = userCredential.user!;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    if (!doc.exists) {
      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'email': user.email,
        'firstName': user.displayName?.split(' ').first,
        'lastName': user.displayName?.split(' ').last,
        'photoUrl': user.photoURL,
        'role': UserRole.client.name,
        'isEmailVerified': true,
        'isPhoneVerified': false,
        'isActive': true,
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      });
    }

    final updatedDoc = await _firestore.collection('users').doc(user.uid).get();
    return updatedDoc.data()!;
  }

  String _getAuthErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'Aucun utilisateur trouvé avec cet email';
      case 'wrong-password':
        return 'Mot de passe incorrect';
      case 'email-already-in-use':
        return 'Cet email est déjà utilisé';
      case 'invalid-email':
        return 'Email invalide';
      case 'weak-password':
        return 'Le mot de passe est trop faible';
      case 'network-request-failed':
        return 'Erreur de connexion réseau';
      case 'user-disabled':
        return 'Ce compte a été désactivé';
      case 'too-many-requests':
        return 'Trop de tentatives. Veuillez réessayer plus tard';
      default:
        return 'Une erreur est survenue';
    }
  }
}