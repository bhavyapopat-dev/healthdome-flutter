// lib/widgets/question_card.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/utils/date_utils.dart';

class QuestionCard extends StatefulWidget {
  final Map<String, dynamic> question;

  QuestionCard({required this.question});

  @override
  _QuestionCardState createState() => _QuestionCardState();
}

class _QuestionCardState extends State<QuestionCard> {
  bool repliesVisible = false;
  String currentReply = "";
  List<dynamic> showReplies = [];

  @override
  void initState() {
    super.initState();
    showReplies = widget.question['replies'] ?? [];
  }

  void toggleReplies() {
    setState(() {
      repliesVisible = !repliesVisible;
    });
  }

  Future<void> postReply(BuildContext context) async {
    if (currentReply.trim().isEmpty) {
      // Show error using your existing toastification method
      APIClient.handleApiCall(
        context: context,
        apiCall: () async => throw Exception("Reply cannot be empty."),
        onError: (error) {},
      );
      return;
    }

    final user = await getUser();

    if (user == null) {
      APIClient.handleApiCall(
        context: context,
        apiCall: () async => throw Exception("User not found."),
        onError: (error) {},
      );
      return;
    }

    final reqObj = {
      "questionId": widget.question['_id'],
      "doctorId": user['userId'],
      "reply": currentReply,
    };

    APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.post(APIEndpoints.addReplyToQuestions, reqObj),
      onSuccess: (responseBody) {
        setState(() {
          showReplies.add(responseBody);
          currentReply = "";
        });
      },
      onError: (error) {},
    );
  }

  Future<Map<String, dynamic>?> getUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userString = prefs.getString('user');
    if (userString != null) {
      return jsonDecode(userString);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final userName =
        "${widget.question['patient']['firstName']} ${widget.question['patient']['lastName']}";
    final privacy = widget.question['privacy'];

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header with avatar and name
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundImage:
                      AssetImage('assets/images/default_avatar.png'),
                ),
                SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      formatDateWithOrdinal(
                          DateTime.parse(widget.question['createdAt'])),
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Spacer(),
                if (privacy == "private")
                  Row(
                    children: [
                      Icon(Icons.lock, size: 16),
                      SizedBox(width: 4),
                      Text(
                        "Private",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
              ],
            ),
            SizedBox(height: 16),
            // Title and description
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                widget.question['title'],
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(widget.question['description']),
            ),
            SizedBox(height: 16),
            // Replies button
            if (privacy == "public")
              Row(
                children: [
                  IconButton(
                    onPressed: toggleReplies,
                    icon: Icon(
                      repliesVisible ? Icons.chat : Icons.chat_bubble_outline,
                      color: primaryAppColor,
                    ),
                  ),
                ],
              ),
            // Replies Section
            if (repliesVisible)
              Column(
                children: [
                  Divider(),
                  showReplies.isNotEmpty
                      ? ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: showReplies.length,
                          itemBuilder: (context, index) {
                            final reply = showReplies[index];
                            final isCurrentUser = reply['doctorId'] ==
                                "doctor_id_here"; // Replace
                            final isSpecial = reply['isSpecial'] ?? false;

                            return ListTile(
                              leading: CircleAvatar(
                                backgroundImage: AssetImage(
                                    'assets/images/default_avatar.png'),
                              ),
                              title: Text(
                                isCurrentUser
                                    ? "You"
                                    : isSpecial
                                        ? "Opinion Panel"
                                        : "Doctor ${reply['doctorId']}",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(reply['reply']),
                            );
                          },
                        )
                      : Text("No one has replied to this post yet..."),
                  // Reply Form (Assuming role is always patient, you might disable this)
                  // If you want doctors to reply, implement accordingly
                  // For demonstration, we'll include a reply form
                  /*
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Write a reply...",
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (value) {
                              setState(() {
                                currentReply = value;
                              });
                            },
                            controller:
                                TextEditingController(text: currentReply),
                          ),
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () => postReply(context),
                          child: Text("Post"),
                        ),
                      ],
                    ),
                  ),
                  */
                ],
              ),
          ],
        ),
      ),
    );
  }

  // Utilize the existing toastification method via APIClient
  void showToast(String message) {
    // This method can be removed since APIClient handles toasts
  }
}
