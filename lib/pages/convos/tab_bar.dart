import 'package:flutter/material.dart';

class CustomTabBar extends StatelessWidget {
  final TabController tabController;

  const CustomTabBar({Key? key, required this.tabController}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: tabController,
      labelColor: const Color(0xFF7C3AED),
      unselectedLabelColor: const Color(0xFF4B5563),
      dividerColor: const Color(0xFF4B5563),
      indicatorColor: const Color(0xFF7C3AED),
      indicatorSize: TabBarIndicatorSize.tab,
      tabs: const [
        Tab(text: 'All'),
        Tab(text: 'Deleted'),
        Tab(text: 'Archived'),
      ],
    );
  }
}
