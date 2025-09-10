import 'package:flutter/material.dart';
import 'package:life_arcs/features/services/auth_services.dart';

class CreateFamilyController {
  final FirebaseService _familyService = FirebaseService();

  Future<String> handleCreateFamily({
    required String fullName,
    required String role,
    required BuildContext context,
  }) async {
    if (fullName.isEmpty || role.isEmpty) {
      throw Exception("Please fill all fields");
    }

    // 🚫 Prevent kids from creating family
    if (role.toLowerCase() == "kid" || role.toLowerCase() == "child") {
      throw Exception("Only Parents or Others can create a family");
    }

    return await _familyService.saveUserData(
      fullName: fullName,
      role: role,
      familyId: null, // new family auto-generated
    );
  }
}

//join family



class JoinFamilyController {
  final FirebaseService _familyService = FirebaseService();

  Future<void> handleJoinFamily({
    required String fullName,
    required String familyId,
    required String role,
  }) async {
    if (fullName.isEmpty || familyId.isEmpty || role.isEmpty) {
      throw Exception("Please provide all details");
    }

    // ✅ Only Kid or Other can join
    if (role != "Kid" && role != "Other") {
      throw Exception("Only Kids or Others can join a family");
    }

    await _familyService.saveUserData(
      fullName: fullName,
      role: role,
      familyId: familyId,
    );
  }
}

