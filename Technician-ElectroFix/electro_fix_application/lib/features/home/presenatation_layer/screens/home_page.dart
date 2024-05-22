import 'package:electro_fix_application/core/widgets/app_text_form_field.dart';
import 'package:electro_fix_application/core/widgets/card_post.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final searchController = TextEditingController();
  final formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: ListView(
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
                child: ListView(
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  children: const [
                    CardPost(
                      userName: "Farha Essam",
                      deviceType: "Air conditioner",
                      deviceDescription:
                          "These examples are programmatically compiled from various online sources to illustrate current usage of word description, Any opinions expressed in the examples don't represent those of merriem webster or its editors. Send us feedback about these examples",
                      location: "Cairo",
                      address: "32 atta allah hana, shobra ",
                    ),
                    CardPost(
                      userName: "Ammar",
                      deviceType: "Washing Machine",
                      deviceDescription:
                          "These examples are programmatically compiled from various online sources to illustrate current usage of word description, Any opinions expressed in the examples don't represent those of merriem webster or its editors. Send us feedback about these examples",
                      location: "Cairo",
                      address: "6 barakat from toman bay",
                    ),
                    CardPost(
                      userName: "Habiba",
                      deviceType: "TVs",
                      deviceDescription:
                          "These examples are programmatically compiled from various online sources to illustrate current usage of word description, Any opinions expressed in the examples don't represent those of merriem webster or its editors. Send us feedback about these examples",
                      location: "Cairo",
                      address: "6 barakat from toman bay",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
