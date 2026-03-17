import 'package:flutter/material.dart';

class DialogScreen extends StatelessWidget {
  const DialogScreen({super.key});

  // Hàm hiển thị thông báo SnackBar
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Selected: $message'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.deepPurple,
      ),
    );
  }

  // Hàm hiển thị SimpleDialog
  void _displayDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: const Text('Choose an option'),
          children: [
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context); // Đóng Dialog
                _showSnackBar(context, 'Option 1: Proceed');
              },
              child: const Text('Option 1: Proceed'),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
                _showSnackBar(context, 'Option 2: Settings');
              },
              child: const Text('Option 2: Settings'),
            ),
            SimpleDialogOption(
              onPressed: () {
                Navigator.pop(context);
                _showSnackBar(context, 'Option 3: Cancel');
              },
              child: const Text('Option 3: Cancel'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Dialog Demo'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _displayDialog(context),
          child: const Text('SHOW DIALOG'),
        ),
      ),
    );
  }
}