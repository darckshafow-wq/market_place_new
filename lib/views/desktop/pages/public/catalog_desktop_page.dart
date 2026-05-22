import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/catalog_controller.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';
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
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 40 : 20,
              vertical: 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Catalogue Produits',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.primaryColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Découvrez notre sélection exclusive de produits certifiés.',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: controller.isLoading
                ? const Center(child: CircularProgressIndicator())
                : GridView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: isDesktop ? 40 : 20,
                      vertical: 8,
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isDesktop ? 4 : 2,
                      childAspectRatio: isDesktop ? 0.8 : 0.72,
                      mainAxisSpacing: 24,
                      crossAxisSpacing: 24,
                    ),
                    itemCount: controller.products.length,
                    itemBuilder: (context, index) {
                      return ProductCard(product: controller.products[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
