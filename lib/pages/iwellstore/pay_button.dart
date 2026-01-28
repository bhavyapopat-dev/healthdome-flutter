import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class PayButton extends StatelessWidget {
  final VoidCallback onPress;

  const PayButton({
    Key? key,
    required this.onPress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPress,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF3B71FE),
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Pay Now',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: const Color(0xFFFDFDFD),
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Mukta',
                  ),
            ),
            const SizedBox(width: 20),
            CustomImageView(
              imagePath: 'assets/svg/Solid arrow diagonal top right.svg',
              width: 21,
              height: 21,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
