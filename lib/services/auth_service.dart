import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> signIn(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      return result.user;
    } on FirebaseAuthException catch (e) {
      print("LOGIN ERROR");
      print(e.code);
      print(e.message);
      rethrow;
    }
  }

  Future<User?> register(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      return result.user;
    } on FirebaseAuthException catch (e) {
      print("REGISTER ERROR");
      print(e.code);
      print(e.message);
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }
}