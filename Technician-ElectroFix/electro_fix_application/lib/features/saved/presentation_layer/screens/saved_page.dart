import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/Card_test.dart';
import 'package:electro_fix_application/core/widgets/card_saved.dart';
import 'package:flutter/material.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({
    super.key,
    this.technicianID,
  });
  final String? technicianID;

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  //late Stream<DocumentSnapshot> technicianSaved;
  //List<dynamic> savedPosts = [];

  @override
  void initState() {
    super.initState();
    /*technicianSaved = FirebaseFirestore.instance
        .collection("Technicians")
        .doc(widget.technicianID)
        .snapshots();*/
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: ListView(
              children: [
                CardTest(
                  username: "Ammar",
                  location: "maadi",
                  address: "maadi",
                  deviceType: "Washing Machines",
                  description: "my washing machine has a strange sound and doesn't work",
                )
              ],
            )),
      ),
    );
  }
}
