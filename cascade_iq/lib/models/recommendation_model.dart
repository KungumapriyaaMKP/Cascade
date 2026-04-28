class Recommendation {
  final String title;
  final String description;
  final String savings;
  final String? extraInfo;
  final bool isSelected;

  Recommendation({
    required this.title,
    required this.description,
    required this.savings,
    this.extraInfo,
    this.isSelected = false,
  });

  factory Recommendation.fromJson(Map<String, dynamic> json) {
    return Recommendation(
      title: json['title'],
      description: json['description'],
      savings: json['savings'],
      extraInfo: json['extraInfo'],
    );
  }
}
