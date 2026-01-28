import 'package:flutter/material.dart';
import 'package:iwellhub/pages/iwellstore/cart_item.dart';
import 'package:iwellhub/pages/iwellstore/notice_banner.dart';
import 'package:iwellhub/pages/iwellstore/payment_summary.dart';
import 'package:iwellhub/pages/iwellstore/shipping_info.dart';
import 'package:iwellhub/pages/iwellstore/pay_button.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class CartScreen extends StatelessWidget {
  final double totalAmount;
  final String shippingAddress;
  final VoidCallback onPayPress;
  final Function(Map<String, dynamic>) onRemoveItem;
  final VoidCallback onChangeAddress;

  final List<Map<String, dynamic>> cartItems = [
    {
      'title': 'Red Light Pod',
      'image':
          'https://iwellness.s3.ap-south-1.amazonaws.com/products/1727672744920-Red%20Light%20Pod.webp',
      'price': 29.99,
    },
    {
      'title': 'Pink Super Salt',
      'image':
          'https://iwellness.s3.ap-south-1.amazonaws.com/products/1727672793830-Pink%20Super%20Salt.webp',
      'price': 59.50,
    },
    {
      'title': 'Green Super Salt',
      'image':
          'https://iwellness.s3.ap-south-1.amazonaws.com/products/1727672886721-Green%20Super%20Salt.webp',
      'price': 15.75,
    },
    {
      'title': 'Dr. Remember Tooth Brush & Tooth Paste',
      'image':
          'https://iwellness.s3.ap-south-1.amazonaws.com/products/1727672982760-Dr.%20Remember%20Tooth%20Brush%20%26%20Tooth%20Paste.webp',
      'price': 49.99,
    },
  ];

  CartScreen({
    Key? key,
    required this.totalAmount,
    required this.shippingAddress,
    required this.onPayPress,
    required this.onRemoveItem,
    required this.onChangeAddress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          padding: const EdgeInsets.fromLTRB(17, 30, 17, 32),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildCircularIcon('assets/svg/left_chevron.svg'),
                  _buildCircularIcon('assets/svg/more.svg'),
                ],
              ),
              const SizedBox(height: 15),
              Text(
                'My Cart',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Mukta',
                      color: const Color(0xFF181B22),
                    ),
              ),
              const SizedBox(height: 29),
              const NoticeBanner(),
              const SizedBox(height: 27),
              ...cartItems
                  .map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: CartItem(
                          item: item,
                          onRemove: () => onRemoveItem(item),
                        ),
                      ))
                  .toList(),
              const SizedBox(height: 33),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PaymentSummary(
                    itemCount: cartItems.length,
                    totalAmount: totalAmount,
                  ),
                  ShippingInfo(
                    address: shippingAddress,
                    onChangeAddress: onChangeAddress,
                  ),
                ],
              ),
              const SizedBox(height: 38),
              PayButton(onPress: onPayPress),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCircularIcon(String imageUrl) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(107),
        color: Color(0xFFF3F3F3),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: imageUrl,
          width: 24,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
