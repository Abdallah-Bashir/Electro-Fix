// ignore_for_file: use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/core/widgets/request_button.dart';
import 'package:electro_fix_application/core/widgets/save_and_unsave_button.dart';
import 'package:flutter/material.dart';

class CardPost extends StatefulWidget {
  final QueryDocumentSnapshot post;
  final String? technicianID;

  const CardPost({
    super.key,
    required this.post,
    this.technicianID,
  });

  @override
  State<CardPost> createState() => _CardPostState();
}

class _CardPostState extends State<CardPost> {
  String userName = "";

  Future<void> getUserName() async {
    String userID = widget.post.get("userID");
    DocumentSnapshot userDoc =
        await FirebaseFirestore.instance.collection("Users").doc(userID).get();
    if (userDoc.exists) {
      userName = userDoc.get("username");
      setState(() {});
    }
  }

  Future<void> savePost() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("TechnicianSaved")
        .where("postID", isEqualTo: widget.post.id)
        .where("technicianID", isEqualTo: widget.technicianID)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("This Post is saved already"),
        ),
      );
      return;
    }

    await FirebaseFirestore.instance.collection("TechnicianSaved").add({
      "technicianID": widget.technicianID,
      "postID": widget.post.id,
    });

    await FirebaseFirestore.instance
        .collection("Technicians")
        .doc(widget.technicianID)
        .update({
      "mySavedPosts": FieldValue.arrayUnion([widget.post.id])
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Post saved successfully"),
      ),
    );
  }

 Future<void> requestPost() async {
  // Check if a request already exists
  QuerySnapshot querySnapshot = await FirebaseFirestore.instance
      .collection("TechnicianRequests")
      .where("postID", isEqualTo: widget.post.id)
      .where("technicianID", isEqualTo: widget.technicianID)
      .get();

  if (querySnapshot.docs.isNotEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Request already exists for this post."),
      ),
    );
    return;
  }

  // If no request exists, create a new one
  DocumentReference documentReference =
      await FirebaseFirestore.instance.collection("TechnicianRequests").add({
    "technicianID": widget.technicianID,
    "postID": widget.post.id,
    "userID": widget.post.get("userID"),
    "status": "pending"
  });

  await FirebaseFirestore.instance
      .collection("Technicians")
      .doc(widget.technicianID)
      .update({
    "myRequestPosts": FieldValue.arrayUnion([documentReference.id])
  });

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Request sent successfully"),
    ),
  );
}

  @override
  void initState() {
    super.initState();
    getUserName();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
                      userName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      widget.post.get("location"),
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    ),
                    Text(
                      widget.post.get("address"),
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.post.get("deviceType"),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              widget.post.get("description"),
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                RequestButton(
                  name: "Request",
                  onPressed: requestPost,
                ),
                const SizedBox(
                  width: 30,
                ),
                SaveAndUnsaveButton(
                  name: "Save",
                  onPressed: savePost,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
