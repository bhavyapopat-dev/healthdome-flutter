import 'package:shared_preferences/shared_preferences.dart';

class APIEndpoints {
  // auth
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String sendMobileOTP = '/auth/send-mobile-otp';
  static const String verifyMobileOTP = '/auth/verify-mobile-otp';
  static const String verifyJWT = '/auth';

  // other
  static const String addOnboardingAnswers = '/onboarding/question-answer';
  static const String dashboard = '/dashboard';
  static const String askAi = '/ai/ask';
  static const String getHealthScoreDetails = '/get-health-score-details';
  static const String getScoreDetails = '/get-score-details';
  static const String vitalHistory = '/get-vital-history';
  static const String familyMember = '/member';
  static const String addHealthRecords = '/health-records';
  static const String healthRecordsUser = '/health-records/user';
  static const String healthRecordsMember = '/health-records/member';
  static const String nutritionHistory = '/nutrition/history';
  static const String nutritionAdd = '/nutrition';
  static const String detailedHealthProfile = '/patient/profile';
  static const String updateHealthProfile = '/patient/profile/update';
  static const String newsHome = '/news/home';
  static const String newsByCategory = '/news/category';
  static const String newsById = '/news';
  static const String newsSearch = '/news/search';
  static const String recommendation = '/recommendation';
  static const String questions = '/questions';
  static const String addReplyToQuestions = '/questions/add-reply';
  static const String directory = '/directory';
  static const String directoryRecords = '/directory/number';
  static const String routineDietAdd = '/routine-diet/add';
  static const String routineDietGet = '/routine-diet';
  static const String drugDetails = '/get-drug-details';

  // Add more endpoints here as needed
}

Future<String> getFamilyMemberEndpoint(String endpoint) async {
  String finalEndpoint = endpoint;
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? memberId = prefs.getString('member_id');

  if (memberId != null) {
    finalEndpoint = '$finalEndpoint/$memberId';
  }

  return finalEndpoint;
}
