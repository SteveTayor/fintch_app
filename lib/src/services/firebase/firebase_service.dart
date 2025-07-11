import "package:firebase_auth/firebase_auth.dart";

import "../../reuseable/utils/exceptions/trade_lenda_exception.dart";

class FirebaseService {
  // singleton
  FirebaseService._();
  static final instance = FirebaseService._();

  final auth = FirebaseAuth.instance;

  String? get uid => auth.currentUser?.uid;

  Future<String> get token async {
    try {
      var token = await auth.currentUser?.getIdToken();
      if (token == null) throw TradeLendaException("Invalid token");
      return token;
    } catch (e) {
      rethrow;
    }
  }

  Future<UserCredential> signUp({
    required String email,
    required String password,
  }) async {
    try {
      var user = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return user;
    } on FirebaseAuthException catch (e) {
      throw TradeLendaException.fromFirebaseAuth(e);
    }
  }

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    try {
      var user = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return user;
    } on FirebaseAuthException catch (e) {
      throw TradeLendaException.fromFirebaseAuth(e);
    }
  }

  Future<void> updateDisplayName(String name) async {
    try {
      await auth.currentUser!.updateDisplayName(name);
    } on Exception catch (e) {
      throw TradeLendaException(e.toString());
    }
  }

  Future<void> sendforgotPasswordResetEmail({required String email}) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw TradeLendaException.fromFirebaseAuth(e);
    } catch (e) {
      throw TradeLendaException(e.toString());
    }
  }

  Future<void> resetPassword({required String newPassword}) async {
    try {
      await auth.currentUser!.updatePassword(newPassword);
    } on FirebaseAuthException catch (e) {
      throw TradeLendaException.fromFirebaseAuth(e);
    } catch (e) {
      throw TradeLendaException(e.toString());
    }
  }

  Future<void> logout() async {
    try {
      await auth.signOut();
    } catch (e) {
      throw TradeLendaException(e.toString());
    }
  }
}
