import 'package:flutter/material.dart';
import '../../widgets/category_card.dart';

class CategorySection extends StatelessWidget {

  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {

    final categories = [
      "Pop",
      "LoFi",
      "Chill",
      "Hip Hop",
      "Workout",
      "Relax"
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Padding(
          padding: EdgeInsets.all(8),
          child: Text(
            "Categories",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {

              return CategoryCard(
                title: categories[index],
              );
            },
          ),
        )
      ],
    );
  }
}