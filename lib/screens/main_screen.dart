// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:iwellhub/models/menu_item.dart';
import 'package:iwellhub/pages/ai_assistant/wellness_assistant_screen.dart';
import 'package:iwellhub/pages/ai_chat/ai_chat_screen.dart';
import 'package:iwellhub/pages/ai_health_recommendation/ai_health_recommendation.dart';
import 'package:iwellhub/pages/ai_suggestions/ai_suggestions_widget.dart';
import 'package:iwellhub/pages/auth/login2.dart';
import 'package:iwellhub/pages/auth/otp.dart';
import 'package:iwellhub/pages/auth/register.dart';
import 'package:iwellhub/pages/browse_symptom/browse_symptom_screen.dart';
import 'package:iwellhub/pages/convos/conversations_screen.dart';
import 'package:iwellhub/pages/dashboard_1/health_dashboard.dart';
import 'package:iwellhub/pages/dashboard_2/dashboard_2.dart';
import 'package:iwellhub/pages/directory/directory_health_records_page.dart';
import 'package:iwellhub/pages/directory/directory_page.dart';
import 'package:iwellhub/pages/family_members/family_members_page.dart';
import 'package:iwellhub/pages/health_metrics/health_metrics_widget.dart';
import 'package:iwellhub/pages/health_risks/health_risks_page.dart';
import 'package:iwellhub/pages/image_analysis_detail/image_analysis_detail_page.dart';
import 'package:iwellhub/pages/image_comparison/image_comparison_2.dart';
import 'package:iwellhub/pages/image_comparison/image_comparison_page.dart';
import 'package:iwellhub/pages/iwellstore/cart_page.dart';
import 'package:iwellhub/pages/iwellstore/shipping_page.dart';
import 'package:iwellhub/pages/iwellstore/store_page.dart';
import 'package:iwellhub/pages/lab_results/lab_result_screen.dart';
import 'package:iwellhub/pages/intro/loading.dart';
import 'package:iwellhub/pages/auth/login.dart';
import 'package:iwellhub/pages/meal_input/meal_input_screen.dart';
import 'package:iwellhub/pages/medical_insights/medical_insights_page.dart';
import 'package:iwellhub/pages/medication_history/medication_history_page.dart';
import 'package:iwellhub/pages/medichart/health_records_page.dart';
import 'package:iwellhub/pages/medichart/medichart_page.dart';
import 'package:iwellhub/pages/medicine_analysis/medicine_analysis_page.dart';
import 'package:iwellhub/pages/medicine_detail/drug_search_page.dart';
import 'package:iwellhub/pages/medicine_detail/medicine_detail_page.dart';
import 'package:iwellhub/pages/news/news_screen.dart';
import 'package:iwellhub/pages/news_detail/news_detail_page.dart';
import 'package:iwellhub/pages/nutrition_calendar/nutrition_calendar_page.dart';
import 'package:iwellhub/pages/nutrition_history/nutrition_history_page.dart';
import 'package:iwellhub/pages/onboarding/onboarding_screen.dart';
import 'package:iwellhub/pages/payment/payment_terms_page.dart';
import 'package:iwellhub/pages/profile/update_profile_page.dart';
import 'package:iwellhub/pages/questions/feed_page.dart';
import 'package:iwellhub/pages/scanning_screen/scanning_screen_page.dart';
import 'package:iwellhub/pages/score_detail/score_detail_page.dart';
import 'package:iwellhub/pages/intro/splash.dart';
import 'package:iwellhub/pages/storage/storage_page.dart';
import 'package:iwellhub/pages/stress_management/stress_management_screen.dart';
import 'package:iwellhub/pages/symptom_detail/symptom_detail_page.dart';
import 'package:iwellhub/pages/symptoms_1/symptom_page_1.dart';
import 'package:iwellhub/pages/vital_history/vital_history_screen.dart';
import 'package:iwellhub/pages/voice_assistant/voice_assistant_page.dart';
import 'package:iwellhub/screens/menu_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:toastification/toastification.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  List<MenuItem> history = [];
  MenuItem currentItem = MenuItems.splash;

  bool doubleBackToExitPressedOnce = false;

  String currentResourceId = "";

  Key uniqueKey = UniqueKey();

  @override
  void initState() {
    super.initState();
    history.add(currentItem);
  }

  void setCurrentItem(MenuItem item) {
    setState(() {
      currentItem = item;
      history.add(item);
    });
  }

  void setCurrentResourceId(String id) {
    setState(() {
      currentResourceId = id;
    });
  }

  void clearHistoryAndLogout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
    await prefs.remove('user');

    setState(() {
      history.clear();
      currentItem = MenuItems.login;
      history.add(currentItem);
    });
  }

  void goToPreviousScreen() {
    if (history.length > 1 && currentItem != MenuItems.dashboard) {
      setState(() {
        history.removeLast();
        currentItem = history.last;
      });
    } else {
      if (doubleBackToExitPressedOnce) {
        SystemChannels.platform.invokeMethod('SystemNavigator.pop');
      }
      toastification.show(
          context: context,
          type: ToastificationType.info,
          style: ToastificationStyle.simple,
          title: const Text("Press back again to exit"),
          alignment: Alignment.bottomCenter,
          dragToClose: false,
          autoCloseDuration: const Duration(seconds: 3),
          backgroundColor: Theme.of(context).primaryColor,
          foregroundColor: const Color(0xffffffff),
          closeButtonShowType: CloseButtonShowType.none,
          closeOnClick: false,
          pauseOnHover: false,
          borderRadius: BorderRadius.circular(100),
          animationBuilder: (context, animation, alignment, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          });
      doubleBackToExitPressedOnce = true;

      Future.delayed(const Duration(seconds: 3), () {
        doubleBackToExitPressedOnce = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        goToPreviousScreen();
      },
      child: SafeArea(
        child: RefreshIndicator(
            child: Container(
              key: uniqueKey,
              child: ZoomDrawer(
                style: DrawerStyle.defaultStyle,
                showShadow: true,
                mainScreenScale: 0.2,
                borderRadius: 48.0,
                angle: -12.0,
                disableDragGesture:
                    currentItem == MenuItems.login ? true : false,
                slideWidth: MediaQuery.of(context).size.width * .6,
                drawerShadowsBackgroundColor: Colors.white,
                menuBackgroundColor: Theme.of(context).primaryColor,
                mainScreen: getPage(),
                menuScreen: Builder(
                  builder: (context) => MenuScreen(
                    currentItem: currentItem,
                    onSelectedItem: (item) async {
                      if (item == MenuItems.logout) {
                        clearHistoryAndLogout();
                      } else {
                        setCurrentItem(item);
                      }
                      ZoomDrawer.of(context)!.close();
                    },
                  ),
                ),
              ),
            ),
            onRefresh: () async {
              setState(() {
                uniqueKey = UniqueKey();
              });
            }),
      ),
    );
  }

  Widget getPage() {
    switch (currentItem) {
      case MenuItems.login:
        // return SignInSignUpScreen(setCurrentItem: setCurrentItem);
        return Login2(setCurrentItem: setCurrentItem);
      case MenuItems.splash:
        return SplashScreen(setCurrentItem: setCurrentItem);
      case MenuItems.loading:
        return LoadingQuoteScreen(setCurrentItem: setCurrentItem);
      case MenuItems.symptoms:
        return AiSymptomCheckerScreen(
          setCurrentItem: setCurrentItem,
        );
      // case MenuItems.dashboard:
      //   return const HealthDashboard();
      case MenuItems.healthMetrics:
        return HealthMetricsWidget(setCurrentItem: setCurrentItem);
      case MenuItems.aiSuggestions:
        return const AISuggestionsWidget();
      case MenuItems.healthRisks:
        return const HealthRisksPage();
      case MenuItems.scoreDetail:
        return OslerScoreDetail(
          setCurrentItem: setCurrentItem,
        );
      case MenuItems.dashboard2:
        return Dashboard2(
          setCurrentItem: setCurrentItem,
        );
      case MenuItems.medicineAnalysis:
        return DrugSearchPage(setCurrentItem: setCurrentItem);
      // return MedicineAnalysisPage(setCurrentItem: setCurrentItem);
      case MenuItems.medicineDetail:
        return const MedicineDetailPage();
      case MenuItems.nutritionCalendar:
        return NutritionCalendarPage(setCurrentItem: setCurrentItem);
      case MenuItems.symptomDetail:
        return SymptomDetailPage();
      case MenuItems.nutritionHistory:
        return NutritionHistoryScreen();
      case MenuItems.scanningScreen:
        return CameraScreen(
          setCurrentItem: setCurrentItem,
        );
      case MenuItems.browseSymptoms:
        return BrowseSymptomsScreen(setCurrentItem: setCurrentItem);
      case MenuItems.medicationHistory:
        return MedicationHistoryScreen();
      case MenuItems.stressManagement:
        return StressManagementScreen();
      case MenuItems.vitalHistory:
        return VitalHistoryScreen();
      case MenuItems.labResults:
        return LabResultScreen();
      case MenuItems.mealInput:
        return MealInputScreen();
      case MenuItems.medicalInsights:
        return MedicalInsightsPage();
      case MenuItems.medichart:
        return MediChartPage(
          setCurrentItem: setCurrentItem,
        );
      case MenuItems.aiChat:
        return WellnessChatScreen();
      case MenuItems.wellnessAssistant:
        return WellnessAssistantScreen();
      case MenuItems.convos:
        return ConversationsScreen(setCurrentItem: setCurrentItem);
      case MenuItems.voiceAssistant:
        return VoiceAssistantPage();
      // case MenuItems.storage:
      //   return StoragePage(setCurrentItem: setCurrentItem);
      case MenuItems.onboarding:
        return OnboardingScreen(setCurrentItem: setCurrentItem);
      case MenuItems.newsHome:
        return NewsHomePage(
            setCurrentItem: setCurrentItem,
            setCurrentResourceId: setCurrentResourceId);
      case MenuItems.newsDetail:
        return NewsDetailsPage(newsId: currentResourceId);
      case MenuItems.imageAnalysisDetail:
        return ImageAnalysisDetailPage();
      case MenuItems.imageComparison:
        return ImageComparisonPage();
      case MenuItems.imageComparison2:
        return ImageComparison2();
      case MenuItems.familyMembers:
        return FamilyMembersPage();
      case MenuItems.register:
        return RegisterPage(setCurrentItem: setCurrentItem);
      case MenuItems.iWellStore:
        return IWellStorePage();
      case MenuItems.cart:
        return CartScreen(
            totalAmount: 200,
            shippingAddress: "Rajkot, India",
            onPayPress: () {},
            onRemoveItem: (cartItem) {},
            onChangeAddress: () {});
      case MenuItems.shipping:
        return ShippingPage();
      case MenuItems.healthRecords2:
        return HealthRecordsPage();
      case MenuItems.directory:
        return DirectoryPage(
          setCurrentItem: setCurrentItem,
        );
      case MenuItems.profile:
        return UpdateProfilePage();
      case MenuItems.verifyOtp:
        return OtpScreen(setCurrentItem: setCurrentItem);
      case MenuItems.aiHealthRecommendations:
        return AiHealthRecommendationScreen(
          setCurrentItem: setCurrentItem,
        );
      case MenuItems.worldHealthOpinions:
        return FeedPage();
      case MenuItems.directoryHealthRecords:
        return DirectoryHealthRecordsPage();
      case MenuItems.paymentTerms:
        return PaymentTermsPage();
      default:
        return Container();
    }
  }
}
