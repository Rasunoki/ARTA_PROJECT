import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Service class for handling survey data
/// Ready for backend API integration
class SurveyService {
  static const String _storageKey = 'arta_surveys';
  
  /// Data structure for a complete survey response
  /// This structure is ready to be sent to a backend API
  static Map<String, dynamic> createSurveyResponse({
    required String name,
    required String clientType,
    required String sex,
    required String date,
    required String age,
    required String region,
    required String service,
    required String? cc1,
    required String? cc2,
    required String? cc3,
    required String? sqd0,
    required String? sqd1,
    required String? sqd2,
    required String? sqd3,
    required String? sqd4,
    required String? sqd5,
    required String? sqd6,
    required String? sqd7,
    required String? sqd8,
    String? suggestions,
    String? email,
  }) {
    return {
      'timestamp': DateTime.now().toIso8601String(),
      'personalInfo': {
        'name': name,
        'clientType': clientType,
        'sex': sex,
        'date': date,
        'age': age,
        'region': region,
        'serviceAvailed': service,
      },
      'ccQuestions': {
        'cc1': cc1,
        'cc2': cc2,
        'cc3': cc3,
      },
      'sqdQuestions': {
        'sqd0': sqd0,
        'sqd1': sqd1,
        'sqd2': sqd2,
        'sqd3': sqd3,
        'sqd4': sqd4,
        'sqd5': sqd5,
        'sqd6': sqd6,
        'sqd7': sqd7,
        'sqd8': sqd8,
      },
      'feedback': {
        'suggestions': suggestions ?? '',
        'email': email ?? '',
      },
    };
  }

  /// Save survey response locally (offline storage)
  /// TODO: Replace with API call to backend when available
  static Future<bool> saveSurveyLocal(Map<String, dynamic> data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = prefs.getString(_storageKey);
      List<dynamic> list = existing != null
          ? jsonDecode(existing) as List<dynamic>
          : <dynamic>[];
      
      // Add timestamp if not present
      if (!data.containsKey('timestamp')) {
        data['timestamp'] = DateTime.now().toIso8601String();
      }
      
      list.add(data);
      await prefs.setString(_storageKey, jsonEncode(list));
      return true;
    } catch (e) {
      print('Error saving survey locally: $e');
      return false;
    }
  }

  /// Get all locally stored surveys
  /// Useful for syncing with backend or viewing pending submissions
  static Future<List<Map<String, dynamic>>> getLocalSurveys() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = prefs.getString(_storageKey);
      if (existing == null) return [];
      
      final List<dynamic> list = jsonDecode(existing) as List<dynamic>;
      return list.map((e) => e as Map<String, dynamic>).toList();
    } catch (e) {
      print('Error getting local surveys: $e');
      return [];
    }
  }

  /// Clear all local surveys
  /// Use after successful sync with backend
  static Future<bool> clearLocalSurveys() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_storageKey);
      return true;
    } catch (e) {
      print('Error clearing local surveys: $e');
      return false;
    }
  }

  /// Count pending surveys
  static Future<int> getPendingSurveyCount() async {
    final surveys = await getLocalSurveys();
    return surveys.length;
  }

  // ============================================
  // BACKEND API INTEGRATION SECTION
  // ============================================
  // TODO: Implement these methods when backend API is ready
  
  /// Submit survey to backend API
  /// Replace the implementation with actual HTTP POST request
  /// 
  /// Example implementation with http package:
  /// ```dart
  /// static Future<bool> submitSurveyToAPI(Map<String, dynamic> data) async {
  ///   try {
  ///     final response = await http.post(
  ///       Uri.parse('YOUR_API_ENDPOINT/surveys'),
  ///       headers: {'Content-Type': 'application/json'},
  ///       body: jsonEncode(data),
  ///     );
  ///     return response.statusCode == 200 || response.statusCode == 201;
  ///   } catch (e) {
  ///     print('Error submitting to API: $e');
  ///     return false;
  ///   }
  /// }
  /// ```
  static Future<bool> submitSurveyToAPI(Map<String, dynamic> data) async {
    // TODO: Implement API call
    // For now, just save locally
    return await saveSurveyLocal(data);
  }

  /// Sync all pending surveys with backend
  /// Call this when internet connection is available
  /// 
  /// Example implementation:
  /// ```dart
  /// static Future<bool> syncPendingSurveys() async {
  ///   final surveys = await getLocalSurveys();
  ///   if (surveys.isEmpty) return true;
  ///   
  ///   bool allSuccess = true;
  ///   for (var survey in surveys) {
  ///     final success = await submitSurveyToAPI(survey);
  ///     if (!success) allSuccess = false;
  ///   }
  ///   
  ///   if (allSuccess) {
  ///     await clearLocalSurveys();
  ///   }
  ///   return allSuccess;
  /// }
  /// ```
  static Future<bool> syncPendingSurveys() async {
    // TODO: Implement sync logic
    return true;
  }

  /// Check if device has internet connection
  /// Use before attempting API calls
  static Future<bool> hasInternetConnection() async {
    // TODO: Implement connectivity check
    // You can use connectivity_plus package
    return true;
  }
}
