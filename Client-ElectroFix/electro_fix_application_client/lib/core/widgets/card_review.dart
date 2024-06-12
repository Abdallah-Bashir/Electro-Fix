import 'package:flutter/material.dart';

class CardReview extends StatelessWidget {
  final Text? review;
  
  const CardReview(
      {super.key, this.review,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: Column(
        children: [
          Row(
            children: [
              
              /*Text(
                userName!,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),*/
            ],
          ),
          
          review!
        ],
      ),
    );
  }
}
