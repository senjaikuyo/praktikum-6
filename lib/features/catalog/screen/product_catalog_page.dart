import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_cubit.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_model.dart';
import 'package:praktikum06_rest_api/features/catalog/logic/product_state.dart';
import 'package:praktikum06_rest_api/features/catalog/screen/product_detail_page.dart';
import 'package:praktikum06_rest_api/features/catalog/screen/widgets/category_filter_bar.dart';
import 'package:praktikum06_rest_api/features/catalog/screen/widgets/product_error_view.dart';
import 'package:praktikum06_rest_api/features/catalog/screen/widgets/product_grid_card.dart';
import 'package:praktikum06_rest_api/features/catalog/screen/widgets/product_loading_view.dart';

class ProductCatalogPage extends StatelessWidget {
  const ProductCatalogPage({super.key});

  void _openDetail(BuildContext context, ProductModel product) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailPage(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FakeStore Katalog'),
        backgroundColor: const Color(0xFF064E3B),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Simulasi HTTP 404',
            icon: const Icon(Icons.error_outline),
            onPressed: () =>
                context.read<ProductCubit>().loadProducts(force404: true),
          ),
        ],
      ),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          final activeCategory = switch (state) {
            ProductInitial() => ProductCategory.all,
            ProductLoading(selectedCategory: final cat) => cat,
            ProductLoaded(selectedCategory: final cat) => cat,
            ProductError(selectedCategory: final cat) => cat,
          };

          return Column(
            children: [
              CategoryFilterBar(
                selectedCategory: activeCategory,
                onSelected: (cat) =>
                    context.read<ProductCubit>().selectCategory(cat),
              ),
              Expanded(
                child: switch (state) {
                  ProductInitial() => const SizedBox.shrink(),
                  ProductLoading() => const ProductLoadingView(),
                  ProductError(message: final msg, isOffline: final offline) =>
                    ProductErrorView(
                      message: msg,
                      isOffline: offline,
                      onRetry: () =>
                          context.read<ProductCubit>().loadProducts(),
                    ),
                  ProductLoaded(products: final products) => RefreshIndicator(
                    onRefresh: () =>
                        context.read<ProductCubit>().loadProducts(),
                    child: GridView.builder(
                      padding: const EdgeInsets.all(14),
                      physics: const AlwaysScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.72,
                          ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return ProductGridCard(
                          product: product,
                          onTap: () => _openDetail(context, product),
                        );
                      },
                    ),
                  ),
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
