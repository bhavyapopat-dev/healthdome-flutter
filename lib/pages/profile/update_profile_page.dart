import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';

/// Main entry point
void main() {
  runApp(const MaterialApp(
    home: UpdateProfilePage(),
  ));
}

class UpdateProfilePage extends StatefulWidget {
  const UpdateProfilePage({Key? key}) : super(key: key);

  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePageState();
}

class _UpdateProfilePageState extends State<UpdateProfilePage>
    with SingleTickerProviderStateMixin {
  // All form data is stored in a single Map.
  Map<String, dynamic> formData = {
    'personal': {
      'gender': '',
      'bloodGroup': '',
      'maritalStatus': '',
      'height': '',
      'weight': '',
      'emergencyContact': '',
    },
    'medical': {
      'allergies': <String>[],
      'medications': {
        'currentMedications': <String>[],
        'pastMedications': <String>[],
      },
      'chronicDiseases': <String>[],
      'injuries': <String>[],
      'surgeries': <String>[],
    },
    'lifestyle': {
      'smokingHabit': '',
      'alcoholConsumption': '',
      'activityLevel': '',
      'foodPreference': '',
      'occupation': '',
    },
  };

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // Initialize the TabController for 3 tabs: Personal, Medical, Lifestyle
    _tabController = TabController(length: 3, vsync: this);

    // Potentially fetch data here and set formData...
    fetchProfileData();
  }

  Future<void> fetchProfileData() async {
    String endpoint =
        await getFamilyMemberEndpoint(APIEndpoints.detailedHealthProfile);
    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(endpoint),
      onSuccess: (responseBody) {
        final personal = responseBody['personal'] ?? {};
        final medical = responseBody['medical'] ?? {};
        final lifestyle = responseBody['lifestyle'] ?? {};

        setState(() {
          // --- Personal ---
          formData['personal']['gender'] = personal['gender'] ?? '';
          formData['personal']['bloodGroup'] = personal['bloodGroup'] ?? '';
          formData['personal']['maritalStatus'] =
              personal['maritalStatus'] ?? '';
          formData['personal']['height'] = personal['height']?.toString() ?? '';
          formData['personal']['weight'] = personal['weight']?.toString() ?? '';
          formData['personal']['emergencyContact'] =
              personal['emergencyContact'] ?? '';

          // --- Medical ---
          formData['medical']['allergies'] = (medical['allergies'] as List?)
                  ?.map((e) => e.toString())
                  .toList() ??
              [];

          // If your API nests meds under `medical.medications`,
          // you can access them like this:
          final medications = medical['medications'] ?? {};
          formData['medical']['medications']['currentMedications'] =
              (medications['currentMedications'] as List?)
                      ?.map((e) => e.toString())
                      .toList() ??
                  [];
          formData['medical']['medications']['pastMedications'] =
              (medications['pastMedications'] as List?)
                      ?.map((e) => e.toString())
                      .toList() ??
                  [];

          formData['medical']['chronicDiseases'] =
              (medical['chronicDiseases'] as List?)
                      ?.map((e) => e.toString())
                      .toList() ??
                  [];
          formData['medical']['injuries'] = (medical['injuries'] as List?)
                  ?.map((e) => e.toString())
                  .toList() ??
              [];
          formData['medical']['surgeries'] = (medical['surgeries'] as List?)
                  ?.map((e) => e.toString())
                  .toList() ??
              [];

          // --- Lifestyle ---
          formData['lifestyle']['smokingHabit'] =
              lifestyle['smokingHabit'] ?? '';
          formData['lifestyle']['alcoholConsumption'] =
              lifestyle['alcoholConsumption'] ?? '';
          formData['lifestyle']['activityLevel'] =
              lifestyle['activityLevel'] ?? '';
          formData['lifestyle']['foodPreference'] =
              lifestyle['foodPreference'] ?? '';
          formData['lifestyle']['occupation'] = lifestyle['occupation'] ?? '';
        });
      },
    );
  }

  Future<void> updateProfileData() async {
    String endpoint =
        await getFamilyMemberEndpoint(APIEndpoints.updateHealthProfile);
    await APIClient.handleApiCall(
        context: context, apiCall: () => APIClient.post(endpoint, formData));
  }

  // ---------------------- Change Handlers ----------------------
  void handlePersonalChange(String fieldName, String value) {
    setState(() {
      formData['personal'][fieldName] = value;
    });
  }

  void handleMedicalListChange(String fieldName, List<String> newValues) {
    setState(() {
      formData['medical'][fieldName] = newValues;
    });
  }

  void handleLifestyleChange(String fieldName, String value) {
    setState(() {
      formData['lifestyle'][fieldName] = value;
    });
  }

  // ---------------------- Submit/Save ----------------------
  void handleSave() {
    // In a real app, you'd send formData to your server here.
    debugPrint('Saved formData: $formData');
    // ScaffoldMessenger.of(context).showSnackBar(
    //   const SnackBar(content: Text('Profile saved!')),
    // );
    updateProfileData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ---------------------- Custom AppBar ----------------------
      appBar: PreferredSize(
        preferredSize: const Size(double.maxFinite, 100),
        child: ClipRRect(
          // Rounds only the bottom corners of the AppBar
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          child: AppBar(
            backgroundColor: Theme.of(context).primaryColor,
            title: const Text(
              'Health Profile',
              style: TextStyle(color: Colors.white),
            ),
            // Ensures icon colors are white if using leading/back icons
            iconTheme: const IconThemeData(color: Colors.white),
            // If you have actions, their color can be set similarly
            actionsIconTheme: const IconThemeData(color: Colors.white),
            bottom: TabBar(
              controller: _tabController,
              labelColor: Colors.white,
              dividerColor: Colors.transparent,
              unselectedLabelColor: Colors.white70,
              tabs: const [
                Tab(text: 'Personal'),
                Tab(text: 'Medical'),
                Tab(text: 'Lifestyle'),
              ],
            ),
          ),
        ),
      ),

      // ---------------------- Body (Tabbed Content) ----------------------
      body: TabBarView(
        controller: _tabController,
        children: [
          // Personal Tab
          PersonalTab(
            formData: formData['personal'],
            onChange: handlePersonalChange,
          ),
          // Medical Tab
          MedicalTab(
            formData: formData['medical'],
            onListChange: handleMedicalListChange,
          ),
          // Lifestyle Tab
          LifestyleTab(
            formData: formData['lifestyle'],
            onChange: handleLifestyleChange,
          ),
        ],
      ),

      // ---------------------- Floating Action Button ----------------------
      floatingActionButton: FloatingActionButton(
        onPressed: handleSave,
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.save, color: Colors.white),
      ),
    );
  }
}

