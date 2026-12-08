import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:praktikum06_rest_api/core/network_exception_handler.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_model.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_repository.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this._repository) : super(const ProductInitial());

  final ProductRepository _repository;
  ProductCategory _activeCategory = ProductCategory.all;

  ProductCategory get activeCategory => _activeCategory;

  Future<void> loadProducts({
    ProductCategory? category,
    bool force404 = false,
  }) async {
    if (category != null) {
      _activeCategory = category;
    }

    emit(ProductLoading(selectedCategory: _activeCategory));

    try {
      final items = await _repository.getProducts(
        category: _activeCategory,
        forceNotFoundError: force404,
      );
      emit(ProductLoaded(products: items, selectedCategory: _activeCategory));
    } catch (error) {
      emit(
        ProductError(
          message: NetworkExceptionHandler.parseError(error),
          isOffline: NetworkExceptionHandler.isConnectionIssue(error),
          selectedCategory: _activeCategory,
        ),
      );
    }
  }

  Future<void> selectCategory(ProductCategory category) {
    return loadProducts(category: category);
  }
}
