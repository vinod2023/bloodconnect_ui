import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import 'home_screen.dart';

class OtpScreen extends StatefulWidget {
  final String phone;

  OtpScreen({required this.phone});

  @override
  _OtpScreenState createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {

  final otpController = TextEditingController();

  void verify() async {
    var res = await ApiService.verifyOtp(widget.phone, otpController.text);

    if (res != null) {
      await StorageService.saveToken(res["token"]);

      var profile = await ApiService.getProfile();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(profile: profile!),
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
            Text("Enter OTP"),
            TextField(controller: otpController),
            SizedBox(height: 20),
            ElevatedButton(onPressed: verify, child: Text("Verify"))
          ],
        ),
      ),
    );
  }
}