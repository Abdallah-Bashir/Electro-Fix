import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';

import 'package:flutter/material.dart';

class TechnicianCard extends StatefulWidget {
  const TechnicianCard({super.key, required this.technician, this.userID});

  final DocumentSnapshot technician;
  final String? userID;

  @override
  State<TechnicianCard> createState() => _TechnicianCardState();
}

class _TechnicianCardState extends State<TechnicianCard> {
  Future<void> requestTechnician() async {
    DocumentReference documentReference =
        await FirebaseFirestore.instance.collection("UserRequests").add({
      "status": "Waiting",
      "userID": widget.userID,
      "technicianID": widget.technician.id
    });

    await FirebaseFirestore.instance
        .collection("Users")
        .doc(widget.userID)
        .update({
      "myRequests": FieldValue.arrayUnion([documentReference.id])
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage:
                      NetworkImage(widget.technician.get("profilePictureUrl")),
                ),
                const SizedBox(
                  width: 8,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.technician.get("username"),
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      widget.technician.get("location") +
                          " , " +
                          widget.technician.get("specialization"),
                      style: TextStyle(fontSize: 15, color: Colors.grey[500]),
                    )
                  ],
                )
              ],
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              widget.technician.get("bio"),
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AppTextButton(
                  buttonText: "Request",
                  onPressed: requestTechnician,
                  buttonWidth: 100,
                  buttonHeight: 40,
                  verticalPadding: 5,
                  backgroundColor: Colors.teal,
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
