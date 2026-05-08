import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:market_piece_new/controllers/catalog_controller.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../widgets/product_card.dart';

class CatalogMobilePage extends StatefulWidget {
  const CatalogMobilePage({super.key});

  @override
  State<CatalogMobilePage> createState() => _CatalogMobilePageState();
}

class _CatalogMobilePageState extends State<CatalogMobilePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CatalogController>().fetchProducts();
      context.read<CatalogController>().fetchCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CatalogController>();

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: Text(
          'Explorer',
          style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Dynamic Categories
          Container(
            height: 64,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                final category = controller.categories[index];
                final isSelected = controller.selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: () => controller.setCategory(category),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        border: Border.all(
                          color: isSelected ? AppTheme.primaryColor : const Color(0xFFE2E8F0),
                        ),
                        boxShadow: isSelected ? AppTheme.elevatedShadow : null,
                      ),
                      child: Center(
                        child: Text(
                          category,
                          style: GoogleFonts.plusJakartaSans(
                            color: isSelected ? Colors.white : AppTheme.primaryColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          
          Expanded(
            child: controller.isLoading && controller.products.isEmpty
                ? const Center(child: CircularProgressIndicator(color: AppTheme.accentColor))
                : RefreshIndicator(
                    onRefresh: () => controller.fetchProducts(refresh: true),
                    child: GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.65,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                      ),
                      itemCount: controller.products.length,
                      itemBuilder: (context, index) {
                        return ProductCard(product: controller.products[index]);
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
