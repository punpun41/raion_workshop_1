import 'package:flutter/material.dart';
import 'package:raion_workshop_1/product_card.dart';

import 'category_card.dart';


class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Farmers",
          style: TextStyle(fontWeight: .w900, fontSize: 24, color: const Color(0xFF007E2F)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            spacing: 24,
            children: [
              TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  hintText: 'Search..',
                  fillColor: const Color(0xFFDFF1E6),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: const Color(0xFF007E2F)),
                    borderRadius: .circular(40),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/hero.png'),
                    fit: .cover,
                  ),
                  borderRadius: .circular(10),
                ),
              ),


              Text(
                'Categories',
                style: TextStyle(fontWeight: .w700, fontSize: 16),
              ),

              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                  spacing: 5,
                  children: [
                    CategoryCard(title: 'Fruits',
                      imagePath: 'assets/fruits.jpg',
                    ),
                    CategoryCard(title: 'Grains',
                      imagePath: 'assets/grains.jpg',
                    ),
                    CategoryCard(title: 'Herbs',
                      imagePath: 'assets/herbs.jpg',
                    ),
                    CategoryCard(title: 'Milk',
                      imagePath: 'assets/milks.jpg',
                    ),
                  ],
                ),
              ),

              Text(
                'Browse Products',
                style: TextStyle(fontWeight: .w700, fontSize: 16),
              ),
              Row(
                spacing: 20,
                children: [
                  ProductCard(
                    title: 'Blueberry',
                    description: 'Blueberry is a sweet fruit with blue color.',
                    imagePath: 'assets/berries.jpg',
                  ),
                  ProductCard(
                    title: 'Tulsi',
                    description: 'Leaf of berries is very green and fresh.',
                    imagePath: 'assets/tulsi.jpg',
                  ),
                ],
              ),
              Row(
                spacing: 20,
                children: [
                  ProductCard(
                    title: 'Milk',
                    description: 'Milk is a white liquid produced by mammals.',
                    imagePath: 'assets/milk.jpg',
                  ),
                  ProductCard(
                    title: 'Tomato',
                    description: 'Tomato is a fruit .',
                    imagePath: 'assets/tomato.jpg',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}