import 'package:flutter/material.dart';
import 'package:iwellhub/api/api_client.dart';
import 'package:iwellhub/api/api_endpoints.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/health_metrics/metric_card.dart';
import 'package:iwellhub/pages/health_metrics/header.dart';
import 'package:iwellhub/pages/health_metrics/asklepios_score.dart';

class HealthMetricsWidget extends StatefulWidget {
  final Function(MenuItem) setCurrentItem;
  const HealthMetricsWidget({Key? key, required this.setCurrentItem})
      : super(key: key);

  @override
  State<HealthMetricsWidget> createState() => _HealthMetricsWidgetState();
}

class _HealthMetricsWidgetState extends State<HealthMetricsWidget> {
  Map<String, dynamic> apiData = {};
  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getApiData();
  }

  Future<void> getApiData() async {
    setState(() {
      isLoading = true;
    });

    await APIClient.handleApiCall(
        context: context,
        apiCall: () => APIClient.get(APIEndpoints.getScoreDetails),
        onSuccess: (responseBody) {
          setState(() {
            isLoading = false;
            apiData = responseBody;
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
              ))
            : Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF1E64FA),
                ),
                child: Stack(
                  children: [
                    Column(
                      children: [
                        Header(
                          setCurrentItem: widget.setCurrentItem,
                        ),
                        AsklepiosScore(
                          score: double.parse('${apiData['score']}'),
                          message: apiData['message'] ?? "",
                          suggestions: apiData['suggestions'] ?? [],
                        ),
                      ],
                    ),
                    DraggableScrollableSheet(
                      initialChildSize: 0.4,
                      minChildSize: 0.4,
                      maxChildSize: 0.85,
                      builder: (BuildContext context,
                          ScrollController scrollController) {
                        return Container(
                          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(32),
                              topRight: Radius.circular(32),
                            ),
                            color: Color(0xFFF1F5F9),
                          ),
                          child: SingleChildScrollView(
                            controller: scrollController,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Your Health Metrics',
                                      style: TextStyle(
                                        color: Color(0xFF1E293B),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.06,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          'Latest',
                                          style: TextStyle(
                                            color: Color(0xFF334155),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: -0.04,
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        Icon(Icons.arrow_drop_down,
                                            color: Color(0xFF334155)),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                MetricCard(
                                  icon: Icons.favorite,
                                  title: 'Heart Rate',
                                  value:
                                      '${apiData['healthMetrics']['heartRate']['value']}',
                                  unit: apiData['healthMetrics']['heartRate']
                                      ['unit'],
                                  chartImage: 'assets/svg/chart1.svg',
                                  iconColor: Colors.blue,
                                ),
                                const SizedBox(height: 12),
                                MetricCard(
                                  icon: Icons.opacity,
                                  title: 'Blood Pressure',
                                  value:
                                      '${apiData['healthMetrics']['bloodPressure']['value']}',
                                  unit: apiData['healthMetrics']
                                      ['bloodPressure']['unit'],
                                  chartImage: 'assets/svg/chart2.svg',
                                  iconColor: Colors.red,
                                ),
                                const SizedBox(height: 12),
                                MetricCard(
                                  icon: Icons.nightlight_round,
                                  title: 'Sleep',
                                  value:
                                      '${apiData['healthMetrics']['sleep']['value']}',
                                  unit: apiData['healthMetrics']['sleep']
                                      ['unit'],
                                  chartImage: 'assets/svg/chart3.svg',
                                ),
                                const SizedBox(height: 12),
                                MetricCard(
                                  icon: Icons.local_fire_department,
                                  title: 'Calorie',
                                  value:
                                      '${apiData['healthMetrics']['calorie']['value']}',
                                  unit: apiData['healthMetrics']['calorie']
                                      ['unit'],
                                  chartImage: 'assets/svg/chart4.svg',
                                  iconColor: Colors.green,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ));
  }
}
