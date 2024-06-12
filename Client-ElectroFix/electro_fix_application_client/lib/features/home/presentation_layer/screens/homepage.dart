import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/post_button.dart';
import 'package:electro_fix_application/core/widgets/card_tech.dart';
import 'package:electro_fix_application/features/chat/UserChatRoomsPage.dart';
import 'package:flutter/material.dart';
import '../../../../core/widgets/app_text_form_field.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.userID});

  final String? userID;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final searchController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  Stream<QuerySnapshot> technicians =
      FirebaseFirestore.instance.collection("Technicians").snapshots();

  String username = "";

  Future<void> getUserName() async {
    final userDoc = await FirebaseFirestore.instance
        .collection("Users")
        .doc(widget.userID)
        .get();
    username = userDoc.get("username");
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getUserName();
  }

  Future<void> addSearchedTechnicians(String search) async {
    if (search.isEmpty) {
      setState(() {
        technicians =
            FirebaseFirestore.instance.collection("Technicians").snapshots();
      });
    } else {
      Stream<QuerySnapshot> searchedTechnicians = FirebaseFirestore.instance
          .collection("Technicians")
          .where("specialization", isEqualTo: search)
          .snapshots();
      setState(() {
        technicians = searchedTechnicians;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const SizedBox(
                        width: 10,
                      ),
                      Image.asset("assets/images/8.png"),
                      const SizedBox(
                        width: 5,
                      ),
                      const Text(
                        "Electro Fix",
                        style: TextStyle(
                            color: Colors.teal,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            letterSpacing: 5),
                      ),
                      const SizedBox(
                        width: 135,
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  UserChatRoomsPage(userID: widget.userID!),
                            ),
                          );
                        },
                        icon: const Icon(Icons.chat_outlined),
                        tooltip: "Chat",
                      ),
                      /*IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.notifications_none_rounded),
                        tooltip: "Notification",
                      )*/
                    ],
                  ),
                  const Text(
                    "   Good Morning!",
                    style: TextStyle(fontSize: 15),
                  ),
                  Text(
                    "   $username",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Form(
                    key: formkey,
                    child: AppTextFormField(
                      controller: searchController,
                      hintText: "Search by specialization",
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        size: 25,
                      ),
                      onChanged: (search) {
                        addSearchedTechnicians(search);
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  Expanded(
                    child: StreamBuilder(
                      stream: technicians,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }
                        if (snapshot.hasError) {
                          return Center(
                              child: Text("Error: ${snapshot.error}"));
                        }
                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return const Center(
                              child: Text("No technicians found."));
                        }
                        return ListView.builder(
                          itemCount: snapshot.data!.docs.length,
                          itemBuilder: (context, index) {
                            return TechnicianCard(
                              technician: snapshot.data!.docs[index],
                              userID: widget.userID,
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 310,
            top: 735,
            child: PostButton(
              userID: widget.userID,
            ),
          )
        ],
      ),
    );
  }
}
