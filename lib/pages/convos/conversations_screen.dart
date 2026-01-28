import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/convos/conversation_list.dart';
import 'package:iwellhub/pages/convos/search_bar.dart';
import 'package:iwellhub/pages/convos/tab_bar.dart';
import 'package:iwellhub/pages/convos/new_chat_button.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class ConversationsScreen extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  const ConversationsScreen({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  _ConversationsScreenState createState() => _ConversationsScreenState();
}

class _ConversationsScreenState extends State<ConversationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.only(bottom: 20),
          color: Colors.white,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.only(top: 19),
                color: const Color(0xFFF3F4F6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          _buildIconButton(
                              'assets/svg/left_chevron.svg'), // Icon button retained at top
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'My Conversations',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Chakra Petch',
                          letterSpacing: -0.33,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    CustomTabBar(tabController: _tabController),
                  ],
                ),
              ),
              Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      CustomSearchBar(),
                      SizedBox(height: 24),
                      SizedBox(
                        height:
                            500, // Assuming a fixed height for TabBarView for simplicity
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            ConversationList(
                                setCurrentItem:
                                    widget.setCurrentItem), // "All" tab content
                            const PlaceholderPage(
                                title:
                                    'Deleted Conversations'), // "Deleted" tab placeholder
                            const PlaceholderPage(
                                title:
                                    'Archived Conversations'), // "Archived" tab placeholder
                          ],
                        ),
                      ),
                    ],
                  )),
              const Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    NewChatButton(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton(String iconPath) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFFE3E4E3),
      ),
      child: Center(
        child: CustomImageView(
          imagePath: iconPath,
          width: 24,
          height: 24,
        ),
      ),
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  final String title;

  const PlaceholderPage({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: Colors.grey,
        ),
      ),
    );
  }
}
