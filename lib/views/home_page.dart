
import 'package:ecommerce_application/views/widgets/product_card.dart';
import 'package:ecommerce_application/views/widgets/search_sort_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../core/theme/theme_provider.dart';
import '../../routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.watch<ProductController>();
    final cart = context.watch<CartController>();
    final productController = context.read<ProductController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopifyy'),
        actions: [
         
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: () => context.read<ThemeProvider>().toggle(),
            icon: const Icon(Icons.brightness_6),
          ),
         
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                tooltip: 'Cart',
                onPressed: () => Navigator.pushNamed(context, Routes.cart),
                icon: const Icon(Icons.shopping_cart_outlined),
              ),
              if (cart.items.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text(
                      '${cart.items.length}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                )
            ],
          ),
        ],
      ),
      body: Column(
        children: [
         
          SearchSortBar(
            initial: product.query,
            sort: product.sort,
            onChanged: productController.search,
            onSort: productController.setSort,
          ),
        
          Expanded(
            child: Builder(
              builder: (context) {
                if (product.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (product.error != null) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Error: ${product.error}'),
                        const SizedBox(height: 8),
                        FilledButton(
                          onPressed: productController.fetchProducts,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                final items = product.items;
                if (items.isEmpty) {
                  return const Center(child: Text('No products match your search'));
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.64,
                  ),
                  itemCount: items.length,
                  itemBuilder: (ctx, i) => ProductCard(product: items[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
