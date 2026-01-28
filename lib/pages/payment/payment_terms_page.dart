import 'package:flutter/material.dart';

class PaymentTermsPage extends StatefulWidget {
  @override
  _PaymentTermsPageState createState() => _PaymentTermsPageState();
}

class _PaymentTermsPageState extends State<PaymentTermsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(16.0),
          ),
          child: AppBar(
            backgroundColor: Theme.of(context).primaryColor,
            title: const Text(
              'Payment Terms',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
      // Use bottomNavigationBar to stick the button at the bottom
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton(
            style: FilledButton.styleFrom(
              // Full-width button with 8px border radius
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              // Bigger text
              textStyle: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            onPressed: () {
              // TODO: Handle subscription logic
            },
            child: const Text("Start Subscription"),
          ),
        ),
      ),
      body: SingleChildScrollView(
        // SingleChildScrollView helps if the content overflows on small screens
        child: SizedBox(
          height: MediaQuery.of(context).size.height - 200,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              // Center the content vertically if you want a single scrollable view
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // New title
                Text(
                  "You can use\niWellHealth at NO CHARGE,\nbut there's a CATCH!",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),

                Column(
                  children: [
                    // First text: 49 cents a month
                    Text(
                      "49¢ a month if you’re not a regular user of My MediChart",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),

                    const SizedBox(height: 16),

                    // Divider with "OR" in the center
                    Row(
                      children: [
                        const Expanded(child: Divider(thickness: 1)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            "OR",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        const Expanded(child: Divider(thickness: 1)),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Second text: donation message
                    Text(
                      "Out of your generosity, consider making a periodic donation "
                      "of any amount to help create a healthier world",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
