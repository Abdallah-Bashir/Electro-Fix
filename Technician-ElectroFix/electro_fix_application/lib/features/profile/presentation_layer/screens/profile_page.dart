import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/about_page.dart';
import 'package:electro_fix_application/core/widgets/card_info.dart';
import 'package:electro_fix_application/core/widgets/card_review.dart';
import 'package:electro_fix_application/features/profile/presentation_layer/screens/edit_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/features/authentication/login/presentation_layer/screens/login.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({
    Key? key,
    this.technicianID,
  }) : super(key: key);

  final String? technicianID;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  DocumentSnapshot? technicianInfo;

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    getAllTechnicianInformation();
  }

  Future<void> getAllTechnicianInformation() async {
    if (widget.technicianID != null) {
      technicianInfo = await FirebaseFirestore.instance
          .collection("Technicians")
          .doc(widget.technicianID)
          .get();

      setState(() {});
    }
  }

  Widget buildReviews() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection("Reviews")
          .where('technicianID', isEqualTo: widget.technicianID)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final reviews = snapshot.data!.docs;
        return ListView.builder(
          itemCount: reviews.length,
          itemBuilder: (context, index) {
            final review = reviews[index];
            return FutureBuilder<DocumentSnapshot>(
              future: FirebaseFirestore.instance
                  .collection("Users")
                  .doc(review['userID'])
                  .get(),
              builder: (context, userSnapshot) {
                if (userSnapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox();
                }
                final userData = userSnapshot.data!;
                return CardReview(
                  userName: userData['username'],
                  picture: userData['profilePictureUrl'],
                  reviewFeedback: review['review'],
                );
              },
            );
          },
        );
      },
    );
  }

  Widget buildInformation(DocumentSnapshot technicianInfo) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      //decoration: const BoxDecoration(color: Colors.purple),
      child: ListView(
        children: [
          CardInformation(
            hintText: "Email",
            info: technicianInfo.get("email"),
            prefixIcon: const Icon(Icons.email_rounded),
          ),
          const SizedBox(
            height: 10,
          ),
          CardInformation(
            hintText: "Phone Number",
            info: technicianInfo.get("phoneNumber"),
            prefixIcon: const Icon(Icons.phone_android_rounded),
          ),
          const SizedBox(
            height: 10,
          ),
          CardInformation(
            hintText: "Specialization",
            info: technicianInfo.get("specialization"),
            prefixIcon: const Icon(Icons.work_rounded),
          ),
          const SizedBox(
            height: 10,
          ),
          CardInformation(
            hintText: "Location",
            info: technicianInfo.get("location"),
            prefixIcon: const Icon(Icons.location_on_rounded),
          ),
          const SizedBox(
            height: 10,
          ),
          CardInformation(
            hintText: "Bio",
            info: technicianInfo.get("bio"),
            prefixIcon: const Icon(Icons.info),
          ),
          const SizedBox(
            height: 10,
          ),
          CardInformation(
            hintText: "Identity Number",
            info: technicianInfo.get("identityNumber"),
            prefixIcon: const Icon(Icons.perm_identity),
          ),
          const SizedBox(
            height: 10,
          ),
          if (technicianInfo.get("identityPictureUrl") != null)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.credit_card_rounded),
                      SizedBox(
                        width: 10,
                      ),
                      Text("Identity Card",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Image.network(technicianInfo.get("identityPictureUrl")),
                ],
              ),
            )
          else
            const Text("Identity Card not uploaded."),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        actions: [
          PopupMenuButton(
            color: ColorManager.backgroundcolorofformfield,
            surfaceTintColor: ColorManager.backgroundcolorofformfield,
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(
                  value: 'Edit Profile',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditProfilePage(
                          technicianID: widget.technicianID,
                        ),
                      ),
                    );
                  },
                  child: const Text('Edit Profile'),
                ),
                PopupMenuItem(
                  value: 'About',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AboutPage(),
                      ),
                    );
                  },
                  child: const Text('About'),
                ),
                PopupMenuItem(
                  value: 'Sign Out',
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  child: const Text('Sign Out'),
                ),
              ];
            },
          )
        ],
      ),
      backgroundColor: Colors.white,
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection("Technicians")
            .doc(widget.technicianID)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final technicianInfo = snapshot.data!;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(
                  height: 20,
                ),
                CircleAvatar(
                  radius: 70,
                  backgroundImage: technicianInfo.get("profilePictureUrl") !=
                          null
                      ? NetworkImage(technicianInfo.get("profilePictureUrl"))
                      : null,
                  child: technicianInfo.get("profilePictureUrl") == null
                      ? const Icon(Icons.person, size: 70)
                      : null,
                ),
                const SizedBox(
                  height: 10,
                ),
                Center(
                  child: Text(
                    technicianInfo.get("username") ?? "No Username",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                TabBar(
                  overlayColor: WidgetStatePropertyAll(Colors.grey[300]),
                  indicatorColor: Colors.black,
                  controller: tabController,
                  splashBorderRadius: BorderRadius.circular(40),
                  tabs: const [
                    Tab(
                      height: 45,
                      child: Text(
                        "Information",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    Tab(
                      height: 45,
                      child: Text(
                        "Reviews",
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 455,
                  child: TabBarView(
                    controller: tabController,
                    children: [
                      buildInformation(technicianInfo),
                      buildReviews(),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
