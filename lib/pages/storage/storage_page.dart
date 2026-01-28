import 'package:flutter/material.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/storage/file_card.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import 'package:intl/intl.dart';

class SubNav extends StatefulWidget {
  @override
  _SubNavState createState() => _SubNavState();
}

class _SubNavState extends State<SubNav> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat.yMMM().format(selectedDate);

    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Past 12 months',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.13,
              color: const Color(0xFF313A34),
              fontFamily: 'Nunito',
            ),
          ),
          Row(
            children: [
              Text(
                'Most Relevant',
                style: TextStyle(
                  color: Color(0xFF647067),
                  fontFamily: 'Nunito',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.08,
                ),
              ),
              SizedBox(width: 6),
              CustomImageView(
                imagePath: 'assets/svg/filter_green.svg',
                width: 20,
                height: 20,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class TopNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFFE3E4E3),
            ),
            child: Center(
              child: CustomImageView(
                imagePath: 'assets/svg/left_chevron.svg',
                width: 24,
                height: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StoragePage extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;

  const StoragePage({super.key, required this.setCurrentItem});
  @override
  _StoragePageState createState() => _StoragePageState();
}

class _StoragePageState extends State<StoragePage> {
  int selectedTab = 1; // 0 for Local, 1 for Osler Cloud

  final List<Map<String, dynamic>> fileData = [
    {
      'iconPath': 'assets/svg/folder grey.svg',
      'title': 'X-Ray Scans',
      'fileCount': 241,
      'fileSize': '24mb',
    },
    {
      'iconPath': 'assets/svg/folder green.svg',
      'title': 'Diagnostics',
      'fileCount': 241,
      'fileSize': '1.4gb',
    },
    {
      'iconPath': 'assets/svg/folder yellow.svg',
      'title': 'Blood Test',
      'fileCount': 123,
      'fileSize': '552tb',
    },
    {
      'iconPath': 'assets/svg/folder red.svg',
      'title': 'AI Models',
      'fileCount': 241,
      'fileSize': '552tb',
    },
    {
      'iconPath': 'assets/svg/folder grey.svg',
      'title': 'Diseases',
      'fileCount': 241,
      'fileSize': '24mb',
    },
    {
      'iconPath': 'assets/svg/folder grey.svg',
      'title': 'Doctor List',
      'fileCount': 241,
      'fileSize': '24mb',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TopNav(),
              const SizedBox(height: 18),
              Text(
                'Health Documents',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.45,
                  color: const Color(0xFF313A34),
                  fontFamily: 'Nunito',
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xFFE3E4E3),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => selectedTab = 0),
                        child: _TabItem(
                          label: 'Local',
                          isSelected: selectedTab == 0,
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => selectedTab = 1),
                        child: _TabItem(
                          label: 'Osler Cloud',
                          isSelected: selectedTab == 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SubNav(),
              const SizedBox(height: 12),
              selectedTab == 1 ? _buildFileGrid() : _buildBlankPage(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFileGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: fileData.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 20,
      ),
      itemBuilder: (context, index) {
        final item = fileData[index];
        return GestureDetector(
            onTap: () {
              widget.setCurrentItem(MenuItems.labResults);
            },
            child: FileCard(
              iconPath: item['iconPath'],
              title: item['title'],
              fileCount: item['fileCount'],
              fileSize: item['fileSize'],
            ));
      },
    );
  }

  Widget _buildBlankPage() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Text(
          'No files available locally.',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _TabItem({
    Key? key,
    required this.label,
    required this.isSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isSelected ? Colors.white : const Color(0xFFE3E4E3),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFF647067),
            fontFamily: 'Nunito',
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.08,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
