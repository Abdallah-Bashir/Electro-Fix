import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/card_post.dart';
import 'package:flutter/material.dart';

class MyPosts extends StatefulWidget {
  const MyPosts({super.key, this.userID});

  final String? userID;

  @override
  State<MyPosts> createState() => _MyPostsState();
}

class _MyPostsState extends State<MyPosts> {
  List<QueryDocumentSnapshot> userPosts = [];
  String username = "";

  Future<void> getMyAllPosts() async {
    QuerySnapshot querySnapshot =
        await FirebaseFirestore.instance.collection("UserPosts").get();

    userPosts.clear();

    for (QueryDocumentSnapshot queryDocumentSnapshot in querySnapshot.docs) {
      if (queryDocumentSnapshot.get("userID") == widget.userID) {
        userPosts.add(queryDocumentSnapshot);
      }
    }
    DocumentSnapshot documentReference = await FirebaseFirestore.instance
        .collection("Users")
        .doc(widget.userID)
        .get();
    username = documentReference.get("username");
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getMyAllPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text("My Posts"),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: Colors.grey[100],
      body: RefreshIndicator(
        onRefresh: getMyAllPosts,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(5, 5, 5, 0),
            child: Container(
              decoration: BoxDecoration(color: Colors.grey[100]),
              child: ListView.builder(
                //shrinkWrap: true,
                //physics: const ClampingScrollPhysics(),
                itemCount: userPosts.length,
                itemBuilder: (context, index) {
                  return CardPost(
                    userName: username,
                    userPost: userPosts[index],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
