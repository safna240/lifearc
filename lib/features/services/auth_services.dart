import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:life_arcs/features/models/user_model.dart';


class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Login with email & password
  Future<UserModel?> login({required String email, required String password}) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      final user = userCredential.user;
      if (user != null) {
        return UserModel.fromFirebaseUser(user);
      }
    } on FirebaseAuthException catch (e) {
      // Forward the error message
      throw Exception(e.message ?? 'Login failed');
    } catch (e) {
      throw Exception(e.toString());
    }

    return null;
  }

  /// Logout user
  Future<void> logout() async {
    await _auth.signOut();
  }

  /// Get current logged-in user
  UserModel? getCurrentUser() {
    final user = _auth.currentUser;
    if (user != null) {
      return UserModel.fromFirebaseUser(user);
    }
    return null;
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    return _auth.currentUser != null;
  }
}



//signup function


class SignupService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> signupUser({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // Create user in Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      User? user = userCredential.user;
      if (user != null) {
        // Save user info in Firestore (without role)
        await _firestore.collection("users").doc(user.uid).set({
          "id": user.uid,
          "name": name,
          "email": email,
          "createdAt": FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      throw Exception("Signup failed: $e");
    }
  }
}


//create function

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String> saveUserData({
    required String fullName,
    required String role,
    String? familyId,
  }) async {
    try {
      String uid = _auth.currentUser!.uid;

      // If familyId is null -> generate new one
      String newFamilyId = familyId ?? _firestore.collection("families").doc().id;

      await _firestore.collection("users").doc(uid).set({
        "id": uid,
        "fullName": fullName,
        "role": role,
        "familyId": newFamilyId,
        "createdAt": FieldValue.serverTimestamp(),
      });

      return newFamilyId;
    } catch (e) {
      throw Exception("Failed to save user data: $e");
    }
  }
}


//join function

class FirebaseServices {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String> saveUserData({
    required String fullName,
    required String role,
    required String familyId,
  }) async {
    try {
      String uid = _auth.currentUser!.uid;

      await _firestore.collection("users").doc(uid).set({
        "id": uid,
        "fullName": fullName,
        "role": role,
        "familyId": familyId,
        "createdAt": FieldValue.serverTimestamp(),
      });

      return familyId;
    } catch (e) {
      throw Exception("Failed to save user data: $e");
    }
  }
}

