import 'package:flutter/material.dart';

class RecommendedProductCardFlutter extends StatelessWidget {
  final String title;
  final String price;
  final String? image;

  const RecommendedProductCardFlutter({
    Key? key,
    required this.title,
    required this.price,
    this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero, // or any margin you wish
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: SizedBox(
        width: 150, // smaller width
        height: 200, // smaller height
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image container (smaller than before)
            Container(
              height: 100, // smaller image height
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8.0),
                ),
                image: DecorationImage(
                  image: NetworkImage(
                    image ??
                        'https://via.placeholder.com/150x100.png?text=Image',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Card content: Title and Price
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 4.0, right: 4.0),
              child: Text(
                price,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ),

            // A tiny spacer to push the button to the bottom
            const Spacer(),

            // Order Now Button
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(4.0, 0, 4.0, 4.0),
                child: FilledButton(
                  onPressed: () {
                    // Handle "Order Now" action
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(28),
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                  ),
                  child: const Text(
                    'Order Now',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
