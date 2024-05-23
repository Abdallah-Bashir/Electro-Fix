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
  final searchController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  late List<RepairPost> allFinalFinalRepairPosts;

  @override
  void initState() {
    super.initState();
    BlocProvider.of<RepairPostHomePageCubit>(context).getAllRepairPosts();
  }

  Widget buildCircularLoading() {
    return const Center(
      child: CircularProgressIndicator(
        color: Colors.black,
      ),
    );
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
                print('Loaded ${allFinalFinalRepairPosts.length} posts');
                return ListView(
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
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Form(
                      key: formkey,
                      child: AppTextFormField(
                        controller: searchController,
                        hintText: "Search",
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          size: 25,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Container(
                      decoration: BoxDecoration(color: Colors.grey[100]),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const ClampingScrollPhysics(),
                        itemCount: allFinalFinalRepairPosts.length,
                        itemBuilder: (context, index) {
                           print('Building CardPost for index $index');
                          return CardPost(
                            repairPost: allFinalFinalRepairPosts[index],
                          );
                        },
                      ),
                    ),
                  ],
                );
              } else {
                return buildCircularLoading();
              }
            },
          ),
        ),
      ),
    );
  }
}
