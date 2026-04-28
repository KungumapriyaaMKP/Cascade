import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/alert_provider.dart';
import '../widgets/cascade_graph.dart';
import '../widgets/cost_counter.dart';
import '../widgets/dispatch_timer.dart';
import '../widgets/confidence_bar.dart';
import '../widgets/recommendation_card.dart';

class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() => _AlertScreenState();
}

class _AlertScreenState extends State<AlertScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final alertProvider = Provider.of<AlertProvider>(context);
    final alert = alertProvider.currentAlert;

    if (alert == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Image.network(
          'https://via.placeholder.com/150x40?text=CascadeIQ', // Placeholder for logo
          height: 30,
          errorBuilder: (_, __, ___) => const Text("CASCADE IQ", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.language, color: Colors.indigo)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: Colors.indigo)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            _buildHeader(alert),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Impact Summary Badge
                  Row(
                    children: [
                      _buildImpactBadge("${alert.affectedEntities} entities affected", Colors.orange),
                      const SizedBox(width: 8),
                      _buildImpactBadge("₹${alert.potentialSavings.toInt()} saved", Colors.green),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Real-time Cost Counter
                  CostCounter(initialSavings: alert.potentialSavings),
                  const SizedBox(height: 20),

                  // Info Card
                  _buildInfoCard(alert),
                  const SizedBox(height: 20),

                  // Multi-Modal Tabs
                  TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    labelColor: Colors.indigo,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Colors.indigo,
                    tabs: const [
                      Tab(text: "Truck"),
                      Tab(text: "Rail"),
                      Tab(text: "Warehouse"),
                      Tab(text: "Vessel"),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Confidence Bar
                  ConfidenceBar(confidence: alert.confidence),
                  const SizedBox(height: 20),

                  // Recommendations
                  const Text(
                    "OPTIMIZED RECOMMENDATIONS",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  if (alertProvider.isLoading)
                    const Center(child: CircularProgressIndicator())
                  else ...[
                    RecommendationCard(
                      recommendation: alertProvider.recommendations[0],
                      onTap: () {},
                      isOptionA: true,
                    ),
                    RecommendationCard(
                      recommendation: alertProvider.recommendations[1],
                      onTap: () {},
                      isOptionA: false,
                    ),
                  ],
                  const SizedBox(height: 20),

                  // Cascade Graph
                  const Text(
                    "CASCADE IMPACT VISUALIZATION",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  const CascadeGraph(),
                  const SizedBox(height: 20),

                  // Smart Timer
                  const DispatchTimer(duration: Duration(hours: 2, minutes: 15)),
                  const SizedBox(height: 30),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text("APPROVE ACTIONS", style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          side: const BorderSide(color: Colors.red),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text("DISMISS", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(dynamic alert) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                alert.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  alert.riskLevel,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "Priority Response Required",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildImpactBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(color: color.withOpacity(0.9), fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildInfoCard(dynamic alert) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          _buildInfoRow(Icons.location_on, "Location", alert.location),
          const Divider(height: 24),
          _buildInfoRow(Icons.access_time_filled, "Estimated Delay", alert.delay),
          const Divider(height: 24),
          _buildInfoRow(Icons.local_shipping, "Asset ID", alert.truckId),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.indigo.shade300, size: 24),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ],
    );
  }
}
