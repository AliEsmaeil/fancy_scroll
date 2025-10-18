import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:scroll/meal.dart';
import 'package:scroll/meals_screen.dart';

void main(){

  runApp(DevicePreview(
      enabled: false,
      builder: (context)=>FancyScroll(),
    ));
}
class FancyScroll extends StatelessWidget {
  const FancyScroll({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MealsScreen(
          tabs: ['Math', 'Science','CS','Space','Physics', ],
          correspondingLists: [
            List.generate(5, (i)=>Meal(name: 'Math')),
            List.generate(3, (i)=>Meal(name: 'Science')),
            List.generate(4, (i)=>Meal(name: 'CS')),
            List.generate(2, (i)=>Meal(name: 'Space')),
            List.generate(6, (i)=>Meal(name: 'Physics')),
          ],
          itemExtent: 100)
    );
  }
}
