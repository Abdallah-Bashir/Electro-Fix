import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/delete_button.dart';
import 'package:flutter/material.dart';

class CardPost extends StatefulWidget {
  final String userName;
  final String profilePictureUrl;

  final QueryDocumentSnapshot userPost;

  const CardPost({
    super.key,
    required this.userName,
    required this.userPost,
    required this.profilePictureUrl,
  });

  @override
  State<CardPost> createState() => _CardPostState();
}

class _CardPostState extends State<CardPost> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 5),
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
                  radius: 25,
                  backgroundImage: NetworkImage(widget.profilePictureUrl),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.userName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      widget.userPost.get("location"),
                      style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey[400]),
                    ),
                    Text(
                      widget.userPost.get("address"),
                      style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey[400]),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(height: 8),
            Text(
              widget.userPost.get("deviceType"),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              widget.userPost.get("description"),
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const SizedBox(
                  width: 220,
                ),
                DeleteButton(
                  onPressed: () {},
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
