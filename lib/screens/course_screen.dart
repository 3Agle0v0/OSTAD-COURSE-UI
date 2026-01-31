import 'package:flutter/material.dart';
import '../data/courses.dart';
import '../widgets/course_card.dart';

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Courses')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: courses.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 columns
            mainAxisSpacing: 8, // vertical spacing
            crossAxisSpacing: 8, // horizontal spacing
            childAspectRatio: 0.70, // width/height ratio of each card
          ),
          itemBuilder: (context, index) {
            return CourseCard(
              title: courses[index]['title']!,
              imagePath: courses[index]['image']!,
            );
          },
        ),
      ),
    );
  }
}
