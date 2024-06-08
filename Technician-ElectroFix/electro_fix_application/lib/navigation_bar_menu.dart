import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/features/request/presentation_layer/screens/request_page.dart';
import 'package:electro_fix_application/features/home/presenatation_layer/screens/home_page.dart';
import 'package:electro_fix_application/features/profile/presentation_layer/screens/profile_page.dart';
import 'package:electro_fix_application/features/saved/presentation_layer/screens/saved_page.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class NavigationBarMenu extends StatefulWidget {
  const NavigationBarMenu({super.key, this.technicianID});

  final String? technicianID;

  @override
  State<NavigationBarMenu> createState() => _NavigationBarMenuState();
}

class _NavigationBarMenuState extends State<NavigationBarMenu> {
  int selectedItem = 0;

  void onTapItem(int index) {
    setState(() {
      selectedItem = index;
    });
  }

  List<Widget> myScreens = [];

  @override
  void initState() {
    super.initState();
    myScreens = [
      HomePage(
        technicianID: widget.technicianID,
      ),
      RequestPage(
        technicianID: widget.technicianID,
      ),
      SavedPage(
        technicianID: widget.technicianID,
      ),
      ProfilePage(
        technicianID: widget.technicianID,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SizedBox(
        height: 60,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
          child: GNav(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            tabs: [
              GButton(
                  icon: selectedItem == 0 ? Icons.home : Icons.home_outlined,
                  text: "Home"),
              GButton(
                  icon: selectedItem == 1 ? Icons.chat : Icons.chat_outlined,
                  text: "My Requests"),
              GButton(
                  icon: selectedItem == 2
                      ? Icons.bookmark
                      : Icons.bookmark_border_rounded,
                  text: "Saved"),
              GButton(
                  icon:
                      selectedItem == 3 ? Icons.person : Icons.person_outlined,
                  text: "Profile"),
            ],
            color: Colors.white,
            backgroundColor: ColorManager.mainBlue,
            tabBackgroundColor: Colors.white,
            rippleColor: Colors.black,
            gap: 8,
            selectedIndex: selectedItem,
            onTabChange: onTapItem,
          ),
        ),
      ),
      body: IndexedStack(
        index: selectedItem,
        children: myScreens,
      ),
    );
  }
}
