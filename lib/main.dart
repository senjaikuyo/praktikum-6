import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:praktikum06_rest_api/core/dio_client.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_cubit.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_repository.dart';
import 'package:praktikum06_rest_api/features/catalog/screen/product_catalog_page.dart';

void main() {
  final dioClient = DioClient(appVersion: '1.0.0');
  final productRepository = ProductRepository(dioClient);

  runApp(FakeStoreApp(repository: productRepository));
}

class FakeStoreApp extends StatelessWidget {
  const FakeStoreApp({super.key, required this.repository});

  final ProductRepository repository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductCubit(repository)..loadProducts(),
      child: MaterialApp(
        title: 'FakeStore API Catalog',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF064E3B)),
          useMaterial3: true,
        ),
        home: const ProductCatalogPage(),
      ),
    );
  }
}
