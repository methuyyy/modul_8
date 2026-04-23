import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/home_model.dart';

class HomeController extends GetxController {
  // Bottom nav index
  final currentNavIndex = 0.obs;

  // Search controller
  final searchController = TextEditingController();
  final isSearchFocused = false.obs;

  // Banner carousel index
  final currentBannerIndex = 0.obs;

  // Selected category
  final selectedCategory = 'all'.obs;

  // Cart count
  final cartCount = 0.obs;

  // Wishlist
  final wishlistIds = <int>[].obs;

  // Categories
  final categories = <CategoryModel>[
    CategoryModel(id: 'all', name: 'Semua', emoji: '🛍️'),
    CategoryModel(id: 'elektronik', name: 'Elektronik', emoji: '📱'),
    CategoryModel(id: 'fashion', name: 'Fashion', emoji: '👗'),
    CategoryModel(id: 'makanan', name: 'Makanan', emoji: '🍕'),
    CategoryModel(id: 'olahraga', name: 'Olahraga', emoji: '⚽'),
    CategoryModel(id: 'rumah', name: 'Rumah', emoji: '🏠'),
  ].obs;

  // Banners
  final banners = <BannerModel>[
    BannerModel(
      title: 'Flash Sale\nHari Ini!',
      subtitle: 'Diskon hingga 70% untuk produk pilihan',
      emoji: '⚡',
      buttonText: 'Belanja Sekarang',
      gradientColors: [0xFFE74C3C, 0xFFFF6B35],
    ),
    BannerModel(
      title: 'Produk\nTerbaru',
      subtitle: 'Koleksi eksklusif baru telah tiba',
      emoji: '✨',
      buttonText: 'Lihat Koleksi',
      gradientColors: [0xFF1A1A2E, 0xFF0F3460],
    ),
    BannerModel(
      title: 'Gratis\nOngkir!',
      subtitle: 'Nikmati gratis ongkir untuk semua produk',
      emoji: '🚚',
      buttonText: 'Order Sekarang',
      gradientColors: [0xFF00D4AA, 0xFF00A884],
    ),
  ].obs;

  // Products
  final allProducts = <ProductModel>[
    ProductModel(
      id: 1,
      name: 'iPhone 15 Pro Max',
      category: 'elektronik',
      price: 19999000,
      originalPrice: 24999000,
      rating: 4.9,
      reviews: 2841,
      imageEmoji: '📱',
      badge: 'HOT',
    ),
    ProductModel(
      id: 2,
      name: 'Nike Air Jordan 1',
      category: 'fashion',
      price: 2499000,
      originalPrice: 3200000,
      rating: 4.8,
      reviews: 1205,
      imageEmoji: '👟',
      isNew: true,
    ),
    ProductModel(
      id: 3,
      name: 'MacBook Air M3',
      category: 'elektronik',
      price: 17999000,
      originalPrice: 21999000,
      rating: 4.9,
      reviews: 987,
      imageEmoji: '💻',
      badge: 'SALE',
    ),
    ProductModel(
      id: 4,
      name: 'Dress Batik Luxury',
      category: 'fashion',
      price: 459000,
      originalPrice: 699000,
      rating: 4.7,
      reviews: 3412,
      imageEmoji: '👗',
      badge: '34% OFF',
    ),
    ProductModel(
      id: 5,
      name: 'Pizza Premium Box',
      category: 'makanan',
      price: 125000,
      rating: 4.6,
      reviews: 5621,
      imageEmoji: '🍕',
      isNew: true,
    ),
    ProductModel(
      id: 6,
      name: 'Sepatu Futsal Pro',
      category: 'olahraga',
      price: 389000,
      originalPrice: 520000,
      rating: 4.5,
      reviews: 872,
      imageEmoji: '⚽',
    ),
    ProductModel(
      id: 7,
      name: 'Sony WH-1000XM5',
      category: 'elektronik',
      price: 4999000,
      originalPrice: 5999000,
      rating: 4.8,
      reviews: 1543,
      imageEmoji: '🎧',
      badge: 'HOT',
    ),
    ProductModel(
      id: 8,
      name: 'Meja Kerja Minimalis',
      category: 'rumah',
      price: 1250000,
      originalPrice: 1800000,
      rating: 4.4,
      reviews: 421,
      imageEmoji: '🪑',
      badge: 'SALE',
    ),
    ProductModel(
      id: 9,
      name: 'Jam Tangan Casio G-Shock',
      category: 'fashion',
      price: 899000,
      originalPrice: 1200000,
      rating: 4.7,
      reviews: 2109,
      imageEmoji: '⌚',
    ),
    ProductModel(
      id: 10,
      name: 'Lampu LED Smart',
      category: 'rumah',
      price: 199000,
      rating: 4.3,
      reviews: 3871,
      imageEmoji: '💡',
      isNew: true,
    ),
  ].obs;

  // Filtered products
  List<ProductModel> get filteredProducts {
    if (selectedCategory.value == 'all') return allProducts;
    return allProducts
        .where((p) => p.category == selectedCategory.value)
        .toList();
  }

  // Flash sale products (produk dengan diskon)
  List<ProductModel> get flashSaleProducts =>
      allProducts.where((p) => p.originalPrice != null).toList();

  // New products
  List<ProductModel> get newProducts =>
      allProducts.where((p) => p.isNew).toList();

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // Ganti tab navigasi
  void changeNavIndex(int index) {
    currentNavIndex.value = index;
  }

  // Ganti kategori
  void changeCategory(String id) {
    selectedCategory.value = id;
  }

  // Toggle wishlist
  void toggleWishlist(int productId) {
    if (wishlistIds.contains(productId)) {
      wishlistIds.remove(productId);
      Get.snackbar(
        'Dihapus',
        'Produk dihapus dari wishlist',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF333333),
        colorText: Colors.white,
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 1),
      );
    } else {
      wishlistIds.add(productId);
      Get.snackbar(
        '❤️ Wishlist',
        'Produk ditambahkan ke wishlist',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFE74C3C),
        colorText: Colors.white,
        borderRadius: 12,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 1),
      );
    }
  }

  // Tambah ke keranjang
  void addToCart(ProductModel product) {
    cartCount.value++;
    Get.snackbar(
      '🛒 Ditambahkan',
      '${product.name} masuk ke keranjang',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF00D4AA),
      colorText: Colors.white,
      borderRadius: 12,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  // Ganti banner
  void changeBanner(int index) {
    currentBannerIndex.value = index;
  }

  // Format harga ke Rupiah
  String formatPrice(double price) {
    final formatted = price.toStringAsFixed(0);
    final buffer = StringBuffer();
    int count = 0;
    for (int i = formatted.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) buffer.write('.');
      buffer.write(formatted[i]);
      count++;
    }
    return 'Rp ${buffer.toString().split('').reversed.join()}';
  }

  // Logout
  void logout() {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF1E1E2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Logout',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text('Apakah kamu yakin ingin keluar?',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              Get.offAllNamed('/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE74C3C),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}