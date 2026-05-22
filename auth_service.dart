import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static Future<String> loginAnonymous(String name) async {
    var user = await FirebaseAuth.instance.signInAnonymously();
    return user.user!.uid;
  }
}
