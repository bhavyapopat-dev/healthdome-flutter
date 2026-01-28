import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:syncfusion_flutter_calendar/calendar.dart';

// Interceptor-based API calls (adjust paths as needed)
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';

// Just placeholders from your code; comment out if not needed
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/utils/constants.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class NutritionCalendarPage extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;

  const NutritionCalendarPage({
    Key? key,
    required this.setCurrentItem,
  }) : super(key: key);

  @override
  _NutritionCalendarPageState createState() => _NutritionCalendarPageState();
}

class _NutritionCalendarPageState extends State<NutritionCalendarPage> {
  // All appointments from the server
  List<Appointment> _appointments = [];

  // For selecting event type (Carbs, Protein, Macro)
  String _selectedEventType = 'Carbs';

  // Text controller for user input (value of Carbs, Protein, or Macro)
  final TextEditingController _valueController = TextEditingController();

  // Keep track of the last tapped date to detect "double tap on same date"
  DateTime? _lastSelectedDate;

  // Appointments for the currently selected date (shown in the list below the calendar)
  List<Appointment> _selectedAppointmentsForDay = [];

  var _groupedItemsCache = null;

  @override
  void initState() {
    super.initState();
    _fetchHistory(); // GET existing history on init
  }

  // ----------------------------------
  // 1) FETCH (GET) EXISTING HISTORY
  // ----------------------------------
  Future<void> _fetchHistory() async {
    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.get(APIEndpoints.nutritionHistory),
      onSuccess: (responseBody) {
        final decoded = responseBody;
        final List<dynamic> historyArray = decoded['history'] ?? [];

        // Convert items to Syncfusion Appointments
        final List<Appointment> loadedAppointments = [];

        for (var item in historyArray) {
          // Each item could have date, carbs, protein, macro
          final String? dateStr = item['date'];
          if (dateStr == null) continue;

          final DateTime date = DateTime.parse(dateStr);

          // If item has "carbs"
          if (item.containsKey('carbs')) {
            loadedAppointments.add(
              Appointment(
                startTime: date,
                endTime: date.add(const Duration(hours: 1)),
                subject: 'Carbs: ${item['carbs']}',
                color: const Color(0xFF1E64FA), // Blue
              ),
            );
          }

          // If item has "protein"
          if (item.containsKey('protein')) {
            loadedAppointments.add(
              Appointment(
                startTime: date,
                endTime: date.add(const Duration(hours: 1)),
                subject: 'Protein: ${item['protein']}',
                color: const Color(0xFF14B8A6), // Green
              ),
            );
          }

          // If item has "macro"
          if (item.containsKey('macro')) {
            loadedAppointments.add(
              Appointment(
                startTime: date,
                endTime: date.add(const Duration(hours: 1)),
                subject: 'Macro: ${item['macro']}',
                color: const Color(0xFFF43F5E), // Red
              ),
            );
          }
        }

        // Update state
        setState(() {
          _appointments = loadedAppointments;
        });
      },
      onError: (error) {
        debugPrint("Error in _fetchHistory: $error");
      },
    );
  }

  // ---------------------------------
  // 2) POST NEW HISTORY ITEM (Add)
  // ---------------------------------
  Future<void> _postHistory(DateTime date, String eventType, int value) async {
    final String dateStr =
        date.toIso8601String(); // e.g. "2024-12-23T00:00:00.000Z"

    // Build a single item in "history" array
    final Map<String, dynamic> newHistoryItem = {
      'date': dateStr,
    };

    // Assign user-entered value to the correct key
    switch (eventType) {
      case 'Carbs':
        newHistoryItem['carbs'] = value;
        break;
      case 'Protein':
        newHistoryItem['protein'] = value;
        break;
      case 'Macro':
        newHistoryItem['macro'] = value;
        break;
    }

    final Map<String, dynamic> requestBody = {
      'history': [newHistoryItem]
    };

    await APIClient.handleApiCall(
      context: context,
      apiCall: () => APIClient.post(APIEndpoints.nutritionAdd, requestBody),
      onSuccess: (responseBody) async {
        debugPrint('Post success. Response: $responseBody');

        // Re-fetch entire history to stay in sync
        await _fetchHistory();

        // Also, if we want to refresh the "selected date" events
        if (_lastSelectedDate != null &&
            _isSameDate(_lastSelectedDate!, date)) {
          _selectedAppointmentsForDay = _appointments.where((appt) {
            return _isSameDate(appt.startTime, date);
          }).toList();

          setState(() {});
        }
      },
      onError: (error) {
        debugPrint('Error in _postHistory: $error');
      },
    );
  }

  // -------------------------
  // 3) BUILD THE UI
  // -------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
          ),
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Column(
            children: [
              // ---------------------------
              // (Example) Nutrition Header
              // ---------------------------
              NutritionHeader(
                setCurrentItem: widget.setCurrentItem,
              ),

              const SizedBox(height: 16),

              // ----------------------------
              // (Example) Some Info at Top
              // ----------------------------
              const VitaminCInfo(),
              const SizedBox(height: 20),

              // ----------------------------
              //   Syncfusion Calendar
              // ----------------------------
              SizedBox(
                height: 400,
                child: SfCalendar(
                  view: CalendarView.month,
                  firstDayOfWeek: 1,
                  todayHighlightColor: Colors.blue, // or your color
                  showNavigationArrow: true,
                  cellBorderColor: Colors.transparent,
                  selectionDecoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(color: Colors.blue, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  dataSource: _DataSource(_appointments),
                  onTap: (CalendarTapDetails details) {
                    if (details.targetElement == CalendarElement.calendarCell) {
                      final DateTime tappedDate = details.date!;
                      _handleCalendarTap(tappedDate);
                    }
                  },
                  monthViewSettings: const MonthViewSettings(
                    showAgenda: false,
                    appointmentDisplayMode:
                        MonthAppointmentDisplayMode.indicator,
                    numberOfWeeksInView: 5,
                    dayFormat: 'EEE',
                  ),
                  monthCellBuilder:
                      (BuildContext context, MonthCellDetails details) {
                    // Example highlight for 'today'
                    bool isToday = _isSameDate(details.date, DateTime.now());

                    return Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '${details.date.day}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // ----------------------------
              // Show selected date's events
              // ----------------------------
              _buildSelectedDayEvents(),

              const SizedBox(height: 30),

              // ----------------------------
              // (Example) Legend
              // ----------------------------
              const Legend(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Handle tapping on the calendar
  void _handleCalendarTap(DateTime tappedDate) {
    // If user taps the SAME date they tapped previously, open "Add Item" dialog
    if (_lastSelectedDate != null &&
        _isSameDate(_lastSelectedDate!, tappedDate)) {
      _showAddEventDialog(tappedDate);
    } else {
      // Otherwise, just update the selected date & show that date's events
      _lastSelectedDate = tappedDate;

      // Filter all appointments that match tappedDate
      _selectedAppointmentsForDay = _appointments.where((appt) {
        return _isSameDate(appt.startTime, tappedDate);
      }).toList();

      setState(() {});
    }
  }

  // Build a simple list of appointments for the selected date
  Widget _buildSelectedDayEvents() {
    if (_lastSelectedDate == null) {
      return Container(); // No date selected yet
    }

    // If no events on that date
    if (_selectedAppointmentsForDay.isEmpty) {
      return Text(
        'No Nutrition Data on ${_formatDate(_lastSelectedDate!)}',
        style: const TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
      );
    }

    // Otherwise, show them in a list
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nutrition on ${_formatDate(_lastSelectedDate!)}:',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: (() {
            // 1) Group appointments by type in a local Map
            final Map<String, List<Appointment>> grouped = {};
            for (final appt in _selectedAppointmentsForDay) {
              final String subject = appt.subject;
              // Determine type by subject prefix
              String type;
              if (subject.startsWith('Carbs')) {
                type = 'Carbs';
              } else if (subject.startsWith('Protein')) {
                type = 'Protein';
              } else if (subject.startsWith('Macro')) {
                type = 'Macro';
              } else {
                type = 'Unknown';
              }

              grouped.putIfAbsent(type, () => []).add(appt);
            }

            // 2) Flatten into one list of items (some are "headers", some are "appointments")
            final List<Map<String, dynamic>> items = [];
            // Sort or pick an order for your keys if you like
            final sortedKeys = ['Carbs', 'Protein', 'Macro', 'Unknown']
                .where((key) => grouped.containsKey(key))
                .toList();

            for (final key in sortedKeys) {
              // Add a "header" item
              items.add({
                'isHeader': true,
                'type': key,
              });
              // Add each appointment
              for (final appt in grouped[key]!) {
                items.add({
                  'isHeader': false,
                  'appointment': appt,
                });
              }
            }

            // Store this list in a closure variable so we can reuse it in itemBuilder below
            _groupedItemsCache = items;
            return items.length;
          })(),
          itemBuilder: (context, index) {
            // 3) Grab the flattened list from our closure variable
            final item = _groupedItemsCache[index];

            if (item['isHeader'] == true) {
              // Render a "type" heading
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  item['type'], // e.g. "Carbs"
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            } else {
              // Render an appointment Card
              final Appointment appointment = item['appointment'];
              return Card(
                child: ListTile(
                  title: Text(appointment.subject),
                  subtitle: Text(
                    'From: ${appointment.startTime} - To: ${appointment.endTime}',
                  ),
                  leading: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: appointment.color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              );
            }
          },
        ),
      ],
    );
  }

  // -------------------------------------------------
  // Show dialog for adding new event with user input
  // -------------------------------------------------
  void _showAddEventDialog(DateTime date) {
    // Clear the controller each time we open the dialog
    _valueController.clear();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        // We'll use a StatefulBuilder so we can rebuild the dialog label if user changes eventType
        return StatefulBuilder(
          builder: (context, dialogSetState) {
            return AlertDialog(
              title: const Text(
                'Add Item',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Dropdown to select event type
                  SizedBox(
                    width: double.infinity,
                    child: DropdownButtonFormField<String>(
                      value: _selectedEventType,
                      decoration: const InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                        ),
                      ),
                      items: _buildDropdownItems(),
                      onChanged: (String? newValue) {
                        dialogSetState(() {
                          _selectedEventType = newValue!;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 16),

                  // TextField for user to type the numeric value
                  TextField(
                    controller: _valueController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Enter value for $_selectedEventType',
                      border: const OutlineInputBorder(),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                  ),
                ],
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    // 1) Get the user’s numeric value
                    final String textValue = _valueController.text.trim();
                    if (textValue.isEmpty) {
                      // Show an error or just return
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a valid number'),
                        ),
                      );
                      return;
                    }

                    final int? parsedValue = int.tryParse(textValue);
                    if (parsedValue == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a valid integer'),
                        ),
                      );
                      return;
                    }

                    // 2) Add to local calendar
                    _addEventToCalendar(date, _selectedEventType, parsedValue);

                    // 3) Send POST request to API
                    await _postHistory(date, _selectedEventType, parsedValue);

                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Add',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // -------------------------------------------------
  // Add event locally so user sees it right away
  // -------------------------------------------------
  void _addEventToCalendar(DateTime date, String eventType, int value) {
    final Appointment newAppt = Appointment(
      startTime: date,
      endTime: date.add(const Duration(hours: 1)),
      subject: '$eventType: $value',
      color: _getEventColor(eventType),
    );

    setState(() {
      _appointments.add(newAppt);
    });

    // If the user currently has this date selected, also update the list
    if (_lastSelectedDate != null && _isSameDate(_lastSelectedDate!, date)) {
      _selectedAppointmentsForDay.add(newAppt);
    }
  }

  // --------------------------------
  // Dropdown items for Carbs/Protein/Macro
  // --------------------------------
  List<DropdownMenuItem<String>> _buildDropdownItems() {
    return <String>['Carbs', 'Protein', 'Macro'].map((String eventType) {
      return DropdownMenuItem<String>(
        value: eventType,
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: _getEventColor(eventType),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Text(eventType),
          ],
        ),
      );
    }).toList();
  }

  // --------------------------------
  // Basic color assignment
  // --------------------------------
  Color _getEventColor(String eventType) {
    switch (eventType) {
      case 'Carbs':
        return const Color(0xFF1E64FA); // Blue
      case 'Protein':
        return const Color(0xFF14B8A6); // Green
      case 'Macro':
        return const Color(0xFFF43F5E); // Red
      default:
        return Colors.grey;
    }
  }

  // Helper to check if two dates are the same day
  bool _isSameDate(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  // Format date nicely if desired
  String _formatDate(DateTime date) {
    // E.g. "Dec 23, 2024"
    // You can use DateFormat from intl if you prefer
    return '${_monthName(date.month)} ${date.day}, ${date.year}';
  }

  String _monthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month - 1];
  }
}

// --------------------------------------
//  Minimal DataSource for SfCalendar
// --------------------------------------
class _DataSource extends CalendarDataSource {
  _DataSource(List<Appointment> source) {
    appointments = source;
  }
}

// Below are just placeholders for your existing widgets (if still needed).

class NutritionHeader extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  const NutritionHeader({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Replace with your actual header UI
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xFFDDE4EE),
          ),
          child: Center(
            // Just an example icon
            child: Icon(Icons.chevron_left, color: Colors.black),
          ),
        ),
        const Text(
          'Nutrition',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        GestureDetector(
          onTap: () {
            // Example navigation
            setCurrentItem(MenuItems.nutritionHistory);
          },
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFFDDE4EE),
            ),
            child: const Center(
              // Example icon
              child: Icon(Icons.bar_chart, color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }
}

class VitaminCInfo extends StatelessWidget {
  const VitaminCInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Replace with your actual info UI
    return Column(
      children: const [
        Text(
          '287.2 mg',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        SizedBox(height: 8),
        Text(
          'You need 12mg Vitamin C Today.',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF4B5563),
          ),
        ),
      ],
    );
  }
}

class Legend extends StatelessWidget {
  const Legend({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Just an example legend
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildLegendItem(const Color(0xFF1E64FA), 'Carbs'),
        _buildLegendItem(const Color(0xFF14B8A6), 'Protein'),
        _buildLegendItem(const Color(0xFFF43F5E), 'Macro'),
      ],
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(label),
      ],
    );
  }
}
