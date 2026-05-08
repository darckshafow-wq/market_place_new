import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:market_piece_new/controllers/stand_controller.dart';
import 'package:market_piece_new/controllers/catalog_controller.dart';
import 'package:market_piece_new/models/stand.dart';
import 'package:market_piece_new/models/product_model.dart';
import 'package:market_piece_new/views/widgets/product_card.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';

class StandDetailDesktopPage extends StatefulWidget {
  final String standId;
  const StandDetailDesktopPage({super.key, required this.standId});

  @override
  State<StandDetailDesktopPage> createState() => _StandDetailDesktopPageState();
}

class _StandDetailDesktopPageState extends State<StandDetailDesktopPage> {
  Stand? _stand;
  bool _isLoading = true;
  List<ProductModel> _standProducts = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final standController = context.read<StandController>();
    final catalogController = context.read<CatalogController>();

    // Charger le stand
    final stand = await standController.getStandById(widget.standId);

    // Charger les produits du stand depuis le backend
    await catalogController.fetchProducts(refresh: true);
    final products = catalogController.products
        .where((p) => p.standId == widget.standId)
        .toList();

    if (mounted) {
      setState(() {
        _stand = stand;
        _standProducts = products;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_stand == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Stand introuvable')),
        body: const Center(child: Text('Impossible de charger ce stand.')),
      );
    }

    final stand = _stand!;

    return Scaffold(
      appBar: AppBar(title: Text(stand.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner & Profile
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                  ),
                ),
                Positioned(
                  bottom: -50,
                  left: 50,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: CircleAvatar(radius: 60, backgroundImage: NetworkImage(stand.logoUrl)),
                      ),
                      const SizedBox(width: 20),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 60),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(stand.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.orange, size: 20),
                                Text(' ${stand.rating} (${stand.reviewsCount} avis)', style: const TextStyle(color: Colors.white, fontSize: 16)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 70),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('À propos de la boutique', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(stand.description, style: const TextStyle(fontSize: 16, color: Colors.black54)),
                  const SizedBox(height: 40),
                  const Divider(),
                  const SizedBox(height: 20),
                  Text('Produits de ${stand.name}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  _standProducts.isEmpty
                      ? const Center(child: Text('Aucun produit pour ce stand.'))
                      : GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            childAspectRatio: 0.75,
                            mainAxisSpacing: 20,
                            crossAxisSpacing: 20,
                          ),
                          itemCount: _standProducts.length,
                          itemBuilder: (context, index) {
                            return ProductCard(product: _standProducts[index]);
                          },
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
