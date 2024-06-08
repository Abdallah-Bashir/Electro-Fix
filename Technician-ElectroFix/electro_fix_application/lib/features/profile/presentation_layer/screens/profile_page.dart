import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:electro_fix_application/core/widgets/about_page.dart';
import 'package:electro_fix_application/core/widgets/card_info.dart';
import 'package:electro_fix_application/core/widgets/card_review.dart';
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
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    getAllTechnicianInformation();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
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
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      itemCount: 10,
      itemBuilder: (context, index) {
        return const CardReview(
            userName: "Farha",
            reviewFeedback:
                "My stay at HotelName was nothing short of spectacular. The hotel’s elegant design, combined with its top-notch amenities, made for a truly relaxing and enjoyable experience.");
      },
    );
  }

  Widget buildInformation() {
    if (technicianInfo == null) {
      return const CircularProgressIndicator(
        color: ColorManager.mainBlue,
      );
    }
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      //decoration: const BoxDecoration(color: Colors.purple),
      child: ListView(
        children: [
          CardInformation(
            hintText: "Email",
            info: technicianInfo!.get("email"),
            prefixIcon: const Icon(Icons.email_rounded),
          ),
          const SizedBox(
            height: 10,
          ),
          CardInformation(
            hintText: "Phone Nuumber",
            info: technicianInfo!.get("phoneNumber"),
            prefixIcon: const Icon(Icons.phone_android_rounded),
          ),
          const SizedBox(
            height: 10,
          ),
          CardInformation(
            hintText: "Specialization",
            info: technicianInfo!.get("specialization"),
            prefixIcon: const Icon(Icons.work_rounded),
          ),
          const SizedBox(
            height: 10,
          ),
          CardInformation(
            hintText: "Location",
            info: technicianInfo!.get("location"),
            prefixIcon: const Icon(Icons.location_on_rounded),
          ),
          const SizedBox(
            height: 10,
          ),
          CardInformation(
            hintText: "Identity Number",
            info: technicianInfo!.get("identityNumber"),
            prefixIcon: const Icon(Icons.info_rounded),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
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
                  onTap: () {},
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              height: 20,
            ),
            const CircleAvatar(
              radius: 70,
              backgroundColor: ColorManager.mainBlue,
            ),
            const SizedBox(
              height: 10,
            ),
            Center(
              child: Text(
                technicianInfo?.get("username") ?? "",
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const Center(child: Text("Rating: 3.5")),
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
                  buildInformation(),
                  buildReviews(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
