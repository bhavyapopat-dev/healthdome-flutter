import 'package:flutter/material.dart';
import 'package:iwellhub/pages/ai_chat/chat_input.dart';
import 'package:iwellhub/pages/ai_chat/chat_message_bubble.dart';
import 'package:iwellhub/pages/ai_chat/chat_top_nav.dart';

class WellnessChatScreen extends StatelessWidget {
  const WellnessChatScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          color: const Color(0xFFF3F4F6),
        ),
        constraints: const BoxConstraints(maxWidth: 480),
        child: Column(
          children: [
            const ChatTopNav(),
            const SizedBox(height: 6),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: const [
                      ChatMessageBubble(
                        message:
                            "Hey Kaori, here's your **daily health quote**!\n\n> *Stay healthy and strong!*",
                        isBot: true,
                      ),
                      SizedBox(height: 12),
                      ChatMessageBubble(
                        message:
                            "Wow, that's inspiring! 😎\n\nCan you share more tips?",
                        isBot: false,
                      ),
                      SizedBox(height: 12),
                      ChatMessageBubble(
                        message:
                            "Of course! Here’s a quick tip:\n\n- **Stay hydrated** 💧\n- **Exercise regularly** 🏃‍♀️\n- **Get enough sleep** 🛌",
                        isBot: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const ChatInput(),
          ],
        ),
      ),
    );
  }
}
