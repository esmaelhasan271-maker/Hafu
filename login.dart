import 'package:flutter/material.dart';
import 'chat.dart';
import '../services/invite_service.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController name = TextEditingController();
  TextEditingController code = TextEditingController();
  bool loading = false;

  Future<void> enter() async {
    setState(() => loading = true);

    bool ok = await InviteService.checkInvite(code.text);
    if (!ok) {
      setState(() => loading = false);
      return;
    }

    var user = await AuthService.loginAnonymous(name.text);

    await InviteService.useInvite(code.text);

    setState(() => loading = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(username: name.text, uid: user),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(title: Text("HAFU 💙")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: name, decoration: InputDecoration(labelText: "اسم المستخدم")),
            TextField(controller: code, decoration: InputDecoration(labelText: "كود الدعوة")),
            SizedBox(height: 20),
            loading ? CircularProgressIndicator() :
            ElevatedButton(onPressed: enter, child: Text("دخول")),
          ],
        ),
      ),
    );
  }
}
