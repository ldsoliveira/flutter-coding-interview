import 'dart:convert';
import 'package:http/http.dart' as http;

/// Network service for making API requests to the FSCompanion API
/// 
/// **IMPORTANT FOR THE DEVELOPER:**
/// 
/// 1. You MUST set the `X-API-Key` header for each request. 
///    The API key will be provided by the interviewer.
///    Example: headers['X-API-Key'] = 'your-api-key-here';
/// 
/// 2. To search for airports, use the query parameter 'q' with your search term.
///    Example: GET /api/v1/airports/search?q=jfk
///    
class ApiService {
  static const String baseUrl = 'https://api.fscompanion.com';
  
  String? _apiKey;
  
  void setApiKey(String apiKey) {
    _apiKey = apiKey;
  }
  
  /// Makes a GET request to the specified endpoint
  /// 
  /// [endpoint] - The API endpoint path (e.g., '/api/v1/airports/search')
  /// [queryParams] - Optional query parameters as a Map
  Future<List> get(
    String endpoint, {
    Map<String, String>? queryParams,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint').replace(
        queryParameters: queryParams,
      );

      final headers = {
        'Content-Type': 'application/json',
        if (_apiKey != null) 'X-API-Key': _apiKey!,
      };

      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch(_) {
      rethrow;
    }
  }
}
