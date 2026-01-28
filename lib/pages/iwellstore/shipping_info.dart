import 'package:flutter/material.dart';

class ShippingInfo extends StatelessWidget {
  final String address;
  final VoidCallback onChangeAddress;

  const ShippingInfo({
    Key? key,
    required this.address,
    required this.onChangeAddress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shipping address',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Mukta',
              ),
        ),
        Text(
          address,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                fontFamily: 'Mukta',
              ),
        ),
        TextButton(
          onPressed: onChangeAddress,
          style: TextButton.styleFrom(
            backgroundColor: const Color(0xFFE6E5FF),
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 4,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13),
            ),
          ),
          child: Text(
            'Change',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF3B71FE),
                  fontFamily: 'Mukta',
                ),
          ),
        ),
      ],
    );
  }
}
