import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/utils/constants.dart';

/// --------------------------------------------------------------------------
/// CustomImageView
/// --------------------------------------------------------------------------
class CustomImageView extends StatelessWidget {
  final String imagePath;
  final double? width;
  final double? height;
  final BoxFit? fit;

  const CustomImageView({
    Key? key,
    required this.imagePath,
    this.width,
    this.height,
    this.fit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // If the path ends with .svg, load using SvgPicture; otherwise, use Image.asset
    if (imagePath.toLowerCase().endsWith('.svg')) {
      return SvgPicture.asset(
        imagePath,
        width: width,
        height: height,
        fit: fit ?? BoxFit.contain,
      );
    } else {
      return Image.asset(
        imagePath,
        width: width,
        height: height,
        fit: fit ?? BoxFit.contain,
      );
    }
  }
}

/// --------------------------------------------------------------------------
/// MAIN SCREEN: MealInputScreen
/// --------------------------------------------------------------------------
class MealInputScreen extends StatefulWidget {
  const MealInputScreen({Key? key}) : super(key: key);

  @override
  State<MealInputScreen> createState() => _MealInputScreenState();
}

class _MealInputScreenState extends State<MealInputScreen> {
  // GlobalKeys to access child widget states
  final GlobalKey<MealDateSelectorState> _mealDateSelectorKey =
      GlobalKey<MealDateSelectorState>();
  final GlobalKey<MealTimePickerState> _mealTimePickerKey =
      GlobalKey<MealTimePickerState>();
  final GlobalKey<MealTypeInputState> _mealTypeInputKey =
      GlobalKey<MealTypeInputState>();
  final GlobalKey<SliderCardState> _sliderCardKey =
      GlobalKey<SliderCardState>();

  // Controllers for the text fields
  final TextEditingController _foodItemController =
      TextEditingController(text: 'Oatmeal');
  final TextEditingController _proteinController =
      TextEditingController(text: '10');
  final TextEditingController _fatController = TextEditingController(text: '5');
  final TextEditingController _fiberController =
      TextEditingController(text: '4');

  /// NEW: Track loading state
  bool _isLoading = false;

  @override
  void dispose() {
    _foodItemController.dispose();
    _proteinController.dispose();
    _fatController.dispose();
    _fiberController.dispose();
    super.dispose();
  }

  /// Called when the user taps the "Save" button
  Future<void> _onSaveMeal() async {
    setState(() {
      _isLoading = true;
    });

    // 1. Get date from MealDateSelector
    final selectedDate =
        _mealDateSelectorKey.currentState?.selectedDate ?? DateTime.now();

    // 2. Get time from MealTimePicker
    final selectedTime = _mealTimePickerKey.currentState?.getSelectedTime() ??
        const TimeOfDay(hour: 8, minute: 0);

    // Combine date + time
    final combinedDateTime = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      selectedTime.hour,
      selectedTime.minute,
    );

    // 3. Get mealType from MealTypeInput
    final mealType =
        _mealTypeInputKey.currentState?.selectedMealType ?? 'Other';

    // 4. Get carbs from SliderCard
    final carbsValue = _sliderCardKey.currentState?.currentValue.toInt() ?? 0;

    // 5. Get text fields: foodItem, protein, fat, fiber
    final foodItem = _foodItemController.text;
    final protein = int.tryParse(_proteinController.text) ?? 0;
    final fat = int.tryParse(_fatController.text) ?? 0;
    final fiber = int.tryParse(_fiberController.text) ?? 0;

    // 6. Construct the map
    final mealData = {
      "date": combinedDateTime.toUtc().toIso8601String(),
      "mealType": mealType,
      "foodItem": foodItem,
      "protein": protein,
      "carbs": carbsValue,
      "fat": fat,
      "fiber": fiber,
    };

    // Do whatever you want with mealData:
    // e.g. send to backend, store in DB, etc.
    debugPrint('Meal Data: $mealData');

    String endpoint =
        await getFamilyMemberEndpoint(APIEndpoints.routineDietAdd);

    await APIClient.handleApiCall(
        context: context,
        apiCall: () => APIClient.post(endpoint, mealData),
        onSuccess: (responseBody) {
          setState(() {
            _isLoading = false;
          });
        },
        onError: (error) {
          setState(() {
            _isLoading = false;
          });
        });

