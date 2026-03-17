import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FoodItemCard extends StatelessWidget{
  final String name;
  final String desc;
  final String price;
  final String imgPath;
  const FoodItemCard({super.key, required this.name, required this.desc, required this.price, required this.imgPath});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 15,horizontal: 8),
      elevation: 3,
      child:
        Padding(padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset(
                imgPath,
                width: 60,
                height: 60,
                fit: BoxFit.cover
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text(desc, style: const TextStyle(fontSize: 15, color: Colors.grey)),
                    Text(price, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
            )

            )
          ],
        ),

      ),

    );

  }

}