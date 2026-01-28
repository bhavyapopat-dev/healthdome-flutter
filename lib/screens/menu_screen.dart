import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/browse_symptom/browse_symptom_screen.dart';

class MenuItems {
  // actual menu items
  static const dashboard = MenuItem("Dashboard", Icons.speed);
  static const profile = MenuItem("Profile", Icons.person);
  static const logout = MenuItem("Logout", Icons.logout);

  // auth items
  static const login = MenuItem("Login", Icons.lock_person_outlined);
  static const register = MenuItem("Register", Icons.door_front_door);
  static const forgotPassword =
      MenuItem("Forgot Password", Icons.lock_outlined);
  static const verifyOtp = MenuItem("Verify OTP", Icons.key);
  static const changePassword = MenuItem("Change Password", Icons.lock_open);

  // other pages
  static const splash = MenuItem("Splash", Icons.image);
  static const loading = MenuItem("Loading", Icons.menu);
  static const symptoms = MenuItem("Symptoms", Icons.medical_information);
  static const healthMetrics =
      MenuItem("Health Metrics", Icons.medical_information);
  static const aiSuggestions =
      MenuItem("AI Suggestions", Icons.medical_information);
  static const healthRisks =
      MenuItem("Health Risks", Icons.medical_information);
  static const scoreDetail =
      MenuItem("Score Detail", Icons.medical_information);
  static const dashboard2 = MenuItem("Dashboard", Icons.speed);
  static const medicineAnalysis =
      MenuItem("Medicine Analysis", Icons.medical_information);
  static const medicineDetail =
      MenuItem("Medicine Details", Icons.medical_information);
  static const nutritionCalendar = MenuItem("Nutrition", Icons.food_bank);
  static const symptomDetail =
      MenuItem("Symptom Details", Icons.medical_information);
  static const nutritionHistory =
      MenuItem("Nutrition History", Icons.food_bank);
  static const scanningScreen = MenuItem("Scan", Icons.camera_alt_outlined);
  static const browseSymptoms =
      MenuItem("Browse Symptoms", Icons.camera_alt_outlined);
  static const medicationHistory =
      MenuItem("Medication History", Icons.medical_information);
  static const stressManagement =
      MenuItem("Stress Management", Icons.medical_information);
  static const vitalHistory =
      MenuItem("Vital History", Icons.medical_information);
  static const labResults = MenuItem("Lab Results", Icons.medical_information);
  static const mealInput = MenuItem("Routine Diet", Icons.food_bank);
  static const medicalInsights =
      MenuItem("Medcial Insights", Icons.medical_information);
  static const medichart = MenuItem("My MediChart", Icons.medical_information);
  static const aiChat = MenuItem("AI Chat", Icons.message_outlined);
  static const wellnessAssistant =
      MenuItem("Wellness Assistant", Icons.heat_pump_rounded);
  static const convos = MenuItem("Conversations", Icons.message);
  static const voiceAssistant = MenuItem("Voice Assistant", Icons.mic);
  static const storage = MenuItem("Health Records", Icons.medical_information);
  static const onboarding = MenuItem("Onboarding", Icons.medical_information);
  static const newsHome = MenuItem("News", Icons.newspaper);
  static const newsDetail = MenuItem("News Detail", Icons.newspaper);
  static const imageAnalysisDetail =
      MenuItem("Image Analysis Detail", Icons.camera_alt);
  static const imageComparison = MenuItem("Image Comparison", Icons.image);
  static const imageComparison2 = MenuItem("Image Comparison 2", Icons.image);
  static const familyMembers = MenuItem("Family Members", Icons.person);
  static const iWellStore = MenuItem("iWellStore", Icons.shopping_bag);
  static const cart = MenuItem("Cart", Icons.shopping_bag);
  static const shipping = MenuItem("Shipping", Icons.shopping_bag);
  static const healthRecords2 =
      MenuItem("Health Records", Icons.medical_information);
  static const directory = MenuItem("Directory", Icons.medical_information);
  static const aiHealthRecommendations =
      MenuItem("AI Recommendations", Icons.list);
  static const worldHealthOpinions =
      MenuItem("World Health Opinions", Icons.list);
  static const directoryHealthRecords =
      MenuItem("Directory Records", Icons.medical_information);
  static const paymentTerms = MenuItem("Payment Terms", Icons.money);

  // sidebar items of actual menu items
  static const all = <MenuItem>[
    dashboard2,
    aiHealthRecommendations,
    worldHealthOpinions,
    // dashboard,
    // symptoms,
    // healthMetrics,
    // scoreDetail,
    medicineAnalysis,
    // medicineDetail,
    nutritionCalendar,
    // symptomDetail,
    // nutritionHistory,
    // scanningScreen,
    // browseSymptoms,
    // medicationHistory,
    // stressManagement,
    // vitalHistory,
    // labResults,
    mealInput,
    // medicalInsights,
    // medichart,
    // aiChat,
    wellnessAssistant,
    convos,
    voiceAssistant,
    // storage,
    // onboarding,
    newsHome,
    familyMembers,
    // newsDetail,
    imageAnalysisDetail,
    imageComparison,
    imageComparison2,
    iWellStore,
    cart,
    shipping,
    healthRecords2,
    directory,
    verifyOtp,
    paymentTerms,
    profile,
    logout,
  ];
}

// Convert MenuScreen to a StatefulWidget so we can handle dynamic data
class MenuScreen extends StatefulWidget {
  final MenuItem currentItem;
  final ValueChanged<MenuItem> onSelectedItem;

