import 'package:flutter/material.dart';
import 'package:iwellhub/pages/dashboard_1/navigation_bar_widget.dart';
import 'package:iwellhub/pages/dashboard_1/tabs/health_page.dart';
import 'package:iwellhub/pages/dashboard_1/tabs/appointment_page.dart';
import 'package:iwellhub/pages/dashboard_1/tabs/diet_page.dart';
import 'package:iwellhub/pages/dashboard_1/tabs/store_page.dart';

class HealthDashboard extends StatefulWidget {
  const HealthDashboard({Key? key}) : super(key: key);

  @override
  _HealthDashboardState createState() => _HealthDashboardState();
}

class _HealthDashboardState extends State<HealthDashboard> {
  int _selectedIndex = 0; // Track the selected tab

  // Define blank pages for other tabs (for now)
  final List<Widget> _widgetOptions = [
    HealthPage(), // Health dashboard content
    AppointmentPage(), // Blank appointment page
    BodyNutritionScreen(), // Blank diet page
    StorePage(), // Blank store page
  ];

  // Handle bottom nav bar tap
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions[
          _selectedIndex], // Display content based on selected index
      bottomNavigationBar: NavigationBarWidget(
        selectedIndex: _selectedIndex,
        onItemTapped: _onItemTapped,
      ),
    );
  }
}
