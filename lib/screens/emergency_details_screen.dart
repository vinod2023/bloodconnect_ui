import 'package:flutter/material.dart';
import '../services/api_service.dart';

class EmergencyDetailsScreen extends StatefulWidget {
  final String id;

  EmergencyDetailsScreen({required this.id});

  @override
  _EmergencyDetailsScreenState createState() =>
      _EmergencyDetailsScreenState();
}

class _EmergencyDetailsScreenState extends State<EmergencyDetailsScreen> {

  Map<String, dynamic>? data;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    var res = await ApiService.getEmergencyById(widget.id);

    setState(() {
      data = res;
      loading = false;
    });
  }

  Color urgencyColor(String u) {
    if (u == "CRITICAL") return Colors.red;
    if (u == "HIGH") return Colors.orange;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Emergency Details")),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : data == null
              ? Center(child: Text("Failed to load"))
              : Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Blood group badge
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Color(0xFFE53935),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          data!["bloodGroup"],
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),

                      SizedBox(height: 16),

                      // Hospital
                      Text(
                        data!["hospital"],
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),

                      SizedBox(height: 6),

                      // Distance + urgency
                      Row(
                        children: [
                          Text("${data!["distanceKm"]} km away"),
                          SizedBox(width: 10),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: urgencyColor(data!["urgency"]),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              data!["urgency"],
                              style: TextStyle(color: Colors.white),
                            ),
                          )
                        ],
                      ),

                      SizedBox(height: 20),

                      Text("Patient: ${data!["patientName"]}, Age ${data!["age"]}"),
                      SizedBox(height: 10),

                      Text("Units Required: ${data!["unitsRequired"]}"),
                      SizedBox(height: 10),

                      Text("Contact: ${data!["contactNumber"]}"),

                      SizedBox(height: 20),

                      Text(
                        data!["notes"] ?? "",
                        style: TextStyle(color: Colors.grey),
                      ),

                      Spacer(),

                      // Accept button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // TODO: call accept API
                          },
                          child: Text("I Can Donate ❤️"),
                        ),
                      ),

                      SizedBox(height: 10),

                      // External donor
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            // TODO: external donor flow
                          },
                          child: Text("I Know a Donor"),
                        ),
                      )
                    ],
                  ),
                ),
    );
  }
}