// -------------------------------------------------------------------------
// Personal Tab - Uses intl_phone_number_input for the Emergency Contact
// -------------------------------------------------------------------------
class PersonalTab extends StatelessWidget {
  final Map<String, dynamic> formData;
  final Function(String fieldName, String value) onChange;

  const PersonalTab({
    Key? key,
    required this.formData,
    required this.onChange,
  }) : super(key: key);

  OutlineInputBorder _borderStyle() {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey.shade400,
        width: 1.0,
      ),
      borderRadius: BorderRadius.circular(4),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Gender (Radio Buttons)
        const Text('Gender', style: TextStyle(fontWeight: FontWeight.bold)),
        Row(
          children: [
            Radio<String>(
              value: 'Male',
              groupValue: formData['gender'],
              onChanged: (val) => onChange('gender', val ?? ''),
            ),
            const Text('Male'),
            Radio<String>(
              value: 'Female',
              groupValue: formData['gender'],
              onChanged: (val) => onChange('gender', val ?? ''),
            ),
            const Text('Female'),
            Radio<String>(
              value: 'Other',
              groupValue: formData['gender'],
              onChanged: (val) => onChange('gender', val ?? ''),
            ),
            const Text('Other'),
          ],
        ),
        const SizedBox(height: 16),

        // Blood Group (Dropdown)
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Blood Group',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
          value: (formData['bloodGroup'] as String).isNotEmpty
              ? formData['bloodGroup']
              : null,
          items: const [
            DropdownMenuItem(value: 'A+', child: Text('A+')),
            DropdownMenuItem(value: 'A-', child: Text('A-')),
            DropdownMenuItem(value: 'B+', child: Text('B+')),
            DropdownMenuItem(value: 'B-', child: Text('B-')),
            DropdownMenuItem(value: 'AB+', child: Text('AB+')),
            DropdownMenuItem(value: 'AB-', child: Text('AB-')),
            DropdownMenuItem(value: 'O+', child: Text('O+')),
            DropdownMenuItem(value: 'O-', child: Text('O-')),
          ],
          onChanged: (val) => onChange('bloodGroup', val ?? ''),
        ),
        const SizedBox(height: 16),

        // Marital Status (Dropdown)
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Marital Status',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
          value: (formData['maritalStatus'] as String).isNotEmpty
              ? formData['maritalStatus']
              : null,
          items: const [
            DropdownMenuItem(value: 'Single', child: Text('Single')),
            DropdownMenuItem(value: 'Married', child: Text('Married')),
            DropdownMenuItem(value: 'Divorced', child: Text('Divorced')),
            DropdownMenuItem(value: 'Widowed', child: Text('Widowed')),
          ],
          onChanged: (val) => onChange('maritalStatus', val ?? ''),
        ),
        const SizedBox(height: 16),

        // Height
        TextFormField(
          decoration: InputDecoration(
            labelText: 'Height',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
          initialValue: formData['height'],
          onChanged: (val) => onChange('height', val),
        ),
        const SizedBox(height: 16),

        // Weight
        TextFormField(
          decoration: InputDecoration(
            labelText: 'Weight',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
          initialValue: formData['weight'],
          onChanged: (val) => onChange('weight', val),
        ),
        const SizedBox(height: 16),

        // Emergency Contact with intl_phone_number_input
        const Text(
          'Emergency Contact',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        InternationalPhoneNumberInput(
          onInputChanged: (PhoneNumber number) {
            onChange('emergencyContact', number.phoneNumber ?? '');
          },
          initialValue: PhoneNumber(
            isoCode: 'IN',
            phoneNumber: formData['emergencyContact'],
          ),
          selectorConfig: const SelectorConfig(
            selectorType: PhoneInputSelectorType.DROPDOWN,
          ),
          textFieldController: TextEditingController(
            text: formData['emergencyContact'],
          ),
          formatInput: true,
          maxLength: 15,
          keyboardType: const TextInputType.numberWithOptions(
            signed: true,
            decimal: false,
          ),
          onSaved: (PhoneNumber number) {
            onChange('emergencyContact', number.phoneNumber ?? '');
          },
          inputDecoration: InputDecoration(
            labelText: 'Emergency Contact',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
        ),
      ],
    );
  }
}

