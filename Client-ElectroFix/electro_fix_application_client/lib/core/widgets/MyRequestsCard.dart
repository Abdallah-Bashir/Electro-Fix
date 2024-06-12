import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';

class MyRequestsCard extends StatefulWidget {
  final QueryDocumentSnapshot queryDocumentSnapshot;
  final String? userID;

  const MyRequestsCard({
    super.key,
    required this.queryDocumentSnapshot,
    this.userID,
  });

  @override
  State<MyRequestsCard> createState() => _MyRequestsCardState();
}

class _MyRequestsCardState extends State<MyRequestsCard> {
  String? postID;
  String? technicianID;

  DocumentSnapshot? post;
  DocumentSnapshot? technician;

  bool? isAccepted;

  bool isButtonsClickable = true;

  Future<void> getAllInfo() async {
    postID = widget.queryDocumentSnapshot.get("postID");
    technicianID = widget.queryDocumentSnapshot.get("technicianID");
    setState(() {});

    technician = await FirebaseFirestore.instance
        .collection("Technicians")
        .doc(technicianID)
        .get();

    post = await FirebaseFirestore.instance
        .collection("UserPosts")
        .doc(postID)
        .get();

    setState(() {});
  }

  Future<void> acceptRequest() async {
    setState(() {
      isButtonsClickable = false; // Disable buttons
    });

    await FirebaseFirestore.instance
        .collection("TechnicianRequests")
        .doc(widget.queryDocumentSnapshot.id)
        .update({"status": "Accepted"});

    isAccepted = true;
    setState(() {});
  }

  Future<void> rejectRequest() async {
    setState(() {
      isButtonsClickable = false;
    });

    await FirebaseFirestore.instance
        .collection("TechnicianRequests")
        .doc(widget.queryDocumentSnapshot.id)
        .update({"status": "Rejected"});

    isAccepted = false;
    setState(() {});
  }

  Color getStatusTextColor() {
    if (widget.queryDocumentSnapshot.get("status") == "Accepted") {
      return Colors.green;
    } else if (widget.queryDocumentSnapshot.get("status") == "Rejected") {
      return Colors.red;
    } else {
      return Colors.orange;
    }
  }

  @override
  void initState() {
    super.initState();
    getAllInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 10, 10, 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.grey[200],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: technician?.get("profilePictureUrl") != null
                      ? NetworkImage(technician!.get("profilePictureUrl"))
                      : null,
                  //radius: 25,
                  child: technician?.get("profilePictureUrl") == null
                      ? const Icon(Icons.person, size: 70)
                      : null,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      technician?.get("username") ?? "",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      technician?.get("location") ?? "",
                      style: TextStyle(fontSize: 15, color: Colors.grey[400]),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 100,
                ),
                Text(
                  widget.queryDocumentSnapshot.get("status"),
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: getStatusTextColor(),
                      fontSize: 15),
                )
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              "I have request on your post ",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            Text(
              post?.get("deviceType") ?? "",
              style: const TextStyle(fontSize: 16),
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
                  buttonText: "Accept",
                  onPressed: isButtonsClickable ? acceptRequest : null,
                  buttonWidth: 100,
                  backgroundColor: Colors.green,
                ),
                const SizedBox(
                  width: 30,
                ),
                AppTextButton(
                  buttonText: "Reject",
                  onPressed: isButtonsClickable ? rejectRequest : null,
                  //buttonHeight: 15,
                  buttonWidth: 100,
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
