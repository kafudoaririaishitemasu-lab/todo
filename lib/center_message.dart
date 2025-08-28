import 'package:flutter/material.dart';

class FeedbackDemo extends StatefulWidget {
  @override
  State<FeedbackDemo> createState() => _FeedbackDemoState();
}

class _FeedbackDemoState extends State<FeedbackDemo> {
  bool _showMessage = false;

  void _showCenterMessage() {
    setState(() {
      _showMessage = true;
    });

    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        _showMessage = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: ElevatedButton(
              onPressed: _showCenterMessage,
              child: Text("Refresh"),
            ),
          ),
          if (_showMessage)
            Positioned(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.grey[600],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "Couldn't refresh feed",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
