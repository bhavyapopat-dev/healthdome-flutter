import 'package:flutter/material.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class MealTypeInput extends StatefulWidget {
  const MealTypeInput({Key? key}) : super(key: key);

  @override
  _MealTypeInputState createState() => _MealTypeInputState();
}

class _MealTypeInputState extends State<MealTypeInput> {
  final List<String> _mealTypes = [
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snack',
    'Other',
  ];

  /// Holds the currently selected meal type.
  /// You can change the default to any of the items in `_mealTypes`.
  String _selectedMealType = 'Breakfast';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          // Meal icon
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              shape: BoxShape.circle,
            ),
            child: const CustomImageView(
              imagePath: 'assets/svg/meal.svg',
              width: 20,
              height: 20,
            ),
          ),

          const SizedBox(width: 12),

          // "Meal type" label
          const Expanded(
            child: Text(
              'Meal type',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                fontFamily: 'General Sans',
              ),
            ),
          ),

          // Dropdown container
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F6F9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                // Currently selected value
                value: _selectedMealType,

                // Custom icon (instead of default arrow)
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const CustomImageView(
                    imagePath: 'assets/svg/dropdown_icon.svg',
                    width: 16,
                    height: 16,
                  ),
                ),

                // Style for dropdown text
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'General Sans',
                  color: Colors.black,
                ),

                onChanged: (String? newValue) {
                  setState(() {
                    _selectedMealType = newValue!;
                  });
                },

                // Populate dropdown menu items
                items: _mealTypes.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
