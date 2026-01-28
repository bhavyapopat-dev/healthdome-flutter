import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AiHealthRecommendationScreen extends StatefulWidget {
  final String? healthConcern;
  final Function(MenuItem) setCurrentItem;

  const AiHealthRecommendationScreen(
      {Key? key, this.healthConcern, required this.setCurrentItem})
      : super(key: key);

  @override
  State<AiHealthRecommendationScreen> createState() =>
      _AiHealthRecommendationScreenState();
}

class _AiHealthRecommendationScreenState
    extends State<AiHealthRecommendationScreen> {
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = false;
  String _title = '';
  String _description = '';
  List<dynamic> _products = [];

  @override
  void initState() {
    super.initState();
    if (widget.healthConcern != null && widget.healthConcern!.isNotEmpty) {
      _searchController.text = widget.healthConcern!;
      _fetchRecommendations(widget.healthConcern!);
    }
  }

  Future<void> _fetchRecommendations(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _products = [];
        _title = '';
        _description = '';
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(
        '${APIEndpoints.recommendation}/${Uri.encodeComponent(query)}',
      ),
      onSuccess: (responseBody) {
        setState(() {
          _title = responseBody['title'] ?? '';
          _description = responseBody['description'] ?? '';
          _products = responseBody['recommendedProducts'] ?? [];
          _isLoading = false;
        });
      },
      onError: (error) {
        setState(() {
          _isLoading = false;
        });
      },
    );
  }

  void _handleSubmit() {
    final query = _searchController.text;
    _fetchRecommendations(query);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Same primary background as in Login2
      backgroundColor: const Color(0xFF3B71FE),
      body: Stack(
        children: [
          // --- TOP SECTION (similar to Login2) ---
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'iWellHealth',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'AI Recommendations',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 18),
                  Text(
                    'We got your back! Please search your health concern.',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --- DRAGGABLE SCROLLABLE SHEET ---
          DraggableScrollableSheet(
            initialChildSize: 0.71,
            minChildSize: 0.71,
            maxChildSize: 0.8,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        // --- SEARCH FIELD ---
                        TextFormField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF6F6F6),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                            hintText: 'Search for health concerns',
                            hintStyle: const TextStyle(
                              color: Color(0xFF515151),
                              fontWeight: FontWeight.w400,
                            ),
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          onFieldSubmitted: (_) => _handleSubmit(),
                        ),
                        const SizedBox(height: 16),

                        // --- SEARCH BUTTON (styled like in Login2) ---
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _handleSubmit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF3B71FE),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 70,
                                vertical: 20,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Text(
                              'Search',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        // --- SHOW LOADING INDICATOR OR RESULTS ---
                        if (_isLoading) ...[
                          const CircularProgressIndicator()
                        ] else if (_title.isNotEmpty) ...[
                          // Title (the main health concern / recommendation title)
                          Text(
                            _title,
                            style: const TextStyle(
                              color: Colors.blue,
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Divider(
                            color: Colors.grey.shade300,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _description,
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 16),

                          // --- WRAP RECOMMENDED PRODUCTS TITLE & DIVIDER & CAROUSEL IN A CARD ---
                          Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.grey.shade300, // outline
                                width: 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Recommended Health Products',
                                  style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Divider(color: Colors.grey.shade300),
                                const SizedBox(height: 8),

                                // HORIZONTAL SCROLL of product thumbnails only
                                SizedBox(
                                  height: 120, // smaller height for thumbnails
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: _products.length,
                                    itemBuilder: (context, index) {
                                      final product = _products[index];
                                      // Show only the image (thumbnail)
                                      final image = product['image'] ??
                                          'https://via.placeholder.com/150.png';
                                      return Padding(
                                        padding: EdgeInsets.only(
                                          right: index == _products.length - 1
                                              ? 0
                                              : 12.0,
                                        ),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.network(
                                            image,
                                            height: 120,
                                            width: 120,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // SEE ALL BUTTON (centered)
                                Center(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      // Handle "See all" action
                                      widget
                                          .setCurrentItem(MenuItems.iWellStore);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF3B71FE),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 12,
                                      ),
                                    ),
                                    child: const Text(
                                      'See all',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
