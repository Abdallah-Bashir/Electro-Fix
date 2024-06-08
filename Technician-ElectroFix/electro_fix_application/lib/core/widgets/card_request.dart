// ignore_for_file: use_build_context_synchronously, avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/core/widgets/save_and_unsave_button.dart';
import 'package:flutter/material.dart';

class CardRequest extends StatefulWidget {
  final QueryDocumentSnapshot requestDoc;
  final String? technicianID;

  const CardRequest({
    super.key,
    required this.requestDoc,
    this.technicianID,
  });

  @override
  State<CardRequest> createState() => _CardRequestState();
}

class _CardRequestState extends State<CardRequest> {
  String? postID;
  String? userID;
  String? username;
  DocumentSnapshot? post;
  DocumentSnapshot? user;
  Future<void> getAllRequests() async {
    if (widget.requestDoc.get("technicianID") == widget.technicianID) {
      postID = widget.requestDoc.get("postID");
      userID = widget.requestDoc.get("userID");
      setState(() {});
    }

    post = await FirebaseFirestore.instance
        .collection("UserPosts")
        .doc(postID)
        .get();

    user =
        await FirebaseFirestore.instance.collection("Users").doc(userID).get();

    username = user!.get("username");

    setState(() {});
  }

  @override
void initState() {
  super.initState();
  if (mounted) {
    getAllRequests();
  }
}
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: ColorManager.mainBlue,
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      username ?? "",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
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
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SaveAndUnsaveButton(
                  name: "Cancel Request",
                  icon: const Icon(Icons.clear),
                  iconColor: Colors.white,
                  onPressed: () {},
                  textColor: Colors.white,
                  backgroundColor: Colors.red,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
