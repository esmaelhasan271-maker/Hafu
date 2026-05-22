import 'package:cloud_firestore/cloud_firestore.dart';

class InviteService {
  static Future<bool> checkInvite(String code) async {
    var doc = await FirebaseFirestore.instance.collection("invites").doc(code).get();
    if (!doc.exists) return false;
    if (doc["used"] == true) return false;
    return true;
  }

  static Future<void> useInvite(String code) async {
    await FirebaseFirestore.instance.collection("invites").doc(code).update({
      "used": true
    });
  }
}
