import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/utils/constants.dart';

class OnboardingScreen extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  const OnboardingScreen({Key? key, required this.setCurrentItem})
      : super(key: key);
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentQuestionIndex = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What are you aiming to achieve?",
      "options": [
        {
          "icon": Icons.fitness_center,
          "text": "Gain weight",
          "color": Colors.purple[100]
        },
        {
          "icon": Icons.directions_run,
          "text": "Get fitter",
          "color": Colors.yellow[100]
        },
        {
          "icon": Icons.self_improvement,
          "text": "Get more flexible",
          "color": Colors.red[100]
        },
        {
          "icon": Icons.fitness_center,
          "text": "Strength",
          "color": Colors.grey[300]
        },
        {"icon": Icons.opacity, "text": "Hydrate", "color": Colors.green[100]},
      ]
    },
    {
      "question": "How often do you exercise?",
      "options": [
        {
          "icon": Icons.access_time,
          "text": "Every day",
          "color": Colors.blue[100]
        },
        {
          "icon": Icons.calendar_today,
          "text": "A few times a week",
          "color": Colors.green[100]
        },
        {
          "icon": Icons.calendar_today,
          "text": "Once a week",
          "color": Colors.orange[100]
        },
        {
          "icon": Icons.do_not_disturb,
          "text": "Rarely",
          "color": Colors.red[100]
        },
      ]
    },
    {
      "question": "What’s your diet preference?",
      "options": [
        {"icon": Icons.spa, "text": "Vegetarian", "color": Colors.green[100]},
        {"icon": Icons.no_meals, "text": "Vegan", "color": Colors.yellow[100]},
        {
          "icon": Icons.fastfood,
          "text": "Non-Vegetarian",
          "color": Colors.purple[100]
        },
        {
          "icon": Icons.rice_bowl,
          "text": "Balanced",
          "color": Colors.blue[100]
        },
      ]
    },
    {
      "question": "How much water do you drink daily?",
      "options": [
        {
          "icon": Icons.local_drink,
          "text": "Less than 1L",
          "color": Colors.red[100]
        },
        {"icon": Icons.water_drop, "text": "1-2L", "color": Colors.blue[100]},
        {"icon": Icons.water, "text": "2-3L", "color": Colors.green[100]},
        {
          "icon": Icons.opacity,
          "text": "More than 3L",
          "color": Colors.purple[100]
        },
      ]
    },
    {
      "question": "How often do you sleep well?",
      "options": [
        {
          "icon": Icons.bedtime,
          "text": "Every night",
          "color": Colors.green[100]
        },
        {
          "icon": Icons.nightlight_round,
          "text": "Most nights",
          "color": Colors.yellow[100]
        },
        {
          "icon": Icons.nights_stay,
          "text": "Rarely",
          "color": Colors.orange[100]
        },
        {"icon": Icons.bed, "text": "Almost never", "color": Colors.red[100]},
      ]
    },
    {
      "question": "How many meals do you have daily?",
      "options": [
        {"icon": Icons.food_bank, "text": "1-2", "color": Colors.blue[100]},
        {
          "icon": Icons.restaurant,
          "text": "3 meals",
          "color": Colors.green[100]
        },
        {
          "icon": Icons.fastfood,
          "text": "4-5 meals",
          "color": Colors.orange[100]
        },
        {
          "icon": Icons.set_meal,
          "text": "More than 5",
          "color": Colors.purple[100]
        },
      ]
    },
    {
      "question": "What’s your stress level like?",
      "options": [
        {
          "icon": Icons.sentiment_very_satisfied,
          "text": "Low",
          "color": Colors.green[100]
        },
        {
          "icon": Icons.sentiment_satisfied,
          "text": "Moderate",
          "color": Colors.yellow[100]
        },
        {
          "icon": Icons.sentiment_dissatisfied,
          "text": "High",
          "color": Colors.orange[100]
        },
        {
          "icon": Icons.sentiment_very_dissatisfied,
          "text": "Very high",
          "color": Colors.red[100]
        },
      ]
    },
  ];

  List<int> selectedOptions = []; // Holds selected option for each question

  Future<void> submitAnswer(String question, String answer) async {
    var payload = {"question": question, "answer": answer};

    await APIClient.handleApiCall(
        context: context,
        apiCall: () =>
            APIClient.post(APIEndpoints.addOnboardingAnswers, payload),
        onSuccess: (responseBody) {},
        onError: (error) {},
        showSuccessToast: false);
  }

  void goToNextQuestion() async {
    if (currentQuestionIndex < questions.length - 1) {
      final currentQuestion = questions[currentQuestionIndex];
      final selectedOptionIndex = selectedOptions[currentQuestionIndex];

      if (selectedOptionIndex != -1) {
        final selectedAnswer =
            currentQuestion["options"][selectedOptionIndex]["text"];

        await submitAnswer(currentQuestion["question"], selectedAnswer);
      }

      setState(() {
        currentQuestionIndex++;
      });
    } else {
      // Handle form submission or navigate to another screen
      widget.setCurrentItem(MenuItems.dashboard2);
      print("Form submitted with answers: $selectedOptions");
    }
  }

  void goToPreviousQuestion() {
    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectedOptions = List.filled(questions.length, -1);
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leadingWidth: 64,
        toolbarHeight: 100,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        leading: Row(
          children: [
            SizedBox(
              width: 16,
            ),
            Container(
                decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(50)),
                child: IconButton(
                  icon: Icon(Icons.chevron_left, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ))
          ],
        ),
        title: Text(
          'Your Goal',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Progress Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(questions.length, (index) {
                return Container(
                  height: 4,
                  width: 40,
                  decoration: BoxDecoration(
                    color: index <= currentQuestionIndex
                        ? primaryAppColor
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                );
              }),
            ),
            SizedBox(height: 25),
            // Question Title
            Text(
              currentQuestion["question"],
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'This Helps Us Tailor Your Personalized Plan',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            SizedBox(height: 30),
            // Options
            Expanded(
              child: ListView.builder(
                itemCount: currentQuestion["options"].length,
                itemBuilder: (context, index) {
                  final option = currentQuestion["options"][index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedOptions[currentQuestionIndex] = index;
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      padding:
                          EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          // Icon with background
                          CircleAvatar(
                            backgroundColor: option["color"],
                            child: Icon(
                              option["icon"],
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: 15),
                          // Option Text
                          Expanded(
                            child: Text(
                              option["text"],
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                          // Circular Radio Button
                          Icon(
                            selectedOptions[currentQuestionIndex] == index
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            color:
                                selectedOptions[currentQuestionIndex] == index
                                    ? primaryAppColor
                                    : Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            // Navigation Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: goToPreviousQuestion,
                    child: Text("Previous"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10), // Add a small space between the buttons
                Expanded(
                  child: ElevatedButton(
                    onPressed: goToNextQuestion,
                    child: Text(
                      currentQuestionIndex == questions.length - 1
                          ? "Submit"
                          : "Next",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
