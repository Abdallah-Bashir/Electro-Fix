import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/MyRequestsCard.dart';
import 'package:electro_fix_application/core/widgets/TechnicianRequests.dart';
import 'package:flutter/material.dart';

class MyRequests extends StatefulWidget {
  const MyRequests({super.key, this.userID});
  final String? userID;

  @override
  State<MyRequests> createState() => _MyRequestsState();
}

class _MyRequestsState extends State<MyRequests> {
  late Stream<QuerySnapshot> postRequested;
  late Stream<QuerySnapshot> userRequests;

  @override
  void initState() {
    super.initState();
    postRequested = FirebaseFirestore.instance
        .collection("TechnicianRequests")
        .where("userID", isEqualTo: widget.userID)
        .snapshots();

    userRequests = FirebaseFirestore.instance
        .collection("UserRequests")
        .where("userID", isEqualTo: widget.userID)
        .snapshots();
  }

  void handleRequestCanceled() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text("My Requests" , style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: DefaultTabController(
        length: 2, // Number of tabs
        child: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(
                  text: "My Requests",
                ),
                Tab(text: "Technician Requests"),
              ],
              labelColor: Colors.teal,
              indicatorColor: Colors.teal,
            ),
            Expanded(
              child: TabBarView(
                children: [
                  buildMyRequestsTab(),
                  buildTechnicianRequestsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMyRequestsTab() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(5, 5, 5, 0),
        child: StreamBuilder(
          stream: postRequested,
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
                return MyRequestsCard(
                  queryDocumentSnapshot: snapshot.data!.docs[index],
                  userID: widget.userID,
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget buildTechnicianRequestsTab() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(5, 5, 5, 0),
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
                return TechnicianRequestsCard(
                  requestDoc: snapshot.data!.docs[index],
                  userID: widget.userID,
                  onRequestCanceled: handleRequestCanceled,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
