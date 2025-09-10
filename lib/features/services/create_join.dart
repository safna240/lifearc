import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String _generateFamilyId() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    return List.generate(8, (_) => chars[rand.nextInt(chars.length)]).join();
  }

  Future<String> saveUserData({
    String? familyName,
    String? familyId,
    String? role, required String fullName,
  }) async {
    try {
      String roleLevel;
      if (role == "Father" || role == "Mother" || role == "Other") {
        roleLevel = "admin";

        // Generate Family ID if not provided
        familyId ??= _generateFamilyId();

        // Ensure no other admin exists for this Family ID
        final existingAdmin = await _firestore
            .collection('users')
            .where('familyId', isEqualTo: familyId)
            .where('roleLevel', isEqualTo: 'admin')
            .get();

        if (existingAdmin.docs.isNotEmpty) {
          throw Exception("An admin already exists for this Family ID.");
        }
      } else {
        roleLevel = "child";

        // Validate Family ID for child
        if (familyId == null || familyId.isEmpty) {
          throw Exception("Family ID is required for children.");
        }

        final familyExists = await _firestore
            .collection('users')
            .where('familyId', isEqualTo: familyId)
            .get();

        if (familyExists.docs.isEmpty) {
          throw Exception("Invalid Family ID.");
        }
      }

      // await _firestore.collection('users').add({
      //   'fullName': fullName,
      //   'familyId': familyId,
      //   'role': role,
      //   'roleLevel': roleLevel,
      //   'createdAt': FieldValue.serverTimestamp(),
      // });
//return familID
      return familyId; 
    } catch (e) {
      throw Exception("Failed to save user data: $e");
    }
  }
}
