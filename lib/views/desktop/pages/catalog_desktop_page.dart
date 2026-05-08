import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:market_piece_new/controllers/catalog_controller.dart';
import 'package:market_piece_new/views/widgets/product_card.dart';

class CatalogDesktopPage extends StatefulWidget {
  const CatalogDesktopPage({super.key});

  @override
  State<CatalogDesktopPage> createState() => _CatalogDesktopPageState();
}

class _CatalogDesktopPageState extends State<CatalogDesktopPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<CatalogController>().fetchProducts());
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CatalogController>();

    return Scaffold(
      backgroundColor: Colors.transparent, // Car déjà dans un Scaffold parent
      body: controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 0.8,
                mainAxisSpacing: 24,
                crossAxisSpacing: 24,
              ),
              itemCount: controller.products.length,
              itemBuilder: (context, index) {
                return ProductCard(product: controller.products[index]);
              },
            ),
    );
  }
}
