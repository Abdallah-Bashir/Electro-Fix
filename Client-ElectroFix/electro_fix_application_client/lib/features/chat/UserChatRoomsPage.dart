import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/features/chat/ChatScreen.dart';
import 'package:flutter/material.dart';

class UserChatRoomsPage extends StatelessWidget {
  final String userID;

  const UserChatRoomsPage({Key? key, required this.userID}) : super(key: key);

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
            .where('userID', isEqualTo: userID)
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
                var technicianID = chatRoom['technicianID'];
                var chatRoomId = chatRoom.id;
            
                return FutureBuilder<DocumentSnapshot>(
                  future: FirebaseFirestore.instance
                      .collection('Technicians')
                      .doc(technicianID)
                      .get(),
                  builder: (context, techSnapshot) {
                    if (!techSnapshot.hasData) {
                      return const ListTile(
                        title: Text("Loading technician info..."),
                      );
                    }
            
                    var techData = techSnapshot.data!;
                    var username = techData['username'];
                    var profilePictureUrl = techData['profilePictureUrl'];
            
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(profilePictureUrl),
                      ),
                      title: Text(username , style: const TextStyle(fontWeight: FontWeight.bold),),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ChatScreen(
                              conversationID: chatRoomId,
                              userID: userID,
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
