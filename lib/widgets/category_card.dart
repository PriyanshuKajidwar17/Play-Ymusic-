import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {

  final String title;

  const CategoryCard({super.key, required this.title});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 120,
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(10),
      ),

      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}