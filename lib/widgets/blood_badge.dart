import 'package:flutter/material.dart';

class BloodBadge extends StatelessWidget {
  final String group;

  const BloodBadge({required this.group});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Color(0xFFE53935),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        group,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}