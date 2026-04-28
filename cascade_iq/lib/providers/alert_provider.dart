import 'package:flutter/material.dart';
import '../models/alert_model.dart';
import '../models/recommendation_model.dart';
import '../services/api_service.dart';

class AlertProvider with ChangeNotifier {
  DisruptionAlert? _currentAlert;
  List<Recommendation> _recommendations = [];
  bool _isLoading = false;

  DisruptionAlert? get currentAlert => _currentAlert;
  List<Recommendation> get recommendations => _recommendations;
  bool get isLoading => _isLoading;

  AlertProvider() {
    // Initial load with mock data
    _currentAlert = DisruptionAlert.mock();
    fetchRecommendations();
  }

  Future<void> fetchRecommendations() async {
    _isLoading = true;
    notifyListeners();

    try {
      _recommendations = await ApiService().getRecommendations();
    } catch (e) {
      print("Error fetching recommendations: $e");
      // Fallback to mock recommendations if API fails
      _recommendations = [
        Recommendation(
          title: "Delay Dispatch",
          description: "Wait until 14:00 to avoid JNPT congestion.",
          savings: "₹12,500 savings",
          extraInfo: "ETA +2.5h",
        ),
        Recommendation(
          title: "Reroute via NH-48",
          description: "Take the bypass road to avoid the accident zone.",
          savings: "₹8,200 savings",
          extraInfo: "+15km extra distance",
        ),
      ];
    }

    _isLoading = false;
    notifyListeners();
  }

  void selectRecommendation(int index) {
    // In a real app, this would update the selection
    notifyListeners();
  }
}
