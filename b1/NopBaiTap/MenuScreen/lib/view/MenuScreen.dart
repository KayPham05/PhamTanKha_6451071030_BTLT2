import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../utills/FoodData.dart';
import '../widgets/FoodItemCard.dart';

class MenuScreen extends StatelessWidget{
  const MenuScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DANH SÁCH MÓN ĂN", style: TextStyle(color: Colors.white70)),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: FoodData.menu.length,
        itemBuilder: (Context, index) {
          final item = FoodData.menu[index];
          return FoodItemCard(
            name: item['name']!,
            desc: item['desc']!,
            price: item['price']!,
            imgPath: item['img']!,
          );
        }
      ),
    );
  }
}