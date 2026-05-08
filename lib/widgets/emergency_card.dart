import 'package:flutter/material.dart';
import 'blood_badge.dart';

class EmergencyCard extends StatelessWidget {
  final VoidCallback onTap;

  const EmergencyCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 8),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BloodBadge(group: "O+"),
            SizedBox(height: 8),
            Text("City Hospital",
                style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text("3.2 km • 5 mins ago",
                style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}