import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';


class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final productList = provider.products;
    final totalItems = provider.totalCartItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Farmers",
          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24, color: Color(0xFF007E2F)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 24,
            children: [
              TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  hintText: 'Search..',
                  fillColor: const Color(0xFFDFF1E6),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFF007E2F)),
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/hero.png'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const Text(
                'Categories',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 5,
                  children: const [
                    CategoryCard(title: 'Fruits', imagePath: 'assets/fruits.jpg'),
                    CategoryCard(title: 'Grains', imagePath: 'assets/grains.jpg'),
                    CategoryCard(title: 'Herbs', imagePath: 'assets/herbs.jpg'),
                    CategoryCard(title: 'Milk', imagePath: 'assets/milks.jpg'),
                  ],
                ),
              ),
              const Text(
                'Browse Products',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.58,
                ),
                itemCount: productList.length,
                itemBuilder: (context, index) {
                  final currentProduct = productList[index];
                  return ProductCard(
                    title: currentProduct.title,
                    description: currentProduct.description,
                    imagePath: currentProduct.imagePath,
                    rating: currentProduct.rating,
                    reviews: currentProduct.reviews,
                  );
                },
              ),
            ],
          ),
        ),
      ),

      //POPUP KERANJANG (Statis di bawah)
      bottomNavigationBar: totalItems > 0
          ? Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF007E2F),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, -4),
              )
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.shopping_cart, color: Colors.white),
                  const SizedBox(width: 12),
                  Text(
                    "$totalItems Item di Keranjang",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const Text(
                "Lihat",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ),
      )
          : null,
    );
  }
}