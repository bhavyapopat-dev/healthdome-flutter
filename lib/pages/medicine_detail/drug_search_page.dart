import 'package:flutter/material.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:iwellhub/theme/theme_helper.dart';
import 'package:iwellhub/utils/size_utils.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';
import '../../../widgets/custom_icon_button.dart';

class DrugSearchPage extends StatefulWidget {
  final Function setCurrentItem;
  DrugSearchPage({Key? key, required this.setCurrentItem}) : super(key: key);

  @override
  _DrugSearchPageState createState() => _DrugSearchPageState();
}

class _DrugSearchPageState extends State<DrugSearchPage> {
  TextEditingController searchController = TextEditingController();

  List<String> drugs = [
    'Zestril',
    'Synthroid',
    'Lipitor',
    'Glucophage',
    'Zocor',
    'Dolo',
    'Aspirin',
    'Prilosec',
    'Norvasc',
    'Lopressor',
    'Ventolin'
  ];

  @override
  void initState() {
    super.initState();
    loadSavedSearch();
  }

  // Load previously saved search query
  Future<void> loadSavedSearch() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedSearch = prefs.getString('searched_drug');
    if (savedSearch != null) {
      setState(() {
        searchController.text = savedSearch;
      });
    }
  }

  // Save search query to SharedPreferences
  Future<void> saveSearchQuery() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('searched_drug', searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SizedBox(
          width: double.maxFinite,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.only(top: 40.h),
                    child: Column(
                      children: [
                        SizedBox(height: 20.h),
                        Container(
                          width: double.maxFinite,
                          margin: EdgeInsets.symmetric(horizontal: 16.h),
                          child: Column(
                            children: [
                              Text(
                                "Which drug do you want to search?",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineLarge?.copyWith(
                                  height: 1.27,
                                ),
                              ),
                              SizedBox(height: 34.h),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.h),
                                child: TextField(
                                  controller: searchController,
                                  onChanged: (text) {
                                    saveSearchQuery(); // Save when text changes
                                  },
                                  decoration: InputDecoration(
                                    hintText: "Search for a drug",
                                    suffixIcon: IconButton(
                                      icon: Icon(Icons.search),
                                      onPressed: () {
                                        saveSearchQuery();
                                      },
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16.0),
                                      borderSide: BorderSide(
                                        color: Colors.grey,
                                        width: 1.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20.h),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 60.h),
                    Container(
                      width: double.maxFinite,
                      margin: EdgeInsets.symmetric(horizontal: 34.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomIconButton(
                            height: 64.h,
                            width: 64.h,
                            padding: EdgeInsets.all(16.h),
                            child: CustomImageView(
                              imagePath: "assets/icons/settings.png",
                            ),
                          ),
                          CustomIconButton(
                            onTap: () async {
                              await saveSearchQuery();
                              widget.setCurrentItem(MenuItems.medicineDetail);
                            },
                            height: 80.h,
                            width: 80.h,
                            padding: EdgeInsets.all(20.h),
                            alignment: Alignment.center,
                            child: CustomImageView(
                              height: 30,
                              width: 30,
                              imagePath: "assets/icons/search.png",
                            ),
                          ),
                          CustomIconButton(
                            onTap: () {
                              widget.setCurrentItem(MenuItems.browseSymptoms);
                            },
                            height: 64.h,
                            width: 64.h,
                            padding: EdgeInsets.all(16.h),
                            child: CustomImageView(
                              imagePath: "assets/icons/reports.png",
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
        ),
      ),
    );
  }
}
