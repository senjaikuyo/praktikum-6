import 'package:praktikum06_rest_api/core/dio_client.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_model.dart';

class ProductRepository {
  ProductRepository(this._dioClient);

  final DioClient _dioClient;

  Future<List<ProductModel>> getProducts({
    ProductCategory category = ProductCategory.all,
    bool forceNotFoundError = false,
  }) async {
    final String endpoint;
    if (forceNotFoundError) {
      endpoint = '/products-invalid-404';
    } else if (category.apiSlug == null) {
      endpoint = '/products';
    } else {
      endpoint = '/products/category/${Uri.encodeComponent(category.apiSlug!)}';
    }

    final response = await _dioClient.client.get<List<dynamic>>(endpoint);
    final rawList = response.data ?? const [];

    return rawList
        .whereType<Map<String, dynamic>>()
        .map(ProductModel.fromJson)
        .toList(growable: false);
  }
}
