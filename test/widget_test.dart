import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:praktikum06_rest_api/core/network_exception_handler.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_model.dart';

void main() {
  group('ProductModel.fromJson', () {
    test('memetakan payload lengkap dari FakeStore API', () {
      final product = ProductModel.fromJson({
        'id': 1,
        'title': 'Fjallraven Backpack',
        'price': 109.95,
        'description': 'Your perfect pack for everyday use.',
        'category': "men's clothing",
        'image': 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg',
        'rating': {'rate': 3.9, 'count': 120},
      });

      expect(product.id, 1);
      expect(product.title, 'Fjallraven Backpack');
      expect(product.price, 109.95);
      expect(product.category, "men's clothing");
      expect(product.rating.rate, 3.9);
      expect(product.rating.count, 120);
    });

    test('memberi nilai aman saat rating tidak ada', () {
      final product = ProductModel.fromJson({
        'id': 2,
        'title': 'Produk Uji',
        'price': 10,
      });

      expect(product.rating.rate, 0.0);
      expect(product.rating.count, 0);
      expect(product.description, 'Tidak ada deskripsi.');
      expect(product.category, 'Lainnya');
    });

    test('semua kategori punya slug API yang sesuai', () {
      expect(ProductCategory.all.apiSlug, isNull);
      expect(ProductCategory.electronics.apiSlug, 'electronics');
      expect(ProductCategory.mensClothing.apiSlug, "men's clothing");
      expect(ProductCategory.womensClothing.apiSlug, "women's clothing");
    });
  });

  group('NetworkExceptionHandler', () {
    test('menandai timeout sebagai masalah koneksi', () {
      final error = DioException(
        requestOptions: RequestOptions(path: '/products'),
        type: DioExceptionType.connectionTimeout,
      );

      expect(NetworkExceptionHandler.isConnectionIssue(error), isTrue);
      expect(NetworkExceptionHandler.parseError(error), contains('Timeout'));
    });

    test('menerjemahkan HTTP 404 menjadi pesan ramah', () {
      final error = DioException(
        requestOptions: RequestOptions(path: '/products-invalid-404'),
        type: DioExceptionType.badResponse,
        response: Response<dynamic>(
          requestOptions: RequestOptions(path: '/products-invalid-404'),
          statusCode: 404,
        ),
      );

      expect(NetworkExceptionHandler.isConnectionIssue(error), isFalse);
      expect(NetworkExceptionHandler.parseError(error), contains('HTTP 404'));
    });
  });
}
