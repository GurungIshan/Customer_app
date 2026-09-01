import 'package:flutter/material.dart';

class ConfirmDeleteDialogCommon extends StatelessWidget {
  final String title;
  final String message;

  const ConfirmDeleteDialogCommon({
    super.key,
    this.title = 'Confirm Delete',
    this.message = 'Are you sure you want to delete this?',
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('No'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: const Text('Yes'),
        ),
      ],
    );
  }
}
