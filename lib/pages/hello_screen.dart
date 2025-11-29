import 'package:login_app/main.dart';
import 'package:flutter/material.dart';
import 'package:login_app/colors/color.dart';

class HelloScreen extends StatelessWidget {
  final String name;
  const HelloScreen({
    required this.name,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              "Hello ${name.replaceRange(1, null, "").toUpperCase()}${name.substring(1).replaceAll("@gmail.com", "")}",
              style: TextStyle(
                fontSize: MediaQuery.of(context).size.width * 0.12,
                letterSpacing: 2,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginApp(),
                    ),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: black,
                  foregroundColor: white,
                  padding: EdgeInsets.fromLTRB(50, 12, 50, 12),
                ),
                child: Center(
                  child: Text(
                    "LogOut",
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
