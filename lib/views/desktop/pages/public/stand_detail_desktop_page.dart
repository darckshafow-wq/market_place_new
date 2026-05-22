import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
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
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF0F172A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Tech Banner & Profile
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 300,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0F172A),
                    image: DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1518770660439-4636190af475?q=80&w=2070'), // Tech/Circuit background placeholder
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(Color(0xCC0F172A), BlendMode.darken),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -60,
                  left: 60,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white, 
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20)],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.network(stand.logoUrl, width: 120, height: 120, fit: BoxFit.cover, errorBuilder: (c,e,s) => Container(width: 120, height: 120, color: Colors.grey.shade200, child: const Icon(Icons.precision_manufacturing_rounded, size: 40))),
                        ),
                      ),
                      const SizedBox(width: 32),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 70),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              stand.name.toUpperCase(), 
                              style: GoogleFonts.plusJakartaSans(fontSize: 40, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 2)
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(color: AppTheme.accentColor.withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.star_rounded, color: AppTheme.accentColor, size: 18),
                                      const SizedBox(width: 6),
                                      Text('${stand.rating}', style: GoogleFonts.inter(color: AppTheme.accentColor, fontWeight: FontWeight.bold)),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text('${stand.reviewsCount} avis certifiés', style: GoogleFonts.inter(color: Colors.grey.shade400, fontSize: 14)),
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
            const SizedBox(height: 100),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Side: Stand Info
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.info_outline_rounded, color: Color(0xFF0F172A)),
                              const SizedBox(width: 12),
                              Text('À propos du Stand', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.bold, color: const Color(0xFF0F172A))),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Text(
                            stand.description, 
                            style: GoogleFonts.inter(fontSize: 15, color: const Color(0xFF64748B), height: 1.6),
                          ),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.chat_bubble_outline_rounded),
                              label: const Text('Contacter le Vendeur'),
                              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F172A)),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                  // Right Side: Products
                  Expanded(
                    flex: 8,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Catalogue Technique', style: GoogleFonts.plusJakartaSans(fontSize: 28, fontWeight: FontWeight.w900, color: const Color(0xFF0F172A))),
                        const SizedBox(height: 8),
                        Text('Tous les composants et pièces disponibles', style: GoogleFonts.inter(fontSize: 15, color: const Color(0xFF64748B))),
                        const SizedBox(height: 32),
                        _standProducts.isEmpty
                            ? Container(
                                padding: const EdgeInsets.all(40),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFE2E8F0))),
                                child: Column(
                                  children: [
                                    const Icon(Icons.inventory_2_outlined, size: 48, color: Color(0xFFCBD5E1)),
                                    const SizedBox(height: 16),
                                    Text('Inventaire vide.', style: GoogleFonts.inter(color: const Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              )
                            : GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 3,
                                  childAspectRatio: 0.75,
                                  mainAxisSpacing: 24,
                                  crossAxisSpacing: 24,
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
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
