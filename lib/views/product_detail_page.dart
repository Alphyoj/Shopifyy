import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/product.dart';
import '../../controllers/cart_controller.dart';
import '../../models/cart_item.dart';
import '../../utils/format.dart';

class ProductDetailArgs {
  final Product product;
  ProductDetailArgs(this.product);
}

class ProductDetailPage extends StatelessWidget {
  final ProductDetailArgs args;
  const ProductDetailPage({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    final p = args.product;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.read<CartController>().add(
                CartItem(
                  productId: p.id,
                  title: p.title,
                  image: p.image,
                  price: p.price.toDouble(),
                  qty: 1,
                ),
              );
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
        },
        icon: const Icon(Icons.add_shopping_cart),
        label: const Text('Add to Cart'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Hero(
              tag: 'p_${p.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  color: cs.surfaceVariant,
                  child: Image.network(p.image, fit: BoxFit.contain),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(p.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(money(p.price), style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(p.description),
          const SizedBox(height: 64),
        ],
      ),
    );
  }
}
