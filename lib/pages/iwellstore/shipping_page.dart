import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class PersonalInfo extends StatelessWidget {
  const PersonalInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Personal Info',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            fontFamily: 'Mukta',
            color: Color(0xFF181B22),
          ),
        ),
        const SizedBox(height: 10),
        _buildInfoRow('shipping_call.svg', '22223'),
        const SizedBox(height: 10),
        _buildInfoRow('shipping_call.svg', '01746247923'),
        const SizedBox(height: 10),
        _buildInfoRow('shipping_mail.svg', 'quickrakibull@gmail.com'),
      ],
    );
  }

  Widget _buildInfoRow(String icon, String text) {
    return Row(
      children: [
        CustomImageView(
          imagePath: 'assets/svg/$icon',
          width: 16,
          height: 16,
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            fontFamily: 'Nunito',
            color: Color(0xFF515151),
          ),
        ),
      ],
    );
  }
}

class AddressCard extends StatelessWidget {
  final String title;
  final String location;
  final String phone;
  final bool isSelected;

  const AddressCard({
    Key? key,
    required this.title,
    required this.location,
    required this.phone,
    required this.isSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFFF6DE) : const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(14),
        border: isSelected
            ? Border(
                left: BorderSide(
                  color: const Color(0xFFFFD15C),
                  width: 7.5, // Set your desired thickness
                ),
                top: BorderSide(
                  color: const Color(0xFFFFD15C),
                  width: 1.5, // Thinner top border
                ),
                right: BorderSide(
                  color: const Color(0xFFFFD15C),
                  width: 1.5, // Thinner right border
                ),
                bottom: BorderSide(
                  color: const Color(0xFFFFD15C),
                  width: 1.5, // Thinner bottom border
                ),
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomImageView(
                    imagePath:
                        'assets/images/shipping_${title.toLowerCase()}.png',
                    width: 30,
                    height: 30,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Mukta',
                          color: Color(0xFF181B22),
                        ),
                      ),
                      const SizedBox(height: 11),
                      Text(
                        location,
                        style: const TextStyle(
                          fontSize: 16,
                          fontFamily: 'Nunito',
                          color: Color(0xFF181B22),
                        ),
                      ),
                      Text(
                        phone,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF515151),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBF1FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'Edit',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF3B71FE),
                    fontFamily: 'Mukta',
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 42),
            child: Divider(color: Colors.grey.shade300),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 38),
            child: Text(
              'Room #1 - Ground Floor, Al Najoun Bulding, 24 B Street, Dubai - United Arab Emirates',
              style: TextStyle(
                fontSize: 14,
                color: const Color(0xFF181B22),
                height: 1.4,
                fontFamily: 'Mukta',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ShippingPage extends StatelessWidget {
  const ShippingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 11),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _buildCircularIcon('assets/svg/left_chevron.svg'),
                const SizedBox(height: 18),
                const Text(
                  'Shipping & Billing',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Mukta',
                    color: Color(0xFF181B22),
                  ),
                ),
                const SizedBox(height: 32),
                const AddressCard(
                  title: 'Home',
                  location: 'Sunamganj',
                  phone: '+971-50-1234567',
                  isSelected: true,
                ),
                const SizedBox(height: 20),
                const AddressCard(
                  title: 'Office',
                  location: 'Sunamganj',
                  phone: '+971-50-1234567',
                  isSelected: false,
                ),
                const SizedBox(height: 28),
                const PersonalInfo(),
                const SizedBox(height: 54),
                ElevatedButton(
                  onPressed: () {},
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
                      const Text(
                        'Check Out',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Mukta',
                        ),
                      ),
                      const SizedBox(width: 12),
                      CustomImageView(
                        imagePath:
                            'assets/svg/Solid arrow diagonal top right.svg',
                        width: 20,
                        height: 20,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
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
