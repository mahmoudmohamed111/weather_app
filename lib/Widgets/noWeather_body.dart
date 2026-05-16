import 'package:flutter/material.dart';

class No_weather_info extends StatelessWidget {
  const No_weather_info({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        textAlign: TextAlign.center,
        "there is No Wheather 😞 Start Searching Now 🔍",
        style: TextStyle(fontSize: 27),
      ),
    );
  }
}
