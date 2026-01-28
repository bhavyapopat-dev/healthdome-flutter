// lib/screens/feed_page.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/pages/questions/question_box.dart';
import 'package:iwellhub/pages/questions/question_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FeedPage extends StatefulWidget {
  // No need to pass user from anywhere
  @override
  _FeedPageState createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  List<dynamic> questions = [];
  bool isLoading = false;
  int currentPage = 1;
  int totalPages = 1;
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    fetchQuestions();
    _scrollController.addListener(_onScroll);
  }

  Future<void> fetchQuestions() async {
    if (currentPage > totalPages || isLoading) return;

    setState(() {
      isLoading = true;
    });

    APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get('/questions', queryParams: {
        "page": "$currentPage",
        "limit": "10",
      }),
      onSuccess: (responseBody) {
        setState(() {
          totalPages = responseBody['totalPages'];
          final fetchedQuestions = responseBody['detailedQuestions'];
          // Prevent duplicate questions
          fetchedQuestions.forEach((q) {
            if (!questions.any((existing) => existing['_id'] == q['_id'])) {
              questions.add(q);
            }
          });
          currentPage++;
        });
      },
      onError: (error) {},
    ).then((_) {
      setState(() {
        isLoading = false;
      });
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !isLoading &&
        currentPage <= totalPages) {
      fetchQuestions();
    }
  }

  void _addQuestion(Map<String, dynamic> newQuestion) {
    setState(() {
      questions.insert(0, newQuestion);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size(double.maxFinite, 60),
        child: ClipRRect(
          // Rounds only the bottom corners of the AppBar
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          child: AppBar(
            backgroundColor: Theme.of(context).primaryColor,
            title: const Text(
              'World Health Opinions',
              style: TextStyle(color: Colors.white),
            ),
            // Ensures icon colors are white if using leading/back icons
            iconTheme: const IconThemeData(color: Colors.white),
            // If you have actions, their color can be set similarly
            actionsIconTheme: const IconThemeData(color: Colors.white),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {
            questions.clear();
            currentPage = 1;
            totalPages = 1;
          });
          await fetchQuestions();
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                // QuestionBox
                QuestionBox(onAddQuestion: _addQuestion),
                SizedBox(height: 16),
                // Loading Indicator or No Data
                if (isLoading && questions.isEmpty)
                  Center(
                    child: CircularProgressIndicator(
                      color: Theme.of(context).primaryColor,
                    ),
                  )
                else if (questions.isEmpty)
                  Center(
                    child: Text(
                      "No Questions Found",
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
                else
                  // List of Questions
                  ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: questions.length + (isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index < questions.length) {
                        return QuestionCard(question: questions[index]);
                      } else {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: CircularProgressIndicator(
                            color: Theme.of(context).primaryColor,
                          ),
                        );
                      }
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
