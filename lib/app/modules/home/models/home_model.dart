class ProductModel {
  final int id;
  final String name;
  final String category;
  final double price;
  final double? originalPrice;
  final double rating;
  final int reviews;
  final String imageEmoji;
  final bool isNew;
  final bool isFavorite;
  final String badge;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviews,
    required this.imageEmoji,
    this.isNew = false,
    this.isFavorite = false,
    this.badge = '',
  });

  double get discountPercent {
    if (originalPrice == null) return 0;
    return ((originalPrice! - price) / originalPrice! * 100).roundToDouble();
  }
}

class CategoryModel {
  final String id;
  final String name;
  final String emoji;

  CategoryModel({required this.id, required this.name, required this.emoji});
}

class BannerModel {
  final String title;
  final String subtitle;
  final String emoji;
  final String buttonText;
  final List<int> gradientColors;

  BannerModel({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.buttonText,
    required this.gradientColors,
  });
}