// -------------------------------------------------------------------
// Medical Tab
// -------------------------------------------------------------------
class MedicalTab extends StatelessWidget {
  final Map<String, dynamic> formData;
  final Function(String fieldName, List<String>) onListChange;

  const MedicalTab({
    Key? key,
    required this.formData,
    required this.onListChange,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        DynamicField(
          label: 'Allergies',
          values: List<String>.from(formData['allergies']),
          onChanged: (updatedList) => onListChange('allergies', updatedList),
        ),
        DynamicField(
          label: 'Current Medications',
          values:
              List<String>.from(formData['medications']['currentMedications']),
          onChanged: (updatedList) =>
              onListChange('currentMedications', updatedList),
        ),
        DynamicField(
          label: 'Past Medications',
          values: List<String>.from(formData['medications']['pastMedications']),
          onChanged: (updatedList) =>
              onListChange('pastMedications', updatedList),
        ),
        DynamicField(
          label: 'Chronic Diseases',
          values: List<String>.from(formData['chronicDiseases']),
          onChanged: (updatedList) =>
              onListChange('chronicDiseases', updatedList),
        ),
        DynamicField(
          label: 'Injuries',
          values: List<String>.from(formData['injuries']),
          onChanged: (updatedList) => onListChange('injuries', updatedList),
        ),
        DynamicField(
          label: 'Surgeries',
          values: List<String>.from(formData['surgeries']),
          onChanged: (updatedList) => onListChange('surgeries', updatedList),
        ),
      ],
    );
  }
}

// -------------------------------------------------------------------
// Lifestyle Tab
// -------------------------------------------------------------------
class LifestyleTab extends StatelessWidget {
  final Map<String, dynamic> formData;
  final Function(String fieldName, String value) onChange;

  const LifestyleTab({
    Key? key,
    required this.formData,
    required this.onChange,
  }) : super(key: key);

