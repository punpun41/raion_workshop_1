import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final String imagePath;
  const CategoryCard({super.key,
    required this.title,
    required this.imagePath
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(4),
      height: 56,
      width: 121,
      decoration: BoxDecoration(
        color: const Color(0xFFDFF1E6),
        borderRadius: .circular(50),
        border: Border.fromBorderSide(const BorderSide(color: const Color(0xFF007E2F))),
      ),
      child: Row(
        children: [
          CircleAvatar(backgroundImage: AssetImage(imagePath), backgroundColor: Colors.transparent),
          SizedBox(width: 8),
          Text(title),
        ],
      ),
    );
  }
}
// image: AssetImage(imagePath),

