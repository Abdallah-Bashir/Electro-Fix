import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';

class CardRequest2 extends StatefulWidget {
  final QueryDocumentSnapshot queryDocumentSnapshot;
  final String? technicianID;

  const CardRequest2({
    super.key,
    required this.queryDocumentSnapshot,
    this.technicianID,
  });

  @override
  State<CardRequest2> createState() => _CardRequest2State();
}

class _CardRequest2State extends State<CardRequest2> {
  String? userID;

  DocumentSnapshot? user;

  bool? isAccepted;

  bool isButtonsClickable = true;

  Future<void> getAllInfo() async {
    userID = widget.queryDocumentSnapshot.get("userID");
    setState(() {});

    user =
        await FirebaseFirestore.instance.collection("Users").doc(userID).get();

    setState(() {});
  }

  Future<void> acceptRequest() async {
    setState(() {
      isButtonsClickable = false;
    });

    await FirebaseFirestore.instance
        .collection("UserRequests")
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
        .collection("UserRequests")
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
                  backgroundImage: user?.get("profilePictureUrl") != null
                      ? NetworkImage(user!.get("profilePictureUrl"))
                      : null,
                  //radius: 25,
                  child: user?.get("profilePictureUrl") == null
                      ? const Icon(Icons.person, size: 70)
                      : null,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user?.get("username") ?? "",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      user?.get("location") ?? "",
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
              "I have request you ",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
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
