import 'package:electro_fix_application/core/widgets/card_post.dart';
import 'package:flutter/material.dart';

class RequestPage extends StatefulWidget {
  const RequestPage({super.key});

  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Requests"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Container(
            decoration: BoxDecoration(color: Colors.grey[100]),
            child: ListView(
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              children: const [
                CardPost(
                  userName: "Abdallah",
                  deviceType: "Air conditioner",
                  deviceDescription:
                      "These examples are programmatically compiled from various online sources to illustrate current usage of word description, Any opinions expressed in the examples don't represent those of merriem webster or its editors. Send us feedback about these examples",
                  location: "Cairo",
                  address: "6 barakat from toman bay",
                ),
                CardPost(
                  userName: "Abdallah",
                  deviceType: "Air conditioner",
                  deviceDescription:
                      "These examples are programmatically compiled from various online sources to illustrate current usage of word description, Any opinions expressed in the examples don't represent those of merriem webster or its editors. Send us feedback about these examples",
                  location: "Cairo",
                  address: "6 barakat from toman bay",
                ),
                CardPost(
                  userName: "Abdallah",
                  deviceType: "Air conditioner",
                  deviceDescription:
                      "These examples are programmatically compiled from various online sources to illustrate current usage of word description, Any opinions expressed in the examples don't represent those of merriem webster or its editors. Send us feedback about these examples",
                  location: "Cairo",
                  address: "6 barakat from toman bay",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
