import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'conversation_item.dart';

class ConversationList extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  const ConversationList({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(),
        const SizedBox(height: 8),
        _buildConversationItems(),
        const SizedBox(height: 24),
        _buildArchivedSection(),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'All Conversation (16)',
          style: TextStyle(
            color: Color(0xFF9CA3AF),
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.06,
          ),
        ),
        Row(
          children: [
            Text(
              'Latest First',
              style: TextStyle(
                color: Color(0xFF4B5563),
                fontSize: 14,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.03,
              ),
            ),
            const SizedBox(width: 8),
            CustomImageView(
              imagePath: 'assets/svg/purple_filter.svg',
              width: 20,
              height: 20,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildConversationItems() {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setCurrentItem(MenuItems.aiChat);
          },
          child: ConversationItem(
            title: 'Sick Stomach, Need Help please!!!!!',
            totalMessages: '123',
            aiModel: 'GPT-4',
            imagePath: 'assets/conversation1.png',
          ),
        ),
        SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            setCurrentItem(MenuItems.aiChat);
          },
          child: ConversationItem(
            title: 'Knee Hurts so much!',
            totalMessages: '57',
            aiModel: 'BingChat',
            imagePath: 'assets/conversation2.png',
          ),
        ),
        // Add more conversation items as needed
      ],
    );
  }

  Widget _buildArchivedSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Archived',
              style: TextStyle(
                color: Color(0xFF1F2937),
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.06,
              ),
            ),
            CustomImageView(
              imagePath: 'assets/svg/more.svg',
              width: 24,
              height: 24,
            ),
          ],
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            setCurrentItem(MenuItems.aiChat);
          },
          child: const ConversationItem(
            title: 'When should I eat Xan\'s? During christmastime?',
            totalMessages: '1.5K',
            aiModel: 'StableAI',
            imagePath: 'assets/conversation_archived.png',
          ),
        ),
      ],
    );
  }
}
