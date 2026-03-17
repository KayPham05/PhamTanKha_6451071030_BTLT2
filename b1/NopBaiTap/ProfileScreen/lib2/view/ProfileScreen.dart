import 'package:flutter/material.dart';
import '../widgets/MainDrawer.dart';
import '../widgets/ProfileButton.dart';

class Profilescreen extends StatelessWidget{
  const Profilescreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
        drawer: const MainDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('NopBaiTap/assets/images/avatar.jpg'),
            ),
            const SizedBox(height: 20),
            const Text(
              "Phạm Tấn Kha",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              "6451071030@st.utc2.edu.vn",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            const SizedBox(height: 25),
            ProfileButton(
              text: "Edit Profile",
              onPressed: () => print('Hello Anh Chị Em!'),

            )

          ],
        ),
      )
    );
  }

}