  OutlineInputBorder _borderStyle() {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey.shade400,
        width: 1.0,
      ),
      borderRadius: BorderRadius.circular(4),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Smoking Habit
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Smoking Habit',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
          value: (formData['smokingHabit'] as String).isNotEmpty
              ? formData['smokingHabit']
              : null,
          items: const [
            DropdownMenuItem(
              value: "I don't smoke",
              child: Text("Never"),
            ),
            DropdownMenuItem(
              value: "I used to, but I've quit",
              child: Text("I used to, but I've quit"),
            ),
            DropdownMenuItem(value: "1-2/day", child: Text("1-2/day")),
            DropdownMenuItem(value: "3-5/day", child: Text("3-5/day")),
            DropdownMenuItem(value: "5-10/day", child: Text("5-10/day")),
            DropdownMenuItem(value: ">10/day", child: Text(">10/day")),
          ],
          onChanged: (val) => onChange('smokingHabit', val ?? ''),
        ),
        const SizedBox(height: 16),

        // Alcohol Consumption
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Alcohol Consumption',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
          value: (formData['alcoholConsumption'] as String).isNotEmpty
              ? formData['alcoholConsumption']
              : null,
          items: const [
            DropdownMenuItem(value: "Non-drinker", child: Text("Non-drinker")),
            DropdownMenuItem(value: "Rare", child: Text("Rare")),
            DropdownMenuItem(value: "Social", child: Text("Social")),
            DropdownMenuItem(value: "Regular", child: Text("Regular")),
            DropdownMenuItem(value: "Heavy", child: Text("Heavy")),
          ],
          onChanged: (val) => onChange('alcoholConsumption', val ?? ''),
        ),
        const SizedBox(height: 16),

        // Activity Level
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Activity Level',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
          value: (formData['activityLevel'] as String).isNotEmpty
              ? formData['activityLevel']
              : null,
          items: const [
            DropdownMenuItem(
              value: "Sedentary (low)",
              child: Text("Sedentary (low)"),
            ),
            DropdownMenuItem(
              value: "Moderately active (normal)",
              child: Text("Moderately active (normal)"),
            ),
            DropdownMenuItem(
              value: "Active (high)",
              child: Text("Active (high)"),
            ),
            DropdownMenuItem(
              value: "Athletic (very high)",
              child: Text("Athletic (very high)"),
            ),
          ],
          onChanged: (val) => onChange('activityLevel', val ?? ''),
        ),
        const SizedBox(height: 16),

        // Food Preference
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: 'Food Preference',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
          value: (formData['foodPreference'] as String).isNotEmpty
              ? formData['foodPreference']
              : null,
          items: const [
            DropdownMenuItem(value: "Vegetarian", child: Text("Vegetarian")),
            DropdownMenuItem(
              value: "Non-Vegetarian",
              child: Text("Non-Vegetarian"),
            ),
            DropdownMenuItem(
              value: "Eggetarian",
              child: Text("Eggetarian"),
            ),
            DropdownMenuItem(value: "Vegan", child: Text("Vegan")),
          ],
          onChanged: (val) => onChange('foodPreference', val ?? ''),
        ),
        const SizedBox(height: 16),

        // Occupation
        TextFormField(
          decoration: InputDecoration(
            labelText: 'Occupation',
            border: _borderStyle(),
            enabledBorder: _borderStyle(),
            focusedBorder: _borderStyle(),
          ),
          initialValue: formData['occupation'],
          onChanged: (val) => onChange('occupation', val),
        ),
      ],
    );
  }
}

// -------------------------------------------------------------------
// DynamicField Widget (equivalent to React "DynamicField")
// -------------------------------------------------------------------
class DynamicField extends StatefulWidget {
  final String label;
  final List<String> values;
  final Function(List<String>) onChanged;

  const DynamicField({
    Key? key,
    required this.label,
    required this.values,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<DynamicField> createState() => _DynamicFieldState();
}

class _DynamicFieldState extends State<DynamicField> {
  late List<String> localValues;

  @override
  void initState() {
    super.initState();
    // Make a local copy to avoid mutating directly.
    localValues = List<String>.from(widget.values);
  }

  void _addField() {
    setState(() {
      localValues.add('');
    });
    widget.onChanged(localValues);
  }

  void _removeField(int index) {
    setState(() {
      localValues.removeAt(index);
    });
    widget.onChanged(localValues);
  }

  void _onTextChanged(int index, String text) {
    setState(() {
      localValues[index] = text;
    });
    widget.onChanged(localValues);
  }

  OutlineInputBorder _borderStyle() {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey.shade400,
        width: 1.0,
      ),
      borderRadius: BorderRadius.circular(4),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label and "Add" button
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextButton.icon(
              onPressed: _addField,
              icon: const Icon(Icons.add_circle),
              label: const Text('Add'),
            ),
          ],
        ),
        // Render each dynamic text field
        for (int i = 0; i < localValues.length; i++)
          Column(children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: '${widget.label} ${i + 1}',
                      border: _borderStyle(),
                      enabledBorder: _borderStyle(),
                      focusedBorder: _borderStyle(),
                    ),
                    initialValue: localValues[i],
                    onChanged: (val) => _onTextChanged(i, val),
                  ),
                ),
                IconButton(
                  onPressed: () => _removeField(i),
                  icon: const Icon(Icons.remove_circle, color: Colors.red),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ]),
        const SizedBox(height: 16),
      ],
    );
  }
}
