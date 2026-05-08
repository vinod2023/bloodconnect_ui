import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final phoneController = TextEditingController();

  void sendOtp() async {
    bool ok = await ApiService.sendOtp(phoneController.text);

    if (ok) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OtpScreen(phone: phoneController.text),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 100),
            Text("BloodConnect ❤️",
                style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE53935))),
            SizedBox(height: 30),
            TextField(controller: phoneController),
            SizedBox(height: 20),
            ElevatedButton(onPressed: sendOtp, child: Text("Send OTP"))
          ],
        ),
      ),
    );
  }
}