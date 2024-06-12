import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/features/request/presentation_layer/screens/request_page.dart';
import 'package:electro_fix_application/features/home/presenatation_layer/screens/home_page.dart';
import 'package:electro_fix_application/features/profile/presentation_layer/screens/profile_page.dart';
import 'package:flutter/material.dart';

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
      ProfilePage(
        technicianID: widget.technicianID,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              selectedItem == 0 ? Icons.home : Icons.home_outlined,
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              selectedItem == 1 ? Icons.chat : Icons.chat_outlined,
            ),
            label: "My Requests",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              selectedItem == 2 ? Icons.person : Icons.person_outlined,
            ),
            label: "Profile",
          ),
        ],
        onTap: onTapItem,
        backgroundColor: Colors.white,
        selectedItemColor: ColorManager.mainBlue,
        currentIndex: selectedItem,
        type: BottomNavigationBarType.fixed,
        //fixedColor: Colors.white,
      ),
      body: IndexedStack(
        index: selectedItem,
        children: myScreens,
      ),
    );
  }
}
