class Product {
  final String title;
  final String description;
  final String imagePath;
  final String rating;
  final String reviews;
  bool isFavorite;
  int stock;
  int cartQuantity;

  Product({
    required this.title,
    required this.description,
    required this.imagePath,
    this.rating = "4.9",
    this.reviews = "342",
    this.isFavorite = false,
    this.stock = 10,
    this.cartQuantity = 0,
  });
}