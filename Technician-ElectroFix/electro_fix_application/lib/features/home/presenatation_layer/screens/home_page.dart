import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/core/widgets/card_post.dart';
import 'package:electro_fix_application/features/chat/chats.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.technicianID});
  final String? technicianID;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController searchController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  String username = "";
  String? userID;

  Future<void> getUserName() async {
    final techDoc = await FirebaseFirestore.instance
        .collection("Technicians")
        .doc(widget.technicianID)
        .get();
    username = techDoc.get("username");
    setState(() {});
  }

  Stream<QuerySnapshot> userPosts =
      FirebaseFirestore.instance.collection("UserPosts").snapshots();

  @override
  void initState() {
    super.initState();
    getUserName();
  }

  void handleRequestCanceled() {
    setState(() {
      // Re-fetch or rebuild the widget tree to reflect the changes
    });
  }

  Future<void> addSearchedPosts(String search) async {
    if (search.isEmpty) {
      setState(() {
        userPosts =
            FirebaseFirestore.instance.collection("UserPosts").snapshots();
      });
    } else {
      Stream<QuerySnapshot> searchedUserPosts = FirebaseFirestore.instance
          .collection("UserPosts")
          .where("deviceType", isEqualTo: search)
          .snapshots();
      setState(() {
        userPosts = searchedUserPosts;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                        color: ColorManager.mainBlue,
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
                          builder: (context) => TechnicianChatRoomsPage(
                              technicianID: widget.technicianID!),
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
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 10,
              ),
              Form(
                key: formkey,
                child: AppTextFormField(
                  controller: searchController,
                  hintText: "Search by Device Type",
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    size: 25,
                  ),
                  onChanged: (search) {
                    addSearchedPosts(search);
                  },
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Expanded(
                child: StreamBuilder(
                  stream: userPosts,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}"));
                    }
                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return const Center(child: Text("No posts found."));
                    }
                    return ListView.builder(
                      itemCount: snapshot.data!.docs.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            CardPost(
                              post: snapshot.data!.docs[index],
                              technicianID: widget.technicianID,
                              onRequestCanceled: handleRequestCanceled,
                            ),
                            Divider(
                              color: Colors.grey[400],
                            )
                          ],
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
    );
  }
}
