import 'package:flutter/material.dart';
import 'package:iwellhub/pages/iwellstore/store_header.dart';
import 'package:iwellhub/pages/iwellstore/product_section.dart';

class IWellStorePage extends StatelessWidget {
  const IWellStorePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.fromLTRB(19, 20, 19, 85),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StoreHeader(),
              const Divider(
                color: Colors.grey,
              ),
              const SizedBox(height: 25),
              ProductSection(
                title: 'Red Light Pod',
                description:
                    'Avoid attacking your lovely hair with chemicals and harmful preservatives. Adopt Nanaji’s age-old scientifically proven Ayurvedic formula for the most effective hair treatment that not only prevents hair loss but also serves as a hair regrowth treatment. All natural, no chemical.',
                imageUrl:
                    'https://iwellness.s3.ap-south-1.amazonaws.com/products/1727672744920-Red%20Light%20Pod.webp',
                imageWidth: double.infinity,
                showBottomImage: true,
              ),
              const SizedBox(height: 20),
              ProductSection(
                title: 'Pink Super Salt',
                description:
                    'Avoid attacking your lovely hair with chemicals and harmful preservatives. Adopt Nanaji’s age-old scientifically proven Ayurvedic formula for the most effective hair treatment that not only prevents hair loss but also serves as a hair regrowth treatment. All natural, no chemical.',
                imageUrl:
                    'https://iwellness.s3.ap-south-1.amazonaws.com/products/1727672793830-Pink%20Super%20Salt.webp',
                imageWidth: 342,
                showBottomImage: true,
              ),
              const SizedBox(height: 20),
              ProductSection(
                title: 'Green Super Salt',
                description:
                    'Avoid attacking your lovely hair with chemicals and harmful preservatives. Adopt Nanaji’s age-old scientifically proven Ayurvedic formula for the most effective hair treatment that not only prevents hair loss but also serves as a hair regrowth treatment. All natural, no chemical.',
                imageUrl:
                    'https://iwellness.s3.ap-south-1.amazonaws.com/products/1727672886721-Green%20Super%20Salt.webp',
                imageWidth: 342,
                showBottomImage: true,
              ),
              const SizedBox(height: 20),
              ProductSection(
                title: 'Dr. Remember Tooth Brush & Tooth Paste',
                description:
                    'Avoid attacking your lovely hair with chemicals and harmful preservatives. Adopt Nanaji’s age-old scientifically proven Ayurvedic formula for the most effective hair treatment that not only prevents hair loss but also serves as a hair regrowth treatment. All natural, no chemical.0',
                imageUrl:
                    'https://iwellness.s3.ap-south-1.amazonaws.com/products/1727672982760-Dr.%20Remember%20Tooth%20Brush%20%26%20Tooth%20Paste.webp',
                imageWidth: 342,
                showBottomImage: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
