// ignore_for_file: use_build_context_synchronously, avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:electro_fix_application/core/widgets/save_and_unsave_button.dart';
import 'package:electro_fix_application/features/chat/ChatScreen.dart';
import 'package:flutter/material.dart';

class TechnicianRequestsCard extends StatefulWidget {
  final QueryDocumentSnapshot requestDoc;
  final String? userID;
  final VoidCallback onRequestCanceled;

  const TechnicianRequestsCard({
    super.key,
    required this.requestDoc,
    this.userID,
    required this.onRequestCanceled,
  });

  @override
  State<TechnicianRequestsCard> createState() => _TechnicianRequestsCardState();
}

class _TechnicianRequestsCardState extends State<TechnicianRequestsCard> {
  String? technicianID;

  DocumentSnapshot? technician;

  Future<void> getAllInfo() async {
    try {
      technicianID = widget.requestDoc.get("technicianID");
      if (technicianID != null) {
        technician = await FirebaseFirestore.instance
            .collection("Technicians")
            .doc(technicianID)
            .get();
        setState(() {});
      }
    } catch (e) {
      print("Error fetching technician info: $e");
    }
  }

  Future<void> cancelRequest() async {
    await FirebaseFirestore.instance
        .collection("Users")
        .doc(widget.userID)
        .update({
      "myRequests": FieldValue.arrayRemove([widget.requestDoc.id])
    });
    await FirebaseFirestore.instance
        .collection("UserRequests")
        .doc(widget.requestDoc.id)
        .delete();

    if (mounted) {
      setState(() {});
    }
    widget.onRequestCanceled();
  }

Future<void> chatting(BuildContext context) async {
    final chatRoomCollection = FirebaseFirestore.instance.collection("ChatRoom");

    try {
      // Check if a chat room already exists
      final existingChatRoom = await chatRoomCollection
          .where("userID", isEqualTo: widget.userID)
          .where("technicianID", isEqualTo: technicianID)
          .limit(1)
          .get();

      String chatRoomId;

      if (existingChatRoom.docs.isNotEmpty) {
        chatRoomId = existingChatRoom.docs.first.id;
      } else {
        final docRef = await chatRoomCollection.add({
          "createdAt": FieldValue.serverTimestamp(),
          "userID": widget.userID,
          "technicianID": technicianID,
        });
        chatRoomId = docRef.id;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ChatScreen(
            conversationID: chatRoomId,
            userID: widget.userID!,
          ),
        ),
      );
    } catch (e) {
      print("Error starting chat: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    if (mounted) {
      getAllInfo();
    }
  }

  @override
  Widget build(BuildContext context) {
    Color statusColor = Colors.grey;
    bool isAccepted = false;

    if (technician != null) {
      String status = widget.requestDoc.get("status");
      switch (status) {
        case "Waiting":
          statusColor = Colors.orange;
          break;
        case "Accepted":
          statusColor = Colors.green;
          isAccepted = true;
          break;
        case "Rejected":
          statusColor = Colors.red;
          break;
        default:
          statusColor = Colors.grey;
      }
    }
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey[200],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: technician == null
            ? const CircularProgressIndicator()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(
                          technician?.get("profilePictureUrl") ?? '',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                technician!.get("username") ?? "",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(
                                width: 120,
                              ),
                              Text(
                                widget.requestDoc.get("status"),
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: statusColor,
                                    fontSize: 15),
                              )
                            ],
                          ),
                          Text(
                            technician?.get("location") ?? "",
                            style: TextStyle(
                                fontSize: 15, color: Colors.grey[500]),
                          ),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    technician?.get("specialization") ?? "",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    technician?.get("bio") ?? "",
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppTextButton(
                        buttonText: "Chat",
                        onPressed: isAccepted ? () => chatting(context) : null,
                        buttonWidth: 100,
                        buttonHeight: 7,
                        verticalPadding: 5,
                        horizontalPadding: 5,
                        backgroundColor:
                            isAccepted ? Colors.green : Colors.grey,
                      ),
                      const SizedBox(width: 20),
                      SaveAndUnsaveButton(
                        name: "Cancel Request",
                        icon: const Icon(Icons.clear),
                        iconColor: Colors.white,
                        textColor: Colors.white,
                        onPressed: isAccepted ? null : cancelRequest,
                        backgroundColor: isAccepted ? Colors.grey : Colors.red[800],
                      )
                    ],
                  )
                ],
              ),
      ),
    );
  }
}
