// ignore_for_file: use_build_context_synchronously, avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/core/widgets/save_and_unsave_button.dart';
import 'package:flutter/material.dart';

class CardSaved extends StatefulWidget {
  final String postID;
  final String? technicianID;

  const CardSaved({
    super.key,
    required this.postID,
    this.technicianID,
  });

  @override
  State<CardSaved> createState() => _CardSavedState();
}

class _CardSavedState extends State<CardSaved> {
  DocumentSnapshot? savedPost;
  String usernameOfCustomer = "";

  @override
  void initState() {
    super.initState();
    getAllSavedPosts();
  }

  Future<void> getAllSavedPosts() async {
    savedPost = await FirebaseFirestore.instance
        .collection("UserPosts")
        .doc(widget.postID)
        .get();

    if (savedPost != null) {
      await getUserName(savedPost!);
      if (mounted) setState(() {});
    }
  }

  Future<void> getUserName(DocumentSnapshot post) async {
    String userID = post.get("userID") ?? "";
    if (userID.isNotEmpty) {
      DocumentSnapshot documentSnapshot2 = await FirebaseFirestore.instance
          .collection("Users")
          .doc(userID)
          .get();

      usernameOfCustomer = documentSnapshot2.get("username") ?? "";
    }
    if (mounted) setState(() {});
  }

  Future<void> unSave() async {}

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
                      usernameOfCustomer,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      savedPost?.get("location") ?? "",
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    ),
                    Text(
                      savedPost?.get("address") ?? "",
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 8),
            Text(
              savedPost?.get("deviceType") ?? "",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              savedPost?.get("description") ?? "",
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SaveAndUnsaveButton(
                  name: "Unsave",
                  onPressed: unSave,
                  icon: const Icon(
                    Icons.bookmark_remove_rounded,
                    size: 20,
                  ),
                  iconColor: Colors.white,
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
