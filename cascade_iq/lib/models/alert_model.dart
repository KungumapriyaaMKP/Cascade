class DisruptionAlert {
  final String title;
  final String location;
  final String delay;
  final String truckId;
  final String riskLevel; // HIGH, MEDIUM, LOW
  final int affectedEntities;
  final double potentialSavings;
  final double confidence;

  DisruptionAlert({
    required this.title,
    required this.location,
    required this.delay,
    required this.truckId,
    required this.riskLevel,
    required this.affectedEntities,
    required this.potentialSavings,
    required this.confidence,
  });

  factory DisruptionAlert.mock() {
    return DisruptionAlert(
      title: "PORT DISRUPTION DETECTED",
      location: "JNPT Terminal 4",
      delay: "6.5h",
      truckId: "MH-04-BT-2291",
      riskLevel: "HIGH",
      affectedEntities: 12,
      potentialSavings: 52000.0,
      confidence: 0.84,
    );
  }
}
