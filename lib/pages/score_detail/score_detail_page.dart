import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/score_detail/score_card.dart';
import 'package:iwellhub/pages/score_detail/analysis_item.dart';
import 'package:iwellhub/pages/score_detail/insight_card.dart';
import 'package:iwellhub/widgets/custom_image_view.dart';

class OslerScoreDetail extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  const OslerScoreDetail({super.key, required this.setCurrentItem});

  @override
  State<OslerScoreDetail> createState() => _OslerScoreDetailState();
}

class _OslerScoreDetailState extends State<OslerScoreDetail> {
  Map<String, dynamic> scoreDetailData = {};
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    getScoreDetailData();
  }

  Future<void> getScoreDetailData() async {
    setState(() {
      isLoading = true;
    });
    await APIClient.handleApiCall(
        context: context,
        apiCall: () => APIClient.get(APIEndpoints.getHealthScoreDetails),
        onSuccess: (responseBody) {
          setState(() {
            scoreDetailData = responseBody;
            isLoading = false;
          });
        },
        onError: (error) {
          setState(() {
            isLoading = false;
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? const Expanded(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          : Container(
              decoration: const BoxDecoration(
                color: Color(0xFFF5F5F5),
              ),
              padding: const EdgeInsets.fromLTRB(17, 0, 17, 18),
              child: SingleChildScrollView(
                // Added scrolling functionality
                child: Column(
                  children: [
                    const SizedBox(
                      height: 18,
                    ),
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: const Color(0xFFE3E4E3),
                          ),
                          child: const Center(
                            child: CustomImageView(
                              imagePath: 'assets/svg/left_chevron.svg',
                              width: 24,
                              height: 24,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'iWellHub Score Detail',
                            style: TextStyle(
                              color: Color(0xFF313A34),
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                              fontFamily: 'Nunito',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    ScoreCard(
                      date: scoreDetailData['score']['date'],
                      value:
                          double.parse('${scoreDetailData['score']['value']}'),
                      message: scoreDetailData['score']['message'],
                      recommendation: scoreDetailData['score']
                          ['recommendation'],
                      setCurrentItem: widget.setCurrentItem,
                    ),
                    const SizedBox(height: 32),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Analysis',
                          style: TextStyle(
                            color: Color(0xFF313A34),
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.13,
                          ),
                        ),
                        const SizedBox(height: 12),
                        AnalysisItem(
                          color: const Color(0xFF84CC16),
                          title: 'Respiratory',
                          score: scoreDetailData['analysis']['respiratory']
                              ['value'],
                        ),
                        const SizedBox(height: 8),
                        AnalysisItem(
                          color: const Color(0xFF60A5FA),
                          title: 'Diet & Nutrition',
                          score: scoreDetailData['analysis']['dietNutrition']
                              ['value'],
                        ),
                        const SizedBox(height: 8),
                        AnalysisItem(
                          color: const Color(0xFFF43F5E),
                          title: 'Lifestyle',
                          score: scoreDetailData['analysis']['lifestyle']
                              ['value'],
                        ),
                        const SizedBox(height: 8),
                        AnalysisItem(
                          color: const Color(0xFFFACC15),
                          title: 'Vision Level',
                          score: scoreDetailData['analysis']['visionLevel']
                              ['value'],
                        ),
                        const SizedBox(height: 8),
                        AnalysisItem(
                          color: const Color(0xFF8B5CF6),
                          title: 'Stress Level',
                          score: scoreDetailData['analysis']['stressLevel']
                              ['value'],
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Insights',
                          style: TextStyle(
                            color: Color(0xFF313A34),
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.13,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: InsightCard(
                                icon: 'assets/svg/score weight.svg',
                                value: scoreDetailData['insights']
                                    ['weightChange']['value'],
                                title: 'Fat',
                                changePercentage: int.tryParse(
                                        RegExp(r'\+(\d+)%')
                                                .firstMatch(
                                                    scoreDetailData['insights']
                                                            ['weightChange']
                                                        ['comparison'])
                                                ?.group(1) ??
                                            "0") ??
                                    0,
                                isPositive: scoreDetailData['insights']
                                            ['weightChange']['comparison']
                                        .contains('-')
                                    ? false
                                    : true,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: InsightCard(
                                icon: 'assets/svg/score water.svg',
                                value: scoreDetailData['insights']['hydration']
                                    ['value'],
                                title: 'Hydration',
                                changePercentage: int.tryParse(
                                        RegExp(r'\+(\d+)%')
                                                .firstMatch(
                                                    scoreDetailData['insights']
                                                            ['hydration']
                                                        ['comparison'])
                                                ?.group(1) ??
                                            "0") ??
                                    0,
                                isPositive: scoreDetailData['insights']
                                            ['hydration']['comparison']
                                        .contains('-')
                                    ? false
                                    : true,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: InsightCard(
                                icon: 'assets/svg/score steps.svg',
                                value: scoreDetailData['insights']['steps']
                                        ['value']
                                    .replaceAll(" steps", ""),
                                title: 'Steps',
                                changePercentage: int.tryParse(
                                        RegExp(r'\+(\d+)%')
                                                .firstMatch(
                                                    scoreDetailData['insights']
                                                        ['steps']['comparison'])
                                                ?.group(1) ??
                                            "0") ??
                                    0,
                                isPositive: scoreDetailData['insights']['steps']
                                            ['comparison']
                                        .contains('-')
                                    ? false
                                    : true,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: InsightCard(
                                icon: 'assets/svg/score health.svg',
                                value: scoreDetailData['insights']['healthier']
                                            ['comparison']
                                        .contains('-')
                                    ? "Impaired"
                                    : "Improved",
                                title: 'Health',
                                changePercentage: int.tryParse(
                                        RegExp(r'\+(\d+)%')
                                                .firstMatch(
                                                    scoreDetailData['insights']
                                                            ['healthier']
                                                        ['comparison'])
                                                ?.group(1) ??
                                            "0") ??
                                    0,
                                isPositive: scoreDetailData['insights']
                                            ['healthier']['comparison']
                                        .contains('-')
                                    ? false
                                    : true,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
