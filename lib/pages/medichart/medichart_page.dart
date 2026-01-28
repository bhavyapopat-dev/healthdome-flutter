import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/medichart/medichart_header.dart';
import 'package:iwellhub/pages/medichart/records_list.dart';
import 'package:iwellhub/pages/medichart/search_bar.dart';
import 'package:iwellhub/pages/medichart/sources_section.dart';

class MediChartPage extends StatelessWidget {
  final Function(MenuItem) setCurrentItem;
  const MediChartPage({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 34, 16, 34),
          child: Column(
            children: [
              MedichartHeader(),
              SizedBox(height: 24),
              CustomSearchBar(),
              SizedBox(height: 32),
              RecordsList(
                setCurrentItem: setCurrentItem,
              ),
              SizedBox(height: 32),
              SourcesSection(),
            ],
          ),
        ),
      ),
    );
  }
}
