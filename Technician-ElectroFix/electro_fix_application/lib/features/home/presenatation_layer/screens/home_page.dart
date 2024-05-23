// ignore_for_file: avoid_print

import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/core/widgets/card_post.dart';
import 'package:electro_fix_application/features/home/business_logic_layer/cubit/repair_post_home_page_cubit.dart';
import 'package:electro_fix_application/features/home/data_layer/model/repair_post.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();
  //final formkey = GlobalKey<FormState>();

  List<RepairPost> allFinalFinalRepairPosts = [];
  List<RepairPost> searchedRepairPosts = [];

  @override
  void initState() {
    super.initState();
    BlocProvider.of<RepairPostHomePageCubit>(context).getAllRepairPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: BlocBuilder<RepairPostHomePageCubit, RepairPostHomePageState>(
            builder: (context, state) {
              if (state is RepairPostHomePageLoaded) {
                allFinalFinalRepairPosts = state.finalRepairPosts;
                //print('Loaded ${allFinalFinalRepairPosts.length} posts');
                return buildBodyListView();
              } else {
                return buildCircularLoading();
              }
            },
          ),
        ),
      ),
    );
  }

  Widget buildBodyListView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SizedBox(
                width: 10,
              ),
              Image.asset("assets/images/Logo_New.png"),
              const SizedBox(
                width: 260,
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.chat_outlined),
                tooltip: "Chat",
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none_rounded),
                tooltip: "Notification",
              )
            ],
          ),
          const Text(
            "   Good Morning!",
            style: TextStyle(fontSize: 15),
          ),
          const Text(
            "  Abdallah Yasser",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
          const SizedBox(
            height: 10,
          ),
          AppTextFormField(
            controller: searchController,
            hintText: "Search by Device Type",
            prefixIcon: const Icon(
              Icons.search_rounded,
              size: 25,
            ),
            onChanged: (searchWord) {
              //print(searchController.text);
              searchController.text = searchWord;
              addSearchedRepairPostsToSearchedList(searchWord);
            },
          ),
          const SizedBox(
            height: 25,
          ),
          Container(
            decoration: BoxDecoration(color: Colors.grey[100]),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              itemCount: searchController.text.isEmpty
                  ? allFinalFinalRepairPosts.length
                  : searchedRepairPosts.length,
              itemBuilder: (context, index) {
                // print('Building CardPost for index $index');
                if (searchController.text.isEmpty) {
                  print("final list is shown");
                  return CardPost(
                    repairPost: allFinalFinalRepairPosts[index],
                  );
                } else {
                  print("searched list is shown");
                  return CardPost(
                    repairPost: searchedRepairPosts[index],
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCircularLoading() {
    return const Center(
      child: CircularProgressIndicator(
        color: Colors.black,
      ),
    );
  }

  void addSearchedRepairPostsToSearchedList(String searchWord) {
    print('Search term before processing: $searchWord');
    print('SearchController text: ${searchController.text}');
    
    setState(() {
      searchedRepairPosts = allFinalFinalRepairPosts
          .where((post) =>
              post.deviceType.toLowerCase().contains(searchWord.toLowerCase()))
          .toList();
      print('Search term: $searchWord');
      print('Filtered ${searchedRepairPosts.length} posts');
    });
  }
}
