import 'package:electro_fix_application/features/chat/chat.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TechnicianChatRoomsPage extends StatelessWidget {
  final String technicianID;

  const TechnicianChatRoomsPage({Key? key, required this.technicianID})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Chat Rooms",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
        surfaceTintColor: Colors.grey[300],
        backgroundColor: Colors.grey[300],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('ChatRoom')
            .where('technicianID', isEqualTo: technicianID)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          var chatRooms = snapshot.data!.docs;

          if (chatRooms.isEmpty) {
            return const Center(child: Text("No chat rooms found."));
          }

          return Padding(
            padding: const EdgeInsets.all(15.0),
            child: ListView.builder(
              itemCount: chatRooms.length,
              itemBuilder: (context, index) {
                var chatRoom = chatRooms[index];
                var userID = chatRoom['userID'];
                var chatRoomId = chatRoom.id;
            
                return FutureBuilder<DocumentSnapshot>(
                  future: FirebaseFirestore.instance
                      .collection('Users')
                      .doc(userID)
                      .get(),
                  builder: (context, userSnapshot) {
                    if (!userSnapshot.hasData) {
                      return const ListTile(
                        title: Text("Loading user info..."),
                      );
                    }
            
                    var userData = userSnapshot.data!;
                    var username = userData['username'];
                    var profilePictureUrl = userData['profilePictureUrl'];
            
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(profilePictureUrl),
                      ),
                      title: Text(username , style:const TextStyle(fontWeight: FontWeight.bold),),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatScreen(
                              conversationID: chatRoomId,
                              userID: technicianID,
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
