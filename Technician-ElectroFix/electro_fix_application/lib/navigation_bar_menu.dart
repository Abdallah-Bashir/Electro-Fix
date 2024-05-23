import 'package:electro_fix_application/core/theme/colors.dart';
import 'package:electro_fix_application/features/home/business_logic_layer/cubit/repair_post_home_page_cubit.dart';
import 'package:electro_fix_application/features/home/data_layer/repository/repository.dart';
import 'package:electro_fix_application/features/home/data_layer/web_services/web_services.dart';
import 'package:electro_fix_application/features/request/presentation_layer/screens/request_page.dart';
import 'package:electro_fix_application/features/home/presenatation_layer/screens/home_page.dart';
import 'package:electro_fix_application/features/profile/presentation_layer/screens/profile_page.dart';
import 'package:electro_fix_application/features/saved/presentation_layer/screens/saved_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavigationBarMenu extends StatefulWidget {
  const NavigationBarMenu({super.key});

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

  static List<Widget> myScreens = [
    BlocProvider(
      create: (context) => RepairPostHomePageCubit(Repository(WebServices())),
      child: const HomePage(),
    ),
    const RequestPage(),
    const SavedPage(),
    const ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
              icon: selectedItem == 0
                  ? const Icon(Icons.home)
                  : const Icon(Icons.home_outlined),
              label: "Home"),
          BottomNavigationBarItem(
              icon: selectedItem == 1
                  ? const Icon(Icons.chat)
                  : const Icon(Icons.chat_outlined),
              label: "My Requests"),
          BottomNavigationBarItem(
              icon: selectedItem == 2
                  ? const Icon(Icons.save)
                  : const Icon(Icons.save_outlined),
              label: "Saved"),
          BottomNavigationBarItem(
              icon: selectedItem == 3
                  ? const Icon(Icons.person)
                  : const Icon(Icons.person_outlined),
              label: "Profile"),
        ],
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: ColorManager.logoColor,
        currentIndex: selectedItem,
        onTap: onTapItem,
      ),
      body: IndexedStack(
        index: selectedItem,
        children: myScreens,
      ),
    );
  }
}
