import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'emergency_details_screen.dart';

class HomeScreen extends StatefulWidget {
  final Map<String, dynamic> profile;

  const HomeScreen({super.key, required this.profile});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<dynamic> emergencies = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFeed();
  }

  Future<void> loadFeed() async {
    var data = await ApiService.getEmergencyFeed();

    setState(() {
      emergencies = data;
      isLoading = false;
    });
  }

  Color urgencyColor(String urgency) {
    switch (urgency) {
      case "CRITICAL":
        return Colors.red;
      case "HIGH":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Widget buildCard(dynamic e) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => EmergencyDetailsScreen(id: e["id"]),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: urgencyColor(e["urgency"]), width: 1.5),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6)
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Blood group badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFE53935),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                e["bloodGroup"],
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              e["hospital"],
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),

            const SizedBox(height: 6),

            Row(
              children: [
                Text("${e["distanceKm"]} km"),
                const SizedBox(width: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: urgencyColor(e["urgency"]),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    e["urgency"],
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("BloodConnect"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadFeed,
          )
        ],
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : emergencies.isEmpty
              ? const Center(child: Text("No emergencies nearby"))
              : RefreshIndicator(
                  onRefresh: loadFeed,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: emergencies.length,
                    itemBuilder: (context, index) {
                      return buildCard(emergencies[index]);
                    },
                  ),
                ),
    );
  }
}