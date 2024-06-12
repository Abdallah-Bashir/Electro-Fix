import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        title: const Text("About"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: ListView(
          children: [
            ClipRRect(
              child: Image.asset(
                "assets/images/2.jpg",
                height: 300,
                width: 0,
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Today’s everything around us is an electronic device, we use electronic devices in everything like to save food we use fridge, to clean clothes we use washing machine, if we want to boil water we use water kettle, in summer we use air conditioner, laptops, mobile phones and TVs, so everything around us is an electronic device need maintenance from time to time and need to repair if it broken, So Electro-fix is a Web application that aims to bridge the gap between users want a technician to repair their electronic devices such as (Washing Machines, TVs, Fridges ...) and trusted, qualified and skilled technicians who can provide reliable and efficient services to users. With Electro-fix, users can easily post repair requests for their malfunctioning electronic devices and then application connect these requests with technicians who have experiences and qualified to fix them. Our application will provide a community of users want a technician to repair their electronic devices and Trusted, Qualified and Skilled technicians are ready for users’ requests.",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
