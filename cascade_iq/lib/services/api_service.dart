import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recommendation_model.dart';

class ApiService {
  final String _baseUrl = 'https://api.cascadeiq.com/v1';

  Future<List<Recommendation>> getRecommendations() async {
    // In a real scenario, you'd use http.get('$_baseUrl/recommendations')
    // Simulating a network delay
    await Future.delayed(const Duration(seconds: 1));

    final String mockResponse = '''
    [
      {
        "title": "Option A: Delay dispatch",
        "description": "Adjust dispatch to 14:00 to synchronize with berth availability.",
        "savings": "₹12,400 saved",
        "extraInfo": "Truck idling reduced by 3.5h"
      },
      {
        "title": "Option B: Reroute via JNPT Bypass",
        "description": "Avoid the congestion at the main gate. ETA remains same.",
        "savings": "₹5,200 saved",
        "extraInfo": "+8.2km extra distance"
      }
    ]
    ''';

    final List<dynamic> data = jsonDecode(mockResponse);
    return data.map((item) => Recommendation.fromJson(item)).toList();
  }
}
