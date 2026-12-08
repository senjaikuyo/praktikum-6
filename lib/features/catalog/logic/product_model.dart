enum ProductCategory {
  all('All', null),
  electronics('Electronics', 'electronics'),
  jewelery('Jewelery', 'jewelery'),
  mensClothing("Men's Clothing", "men's clothing"),
  womensClothing("Women's Clothing", "women's clothing");

  const ProductCategory(this.label, this.apiSlug);

  final String label;
  final String? apiSlug;
}

class ProductRating {
  const ProductRating({required this.rate, required this.count});

  final double rate;
  final int count;

  factory ProductRating.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const ProductRating(rate: 0.0, count: 0);
    }
    return ProductRating(
      rate: (json['rate'] as num?)?.toDouble() ?? 0.0,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );
  }
}

class ProductModel {
  const ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final ProductRating rating;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final ratingMap = json['rating'] as Map<String, dynamic>?;
    return ProductModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? 'Produk Tanpa Judul',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      description: json['description']?.toString() ?? 'Tidak ada deskripsi.',
      category: json['category']?.toString() ?? 'Lainnya',
      image: json['image']?.toString() ?? '',
      rating: ProductRating.fromJson(ratingMap),
    );
  }
}