  const MenuScreen({
    super.key,
    required this.onSelectedItem,
    required this.currentItem,
  });

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  // here i want to give dropdown for member selection,
  // so call api and fill up the dropdown for selection of member here,
  // and in start give an option to select none that will erase the prefs like the screen
  // and also, in last option of dropdown give an option to "Add New Member" with a click event
  // (instead of "Manage Family Members")

  List<dynamic> familyMembers = []; // fetched from API
  String? selectedMemberId; // stored in SharedPreferences

  bool isLoadingMembers = false; // show progress indicator while fetching
  Map<dynamic, dynamic> user = {};

  @override
  void initState() {
    super.initState();
    getSharedPrefsData().then((_) {
      _loadSelectedMember();
      _fetchFamilyMembers();
    });
  }

  Future<void> getSharedPrefsData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    user = jsonDecode(prefs.getString('user') ?? "[]");
  }

  // Load which member is currently selected from prefs
  Future<void> _loadSelectedMember() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedMemberId = prefs.getString('member_id');
    });
  }

  // Call API to get the family members
  Future<void> _fetchFamilyMembers() async {
    setState(() {
      isLoadingMembers = true;
    });

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(APIEndpoints.familyMember),
      onSuccess: (responseBody) {
        setState(() {
          familyMembers = responseBody['data'] ?? [];
          isLoadingMembers = false;
        });
      },
      onError: (error) {
        setState(() {
          isLoadingMembers = false;
        });
      },
      showSuccessToast: false,
    );
  }

  // Save the selected member in prefs
  Future<void> _saveSelectedMember(String memberId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('dashboard_data');
    await prefs.setString('member_id', memberId);
    setState(() {
      selectedMemberId = memberId;
    });
  }

  // Clear the selected member from prefs
  Future<void> _clearSelectedMember() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('dashboard_data');
    await prefs.remove('member_id');
    setState(() {
      selectedMemberId = null;
    });
  }

  // Create a new family member (similar to the FamilyMembersPage flow)
  Future<void> _createNewFamilyMember(String name) async {
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString("user");
    final userId = (userString != null) ? jsonDecode(userString)["_id"] : "";

    final payload = {
      "user": userId,
      "name": name,
    };

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.post(APIEndpoints.familyMember, payload),
      onSuccess: (responseBody) async {
        log(jsonEncode(responseBody));
        // After adding a new member, simply re-fetch from API
        _fetchFamilyMembers();
      },
      onError: (error) {},
    );
  }

  // Show a dialog to add a new member from the menu screen
  Future<void> _showAddMemberDialog() async {
    final TextEditingController nameController = TextEditingController();
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Member'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty) {
                  await _createNewFamilyMember(nameController.text);
                }
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  // Build the dropdown list:
  // 1) "Select None"
  // 2) one item per fetched family member
  // 3) "Add New Member" (instead of Manage Family Members)
  List<DropdownMenuItem<String>> _buildDropdownItems() {
    final List<DropdownMenuItem<String>> items = [];

    // 1) "Select None"
    items.add(
      DropdownMenuItem<String>(
        value: "none",
        child: Text('${user['firstName']} (User)'),
      ),
    );

    // 2) All members from API
    for (final member in familyMembers) {
      final id = member['_id'] ?? '';
      final name = member['name'] ?? 'No Name';
      items.add(
        DropdownMenuItem<String>(
          value: id,
          child: Text(name),
        ),
      );
    }

    // 3) "Add New Member"
    items.add(
      const DropdownMenuItem<String>(
        value: "add_new",
        child: Text("Add New Member"),
      ),
    );

    return items;
  }

  // Handle new dropdown selection
  Future<void> _onDropdownChanged(String? newValue) async {
    if (newValue == null) return;

    switch (newValue) {
      case "none":
        await _clearSelectedMember();
        break;
      case "add_new":
        await _showAddMemberDialog();
        break;
      default:
        // A specific member ID
        await _saveSelectedMember(newValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldMessenger(
      child: Builder(
        builder: (context) {
          return Theme(
            data: ThemeData.dark(),
            child: Scaffold(
              backgroundColor: Theme.of(context).primaryColor,
              body: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const SizedBox(height: 16), // Add some padding at the top

                      // in the start, show the dropdown for member selection
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: isLoadingMembers
                            ? const Center(child: CircularProgressIndicator())
                            : DropdownButton<String>(
                                isExpanded: true,
                                value: selectedMemberId == null
                                    ? "none"
                                    : selectedMemberId,
                                items: _buildDropdownItems(),
                                onChanged: _onDropdownChanged,
                                dropdownColor: Colors.grey[800],
                                style: const TextStyle(color: Colors.white),
                                iconEnabledColor: Colors.white,
                              ),
                      ),

                      const SizedBox(height: 16),

                      // Build your existing menu items
                      ...MenuItems.all.map(buildMenuItem).toList(),

                      const SizedBox(
                          height: 16), // Add some padding at the bottom
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Build a single ListTile for each MenuItem
  Widget buildMenuItem(MenuItem item) {
    return ListTileTheme(
      selectedColor: Colors.white,
      textColor: Colors.white,
      iconColor: Colors.white,
      child: ListTile(
        selected: widget.currentItem == item,
        selectedTileColor: Colors.black26,
        minLeadingWidth: 20,
        leading: Icon(item.icon),
        title: Text(item.title),
        onTap: () {
          widget.onSelectedItem(item);
        },
      ),
    );
  }
}
