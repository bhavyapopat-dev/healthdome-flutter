import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:iwellhub/api/api_client.dart';
import 'custom_select.dart';

class QuestionBox extends StatefulWidget {
  final Function(Map<String, dynamic>) onAddQuestion;

  QuestionBox({required this.onAddQuestion});

  @override
  _QuestionBoxState createState() => _QuestionBoxState();
}

class _QuestionBoxState extends State<QuestionBox> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  Map<dynamic, dynamic> user = {};
  String? _privacy;
  bool _isLoading = false;

  final List<PrivacyOption> _privacyOptions = [
    PrivacyOption(icon: Icons.public, text: "Public", value: "public"),
    PrivacyOption(icon: Icons.lock, text: "Private", value: "private"),
  ];

  Future<void> createPost(BuildContext context) async {
    if (_titleController.text.trim().isEmpty ||
        _descriptionController.text.trim().isEmpty ||
        _privacy == null) {
      APIClient.handleApiCall(
        context: context,
        apiCall: () async => throw Exception("Please fill all fields."),
        onError: (error) {},
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final user = await getUser();

    if (user == null) {
      APIClient.handleApiCall(
        context: context,
        apiCall: () async => throw Exception("User not found."),
        onError: (error) {},
      );
      setState(() {
        _isLoading = false;
      });
      return;
    }

    final reqObj = {
      "patientId": user['_id'],
      "title": _titleController.text,
      "description": _descriptionController.text,
      "privacy": _privacy,
    };

    APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.post(APIEndpoints.questions, reqObj),
      onSuccess: (responseBody) {
        widget.onAddQuestion(responseBody);
        setState(() {
          _titleController.clear();
          _descriptionController.clear();
          _privacy = null;
        });
      },
      onError: (error) {},
    ).then((_) {
      setState(() {
        _isLoading = false;
      });
    });
  }

  Future<Map<String, dynamic>?> getUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userString = prefs.getString('user');
    if (userString != null) {
      return jsonDecode(userString);
    }
    return null;
  }

  Future<void> getUserInit() async {
    user = (await getUser())!;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserInit();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // User Info
            Row(
              children: [
                CircleAvatar(
                  backgroundImage:
                      AssetImage('assets/images/default_avatar.png'),
                ),
                SizedBox(width: 8),
                Text(
                  "${user['firstName']} ${user['lastName']}",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16),
            // Title Input
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: "What is your Question?",
              ),
            ),
            SizedBox(height: 8),
            // Description Input
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: "Describe your question in detail here...",
              ),
            ),
            SizedBox(height: 16),
            // Privacy and Post Button
            Row(
              children: [
                Expanded(
                  child: CustomSelect(
                    options: _privacyOptions,
                    value: _privacy,
                    onChanged: (value) {
                      setState(() {
                        _privacy = value;
                      });
                    },
                    hint: "Select Privacy...",
                  ),
                ),
                SizedBox(width: 16),
                FilledButton(
                  onPressed: _isLoading
                      ? null
                      : () => createPost(context), // Pass context here
                  child: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text("Post"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
