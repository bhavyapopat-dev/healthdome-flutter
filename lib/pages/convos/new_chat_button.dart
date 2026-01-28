import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class NewChatButton extends StatelessWidget {
  const NewChatButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        // Handle new chat creation
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF7C3AED),
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Create New Chat',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: -0.06,
              fontFamily: 'Chakra Petch',
            ),
          ),
          const SizedBox(width: 14),
          Icon(Icons.add, color: Colors.white)
        ],
      ),
    );
  }
}
