import 'package:flutter/material.dart';
import '../services/chat_service.dart';

class ChatScreen extends StatefulWidget {
  final String username;
  final String uid;

  ChatScreen({required this.username, required this.uid});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController msg = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HAFU Chat 💙")),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: ChatService.getMessages(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return CircularProgressIndicator();
                var docs = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (_, i) {
                    var d = docs[i];
                    return ListTile(
                      title: Text(d["text"] ?? ""),
                      subtitle: Text(d["sender"] ?? ""),
                    );
                  },
                );
              },
            ),
          ),
          Row(
            children: [
              Expanded(child: TextField(controller: msg)),
              IconButton(
                icon: Icon(Icons.send),
                onPressed: () {
                  ChatService.sendMessage(widget.username, msg.text);
                  msg.clear();
                },
              )
            ],
          )
        ],
      ),
    );
  }
}
