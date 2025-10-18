import 'package:flutter/material.dart';

class CategoryList extends StatelessWidget {
  final String title;
  final List<Widget> meals;
  const CategoryList({super.key, required this.title,required this.meals});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(

          padding: EdgeInsets.all(8),
          margin: EdgeInsets.symmetric(vertical: 10),
          height: 50,
          child: Text(title),
        ),

        ...meals
      ],
    );
  }
}
