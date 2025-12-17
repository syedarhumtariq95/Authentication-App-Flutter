import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:authentication/src/models/user_model.dart';

class AuthProvider {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<AppUser> signUp({
    required String email,
    required String password,
    required String name,
    required int age,
    required String gender,
  }) async {
    UserCredential userCred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    AppUser user = AppUser(
      uid: userCred.user!.uid,
      email: email,
      name: name,
      age: age,
      gender: gender,
    );

    await _firestore.collection("users").doc(user.uid).set(user.toMap());
    return user;
  }

  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    UserCredential userCred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    DocumentSnapshot doc =
    await _firestore.collection("users").doc(userCred.user!.uid).get();

    return AppUser.fromMap(doc.data() as Map<String, dynamic>);
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
