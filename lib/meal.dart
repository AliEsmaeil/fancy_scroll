import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Meal extends StatelessWidget {
  final String name;
  const Meal({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    // so the height of the meal is 100 (90 + 10 margin top, bottom)
    return Container(
      height: 80,
      width: double.infinity,
      margin: EdgeInsets.all(10),
      color: Colors.grey.shade300,
      child: Center(
        child: Text(name),
      ),
    );
  }
}
