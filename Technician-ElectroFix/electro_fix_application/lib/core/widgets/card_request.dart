// ignore_for_file: use_build_context_synchronously, avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/save_and_unsave_button.dart';
import 'package:electro_fix_application/features/chat/chat.dart';
import 'package:flutter/material.dart';

class CardRequest extends StatefulWidget {
  final QueryDocumentSnapshot requestDoc;
  final String? technicianID;
  final VoidCallback onRequestCanceled;

  const CardRequest({
    super.key,
    required this.requestDoc,
    this.technicianID,
    required this.onRequestCanceled,
  });

  @override
  State<CardRequest> createState() => _CardRequestState();
}

class _CardRequestState extends State<CardRequest> {
  String? postID;
  String? userID;
  String? username;
  String profilePictureUrl = "";
  DocumentSnapshot? post;
  DocumentSnapshot? user;

  Future<void> getAllRequests() async {
    postID = widget.requestDoc.get("postID");
    userID = widget.requestDoc.get("userID");
    setState(() {});

    post = await FirebaseFirestore.instance
        .collection("UserPosts")
        .doc(postID)
        .get();

    user =
        await FirebaseFirestore.instance.collection("Users").doc(userID).get();

    username = user!.get("username");
    profilePictureUrl = user!.get("profilePictureUrl");

    setState(() {});
  }

  Future<void> cancelRequest() async {
    await FirebaseFirestore.instance
        .collection("Technicians")
        .doc(widget.technicianID)
        .update({
      "myRequestedPosts": FieldValue.arrayRemove([widget.requestDoc.id])
    });
    await FirebaseFirestore.instance
        .collection("TechnicianRequests")
        .doc(widget.requestDoc.id)
        .delete();

    if (mounted) {
      setState(() {});
    }
    widget.onRequestCanceled();
  }

   Future<void> chatting(BuildContext context) async {
    final chatRoomCollection = FirebaseFirestore.instance.collection("ChatRoom");
    String? chatRoomId;

    // Check if a chat room already exists between the user and technician
    final chatRooms = await chatRoomCollection
        .where('userID', isEqualTo: userID)
        .where('technicianID', isEqualTo: widget.technicianID)
        .get();

    if (chatRooms.docs.isNotEmpty) {
      // Use the existing chat room ID
      chatRoomId = chatRooms.docs.first.id;
    } else {
      // Create a new chat room
      final docRef = await chatRoomCollection.add({
        "createdAt": FieldValue.serverTimestamp(),
        "userID": userID,
        "technicianID": widget.technicianID,
      });
      chatRoomId = docRef.id;
    }

    setState(() {});

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(
          conversationID: chatRoomId!,
          userID: widget.technicianID!,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    getAllRequests();
  }

  @override
  Widget build(BuildContext context) {
    final status = widget.requestDoc.get("status");

    Color statusColor;
    bool isCancelButtonClickable = true;
    bool isChatButtonClickable = false;

    switch (status) {
      case "Accepted":
        statusColor = Colors.green;
        isCancelButtonClickable = false;
        isChatButtonClickable = true;
        break;
      case "Rejected":
        statusColor = Colors.red;
        break;
      case "Waiting":
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.grey;
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey[200],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(profilePictureUrl),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          username ?? "",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(
                          width: 140,
                        ),
                        Text(
                          status,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: statusColor,
                              fontSize: 15),
                        )
                      ],
                    ),
                    Text(
                      post?.get("location") ?? "",
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    ),
                    Text(
                      post?.get("address") ?? "",
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 8),
            Text(
              post?.get("deviceType") ?? "",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              post?.get("description") ?? "",
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppTextButton(
                  buttonText: "Chat",
                  onPressed:
                      isChatButtonClickable ? () => chatting(context) : null,
                  buttonWidth: 100,
                  buttonHeight: 7,
                  verticalPadding: 5,
                  horizontalPadding: 5,
                  backgroundColor:
                      isChatButtonClickable ? Colors.green : Colors.grey,
                ),
                const SizedBox(
                  width: 20,
                ),
                SaveAndUnsaveButton(
                  name: "Cancel Request",
                  icon: const Icon(Icons.clear),
                  iconColor: Colors.white,
                  onPressed: isCancelButtonClickable ? cancelRequest : null,
                  textColor: Colors.white,
                  backgroundColor:
                      isCancelButtonClickable ? Colors.red : Colors.grey,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
