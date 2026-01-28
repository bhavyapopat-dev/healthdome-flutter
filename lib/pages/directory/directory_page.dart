import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// -----------------------------------------------------------------------------
/// ContactCard Widget
/// -----------------------------------------------------------------------------
class ContactCard extends StatefulWidget {
  final String title;
  final String company;
  final String location;
  final String employmentType;
  final String workType;

  final String? salary;

  const ContactCard({
    Key? key,
    required this.title,
    required this.company,
    required this.location,
    required this.employmentType,
    required this.workType,
    this.salary,
  }) : super(key: key);

  @override
  State<ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ContactCard> {
  bool isStarred = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFEFEFEF),
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Leading icon / image
          Container(
            width: 72,
            height: 72,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F8F8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: CustomImageView(
              imagePath: 'assets/icons/lab.png', // Or any placeholder icon
              width: 40,
              height: 40,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(width: 12),

          // Main text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Row: title/company + star button
                Row(
                  children: [
                    // Title & "Company"
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title, // e.g., 'SMART PATHOLOGY LAB'
                            style: const TextStyle(
                              color: Color(0xFF222741),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                color: Color(0xFFACAEBE),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                height: 2,
                              ),
                              children: [
                                TextSpan(
                                  text: widget.company,
                                  style: const TextStyle(
                                    color: Color(0xFF75788D),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextSpan(text: ', in ${widget.location}'),
                              ],
                            ),
                          ),
                          if (widget.salary != null)
                            Text(
                              widget.salary!,
                              style: const TextStyle(
                                color: Color(0xFFACAEBE),
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                height: 2,
                              ),
                            ),
                        ],
                      ),
                    ),

                    // Star button
                    IconButton(
                      onPressed: () {
                        setState(() {
                          isStarred = !isStarred;
                        });
                      },
                      icon: Icon(
                        isStarred ? Icons.star : Icons.star_border,
                        color: isStarred ? Colors.amber : Colors.grey,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// Row: tags + postedTime
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Tag Row
                    Row(
                      children: [
                        _buildTag(
                          widget.employmentType,
                          const Color(0xFFD2E4FC),
                          const Color(0xFF5482DB),
                        ),
                        const SizedBox(width: 4),
                        _buildTag(
                          widget.workType,
                          const Color(0xFFDEFCFE),
                          const Color(0xFF4198D0),
                        ),
                      ],
                    ),

                    // postedTime
                    // Text(
                    //   widget.postedTime,
                    //   style: const TextStyle(
                    //     color: Color(0xFF75788D),
                    //     fontSize: 10,
                    //     fontWeight: FontWeight.w400,
                    //     height: 2,
                    //   ),
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Helper to build a tag widget
  Widget _buildTag(String text, Color backgroundColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

/// -----------------------------------------------------------------------------
/// HeaderSection Widget
/// -----------------------------------------------------------------------------
class HeaderSection extends StatelessWidget {
  const HeaderSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 20),
      decoration: const BoxDecoration(
        color: Color(0xFFDEFCFE),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'iWellHealth - Medical',
            style: TextStyle(
              color: Color(0xFF75788D),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              height: 24 / 14,
            ),
          ),
          const Text(
            'Contact Directory',
            style: TextStyle(
              color: Color(0xFF222741),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF78A4ED)),
            ),
            child: const TextField(
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// -----------------------------------------------------------------------------
/// DirectoryPage
/// -----------------------------------------------------------------------------
class DirectoryPage extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  const DirectoryPage({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  State<DirectoryPage> createState() => _DirectoryPageState();
}

class _DirectoryPageState extends State<DirectoryPage> {
  Map<dynamic, dynamic> directoryData = {};
  bool isLoading = false;

  Future<void> getDirectoryData() async {
    setState(() {
      isLoading = true;
    });

    String endpoint = await getFamilyMemberEndpoint(APIEndpoints.directory);

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(endpoint),
      onSuccess: (responseBody) {
        setState(() {
          // The responseBody looks like:
          // {
          //   "SMART PATHOLOGY LAB": {
          //       "name": "SMART PATHOLOGY LAB",
          //       "number": "9123456789",
          //       "category": "pathology",
          //       "email": "smartpatholab@gmail.com",
          //       "address": "105-108, ...",
          //       "_id": "66eea79d3faf244d2509f1bf"
          //   },
          //   "xyz": {...},
          //   ...
          // }
          directoryData = responseBody;
          isLoading = false;
        });
      },
      onError: (error) {
        setState(() {
          isLoading = false;
        });
      },
    );
  }

  @override
  void initState() {
    super.initState();
    getDirectoryData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        constraints: const BoxConstraints(maxWidth: 480),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Column(
          children: [
            const HeaderSection(),

            // Body area
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: directoryData.length,
                      itemBuilder: (context, index) {
                        // Each entry in directoryData:
                        // Key = provider name (e.g., "SMART PATHOLOGY LAB")
                        // Value = Map of contact info
                        final entry = directoryData.entries.elementAt(index);

                        final providerName = entry.key;
                        final contactInfo = entry.value as Map<String, dynamic>;

                        // Safely extract fields:
                        final name = contactInfo['name'] ?? providerName;
                        final category = contactInfo['category'] ?? 'N/A';
                        final address = contactInfo['address'] ?? 'No address';
                        final email = contactInfo['email'] ?? 'No email';
                        final number = contactInfo['number'] ?? 'No number';
                        // final docId = contactInfo['_id'] ?? '';

                        // Now plug them into ContactCard
                        // Adjust how you want the data to appear in each field.
                        return GestureDetector(
                            onTap: () async {
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              await prefs.setString('directory_number', number);
                              await prefs.setString('directory_name', name);
                              widget.setCurrentItem(
                                  MenuItems.directoryHealthRecords);
                            },
                            child: ContactCard(
                              // Title
                              title: name,

                              // "Company"
                              company:
                                  category, // or you could rename to 'Pathology', etc.

                              // "Location"
                              location: address,

                              // "Employment Type"
                              employmentType: email,

                              // "Work Type"
                              workType: number,

                              // "Posted Time"

                              // If you want to show 'salary', or leave null
                              salary: null,
                            ));
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
