import 'package:praktikum06_rest_api/features/catalog/logic/product_model.dart';

sealed class ProductState {
  const ProductState();
}

final class ProductInitial extends ProductState {
  const ProductInitial();
}

final class ProductLoading extends ProductState {
  const ProductLoading({required this.selectedCategory});

  final ProductCategory selectedCategory;
}

final class ProductLoaded extends ProductState {
  const ProductLoaded({required this.products, required this.selectedCategory});

  final List<ProductModel> products;
  final ProductCategory selectedCategory;
}

final class ProductError extends ProductState {
  const ProductError({
    required this.message,
    required this.isOffline,
    required this.selectedCategory,
  });

  final String message;
  final bool isOffline;
  final ProductCategory selectedCategory;
}
