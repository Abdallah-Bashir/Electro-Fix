import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/core/widgets/card_request.dart';
import 'package:electro_fix_application/core/widgets/card_request2.dart';
import 'package:flutter/material.dart';

class RequestPage extends StatefulWidget {
  const RequestPage({super.key, this.technicianID});
  final String? technicianID;

  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  late Stream<QuerySnapshot> myRequests;
  late Stream<QuerySnapshot> userRequests;

  @override
  void initState() {
    super.initState();
    myRequests = FirebaseFirestore.instance
        .collection("TechnicianRequests")
        .where("technicianID", isEqualTo: widget.technicianID)
        .snapshots();

    userRequests = FirebaseFirestore.instance
        .collection("UserRequests")
        .where("technicianID", isEqualTo: widget.technicianID)
        .snapshots();
  }

  void handleRequestCanceled() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Requests",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(
                  text: "My Requests",
                ),
                Tab(text: "User Requests"),
              ],
              labelColor: ColorManager.mainBlue,
              indicatorColor: ColorManager.mainBlue,
            ),
            Expanded(
              child: TabBarView(
                children: [
                  buildMyRequests(),
                  buildUserRequests(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMyRequests() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: StreamBuilder<QuerySnapshot>(
          stream: myRequests,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text("No requests found."));
            }

            return ListView.builder(
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, index) {
                return CardRequest(
                  technicianID: widget.technicianID,
                  requestDoc: snapshot.data!.docs[index],
                  onRequestCanceled: handleRequestCanceled,
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget buildUserRequests() {
    return SafeArea(
        child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: StreamBuilder(
          stream: userRequests,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text("No requests found."));
            }

            return ListView.builder(
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, index) {
                return CardRequest2(
                  technicianID: widget.technicianID,
                  queryDocumentSnapshot: snapshot.data!.docs[index],
                );
              },
            );
          }),
    ));
  }
}
