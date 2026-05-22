import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  static Stream getMessages() {
    return FirebaseFirestore.instance.collection("messages").orderBy("time").snapshots();
  }

  static Future<void> sendMessage(String sender, String text) async {
    await FirebaseFirestore.instance.collection("messages").add({
      "sender": sender,
      "text": text,
      "time": FieldValue.serverTimestamp(),
    });
  }
}
