import 'package:flutter/material.dart';
import '../utills/GalleryData.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gallery Ảnh', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0), // Khoảng cách giữa lưới và cạnh màn hình
        child: GridView.builder(
          itemCount: GalleryData.images.length, // Hiển thị 8 ảnh
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 cột
            crossAxisSpacing: 10, // Khoảng cách ngang giữa các ảnh
            mainAxisSpacing: 10,  // Khoảng cách dọc giữa các ảnh
          ),
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(10), // Bo góc ảnh
              child: Image.asset(
                GalleryData.images[index],
                fit: BoxFit.cover, // Để ảnh lấp đầy ô mà không bị méo
              ),
            );
          },
        ),
      ),
    );
  }
}