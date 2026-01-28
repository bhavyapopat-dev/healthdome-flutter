import 'package:flutter/material.dart';

class PaymentSummary extends StatelessWidget {
  final int itemCount;
  final double totalAmount;

  const PaymentSummary({
    Key? key,
    required this.itemCount,
    required this.totalAmount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Total ($itemCount) item',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: const Color(0xFF515151),
                fontFamily: 'Mukta',
              ),
        ),
        Text(
          'Total Balance',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontFamily: 'Mukta',
              ),
        ),
        Text(
          '\$${totalAmount.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontFamily: 'Mukta',
              ),
        ),
      ],
    );
  }
}
