import 'package:flutter/material.dart';

class AddItemButton extends StatelessWidget {
  const AddItemButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      key: const ValueKey('add-item-button'),
      tooltip: 'Add item',
      onPressed: onPressed,
      child: const Icon(Icons.add),
    );
  }
}
