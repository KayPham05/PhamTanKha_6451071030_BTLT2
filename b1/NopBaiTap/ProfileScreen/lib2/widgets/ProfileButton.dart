import 'package:flutter/material.dart';

class ProfileButton extends StatelessWidget{
  final String text;
  final VoidCallback onPressed;
  const ProfileButton({super.key, required this.text, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
    );
  }
}