    // Simulate a 5 second delay
    // Future.delayed(const Duration(seconds: 5), () {
    //   setState(() {
    //     _isLoading = false;
    //   });
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 24),
                // Container for date/time + meal type
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(38),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          children: [
                            MealDateSelector(key: _mealDateSelectorKey),
                            const SizedBox(height: 16),
                            MealTimePicker(key: _mealTimePickerKey),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      MealTypeInput(key: _mealTypeInputKey),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Container for nutrient inputs
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    children: [
                      _buildNutrientInputs(),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildActionButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// ------------------------------------------------------------
  /// UI BUILDERS
  /// ------------------------------------------------------------
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xFFF3F4F6),
              ),
              child: Center(
                child: CustomImageView(
                  imagePath: 'assets/svg/left_chevron.svg',
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(width: 16),
            const Text(
              'Add Calories consumed',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
                fontFamily: 'General Sans',
              ),
            ),
          ],
        ),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xFFF3F4F6),
          ),
          child: IconButton(
            icon: const Icon(Icons.more_vert_outlined),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildNutrientInputs() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: NutrientInputCard(
                title: 'Food Item',
                icon: 'assets/images/cal food.png',
                unit: '',
                controller: _foodItemController,
                isNumber: false,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: NutrientInputCard(
                title: 'Protein',
                icon: 'assets/images/cal cal.png',
                unit: 'g',
                controller: _proteinController,
                isNumber: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Carbs slider
        SliderCard(key: _sliderCardKey),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: NutrientInputCard(
                title: 'Fat',
                icon: 'assets/images/cal protein.png',
                unit: 'g',
                controller: _fatController,
                isNumber: true,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: NutrientInputCard(
                title: 'Fiber',
                icon: 'assets/images/cal sugar.png',
                unit: 'g',
                controller: _fiberController,
                isNumber: true,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: _isLoading ? null : _onSaveMeal,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 20),
              backgroundColor: primaryAppColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: _isLoading
                ? SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.grey.shade800,
                      strokeWidth: 3,
                    ),
                  )
                : const Text('Save'),
          ),
        ),
      ],
    );
  }
}

/// --------------------------------------------------------------------------
/// MealDateSelector
/// --------------------------------------------------------------------------
class MealDateSelector extends StatefulWidget {
  const MealDateSelector({Key? key}) : super(key: key);

  @override
  MealDateSelectorState createState() => MealDateSelectorState();
}

