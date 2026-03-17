import 'package:flutter/material.dart';

import '../widgets/ProductItem.dart';
import '../utills/ProductData.dart';

class ProductGridScreen extends StatelessWidget {
  const ProductGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cửa Hàng Thế Thao', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        centerTitle: true,
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search, color: Colors.white))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.count(
          crossAxisCount: 2, // Số cột là 2
          childAspectRatio: 0.8, // Tỷ lệ chiều rộng / chiều cao của mỗi ô
          crossAxisSpacing: 10, // Khoảng cách ngang giữa các ô
          mainAxisSpacing: 10, // Khoảng cách dọc giữa các ô
          children: ProductData.products.map((product) {
            return ProductItem(
              name: product['name']!,
              price: product['price']!,
              imgPath: product['img']!,
            );
          }).toList(),
        ),
      ),
    );
  }
}