class MealDateSelectorState extends State<MealDateSelector> {
  DateTime selectedDate = DateTime.now(); // initial

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        color: Colors.white,
        child: EasyInfiniteDateTimeLine(
          selectionMode: const SelectionMode.autoCenter(),
          firstDate: DateTime(1970),
          focusDate: selectedDate,
          lastDate: DateTime(2100),
          onDateChange: (newDate) {
            setState(() {
              selectedDate = newDate;
            });
          },
          dayProps: const EasyDayProps(
            width: 55.0,
            height: 110.0,
          ),
          itemBuilder: (
            BuildContext context,
            DateTime date,
            bool isSelected,
            VoidCallback onTap,
          ) {
            return InkResponse(
              splashFactory: NoSplash.splashFactory,
              onTap: onTap,
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? Theme.of(context).primaryColor.withOpacity(0.6)
                      : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(50),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 8),
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      EasyDateFormatter.shortDayName(date, "en_US"),
                      style: TextStyle(
                        fontFamily: 'Chakra Petch',
                        fontSize: 14,
                        letterSpacing: -0.03,
                        color:
                            isSelected ? Colors.white : const Color(0xFF4B5563),
                      ),
                    ),
                    Text(
                      date.day.toString(),
                      style: TextStyle(
                        fontFamily: 'Chakra Petch',
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.16,
                        color:
                            isSelected ? Colors.white : const Color(0xFF4B5563),
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// --------------------------------------------------------------------------
/// MealTimePicker
/// --------------------------------------------------------------------------
class MealTimePicker extends StatefulWidget {
  const MealTimePicker({
    Key? key,
    this.initialHour = 8,
    this.initialMinute = 1,
    this.isAm = false,
  }) : super(key: key);

  final int initialHour; // 1 to 12
  final int initialMinute; // 0 to 59
  final bool isAm; // AM or PM

  @override
  MealTimePickerState createState() => MealTimePickerState();
}

class MealTimePickerState extends State<MealTimePicker> {
  late int selectedHourIndex;
  late int selectedMinuteIndex;
  late int selectedAmPmIndex;

  late FixedExtentScrollController amPmController;
  late FixedExtentScrollController hourController;
  late FixedExtentScrollController minuteController;

  final List<String> amPmOptions = ['Am', 'Pm'];
  final List<String> hourOptions = List.generate(
    12,
    (index) => '${(index + 1).toString().padLeft(2, '0')} h', // 01h..12h
  );
  final List<String> minuteOptions = List.generate(
    60,
    (index) => '${index.toString().padLeft(2, '0')} m', // 00m..59m
  );

  @override
  void initState() {
    super.initState();
    // Convert the provided hour to index-based (0 => '1', 1 => '2', etc.)
    selectedHourIndex = widget.initialHour - 1;
    selectedMinuteIndex = widget.initialMinute;
    selectedAmPmIndex = widget.isAm ? 0 : 1;

    amPmController =
        FixedExtentScrollController(initialItem: selectedAmPmIndex);
    hourController =
        FixedExtentScrollController(initialItem: selectedHourIndex);
    minuteController =
        FixedExtentScrollController(initialItem: selectedMinuteIndex);
  }

  @override
  void dispose() {
    amPmController.dispose();
    hourController.dispose();
    minuteController.dispose();
    super.dispose();
  }

  /// Helper to get the chosen time as a TimeOfDay (24-hour)
  TimeOfDay getSelectedTime() {
    final hour12 = selectedHourIndex + 1; // because index=0 => hour=1
    final minute = selectedMinuteIndex;
    final isAm = (selectedAmPmIndex == 0);

    int hour24;
    if (isAm) {
      hour24 = (hour12 == 12) ? 0 : hour12; // 12 AM => 00
    } else {
      hour24 = (hour12 == 12) ? 12 : hour12 + 12; // 12 PM => 12
    }

    return TimeOfDay(hour: hour24, minute: minute);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // AM/PM
          Expanded(
            child: _buildTimeColumn(
              amPmOptions,
              selectedAmPmIndex,
              amPmController,
              (index) {
                setState(() {
                  selectedAmPmIndex = index;
                });
              },
            ),
          ),
          const SizedBox(width: 8),
          // Hour
          Expanded(
            child: _buildTimeColumn(
              hourOptions,
              selectedHourIndex,
              hourController,
              (index) {
                setState(() {
                  selectedHourIndex = index;
                });
              },
            ),
          ),
          const SizedBox(width: 8),
          // Minute
          Expanded(
            child: _buildTimeColumn(
              minuteOptions,
              selectedMinuteIndex,
              minuteController,
              (index) {
                setState(() {
                  selectedMinuteIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeColumn(
    List<String> items,
    int selectedIndex,
    FixedExtentScrollController controller,
    Function(int) onSelectedItemChanged,
  ) {
    return Container(
      height: 150, // define a fixed height
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: ListWheelScrollView.useDelegate(
        controller: controller,
        itemExtent: 40,
        perspective: 0.005,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: onSelectedItemChanged,
        childDelegate: ListWheelChildBuilderDelegate(
          builder: (context, index) {
            final isSelected = (index == selectedIndex);
            return Center(
              child: Text(
                items[index],
                style: TextStyle(
                  color: isSelected
                      ? const Color(0xFF1B1A1F)
                      : const Color(0xFF737B98).withOpacity(0.6),
                  fontSize: isSelected ? 22 : 15,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'General Sans',
                ),
              ),
            );
          },
          childCount: items.length,
        ),
      ),
    );
  }
}

/// --------------------------------------------------------------------------
/// MealTypeInput
/// --------------------------------------------------------------------------
class MealTypeInput extends StatefulWidget {
  const MealTypeInput({Key? key}) : super(key: key);

  @override
  MealTypeInputState createState() => MealTypeInputState();
}

class MealTypeInputState extends State<MealTypeInput> {
  final List<String> _mealTypes = [
    'Breakfast',
    'Lunch',
    'Dinner',
    'Snack',
    'Other',
  ];

  String selectedMealType = 'Breakfast';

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
          // Dropdown
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F6F9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedMealType,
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
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'General Sans',
                  color: Colors.black,
                ),
                onChanged: (newValue) {
                  if (newValue != null) {
                    setState(() {
                      selectedMealType = newValue;
                    });
                  }
                },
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

/// --------------------------------------------------------------------------
/// NutrientInputCard (for Food Item, Protein, Fat, Fiber, etc.)
/// --------------------------------------------------------------------------
class NutrientInputCard extends StatelessWidget {
  final String title;
  final String unit;
  final String icon;
  final TextEditingController controller;
  final bool isNumber;

  const NutrientInputCard({
    Key? key,
    required this.title,
    required this.unit,
    required this.icon,
    required this.controller,
    this.isNumber = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row with icon + title
          Row(
            children: [
              CustomImageView(
                imagePath: icon,
                width: 38,
                height: 38,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'General Sans',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // TextField container
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFF7F6F9)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                // Editable TextField
                Expanded(
                  child: TextField(
                    controller: controller,
                    keyboardType:
                        isNumber ? TextInputType.number : TextInputType.text,
                    // If you want to restrict strictly to digits, uncomment:
                    // inputFormatters: isNumber
                    //     ? [FilteringTextInputFormatter.digitsOnly]
                    //     : [],
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: TextStyle(
                      fontSize: unit.isEmpty ? 19 : 20,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.54,
                      fontFamily: 'General Sans',
                    ),
                  ),
                ),
                // Display unit (e.g. 'g') if any
                if (unit.isNotEmpty) ...[
                  const SizedBox(width: 4),
                  Text(
                    unit,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF7D7C81),
                      fontFamily: 'General Sans',
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// --------------------------------------------------------------------------
/// SliderCard (for "Total Carbohydrates")
/// --------------------------------------------------------------------------
class SliderCard extends StatefulWidget {
  const SliderCard({Key? key}) : super(key: key);

  @override
  SliderCardState createState() => SliderCardState();
}

class SliderCardState extends State<SliderCard> {
  double currentValue = 100;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          // Title row + Save icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4F120),
                        borderRadius: BorderRadius.circular(500),
                      ),
                      child: Center(
                        child: CustomImageView(
                          imagePath: 'assets/svg/leaf.svg',
                          width: 16,
                          height: 16,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Total carbohydrates',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'General Sans',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFD4F120),
                  borderRadius: BorderRadius.circular(500),
                ),
                child: Center(
                  child: CustomImageView(
                    imagePath: 'assets/svg/Save.svg',
                    width: 16,
                    height: 16,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
          // Slider area
          Container(
            margin: const EdgeInsets.only(top: 24),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F6F9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                // Top row with label + value
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total carbohydrates',
                        style: TextStyle(
                          color: const Color(0xFF7D7C81),
                          fontSize: 13,
                          letterSpacing: -0.13,
                          fontFamily: 'General Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '${currentValue.toInt()}g',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'General Sans',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Slider
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: const Color(0xFFD4F120),
                    inactiveTrackColor: Colors.grey[300],
                    thumbColor: Colors.white,
                    overlayColor: const Color(0x29D4F120),
                    thumbShape:
                        const RoundSliderThumbShape(enabledThumbRadius: 12),
                    overlayShape:
                        const RoundSliderOverlayShape(overlayRadius: 24),
                  ),
                  child: Slider(
                    value: currentValue,
                    min: 0,
                    max: 1000,
                    onChanged: (value) {
                      setState(() {
                        currentValue = value;
                      });
                    },
                  ),
                ),
                // Min/Max row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        '0g',
                        style: TextStyle(
                          color: Color(0xFF737B98),
                          fontSize: 11,
                          fontFamily: 'General Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        '1000g',
                        style: TextStyle(
                          color: Color(0xFF737B98),
                          fontSize: 11,
                          fontFamily: 'General Sans',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
