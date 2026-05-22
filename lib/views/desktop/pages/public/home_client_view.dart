import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/catalog_controller.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';
import 'package:market_piece_new/views/widgets/product_card.dart';

class HomeClientView extends StatefulWidget {
  const HomeClientView({super.key});

  @override
  State<HomeClientView> createState() => _HomeClientViewState();
}

class _HomeClientViewState extends State<HomeClientView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CatalogController>().fetchProducts();
      context.read<CatalogController>().fetchCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 40 : 20,
        vertical: 32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Search & Hero Section (Optimized) ──
          if (isDesktop) 
            _buildDesktopHero()
          else
            _buildMobileStyleSearch(),

          const SizedBox(height: 40),

          // ── Categories (Like Smartphone) ──
          _sectionTitle('CATEGORIES'),
          const SizedBox(height: 16),
          SizedBox(
            height: 45,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: catalog.categories.length,
              itemBuilder: (context, index) {
                final category = catalog.categories[index];
                final isSelected = catalog.selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) => catalog.setCategory(category),
                    backgroundColor: Colors.white,
                    selectedColor: AppTheme.primaryColor,
                    labelStyle: GoogleFonts.inter(
                      color: isSelected ? Colors.white : AppTheme.primaryColor,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      fontSize: 14,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: isSelected ? Colors.transparent : Colors.grey.shade200),
                    ),
                    showCheckmark: false,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 40),

          // ── Products Header ──
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _sectionTitle('NOS PRODUITS'),
              TextButton(
                onPressed: () {},
                child: Row(
                  children: [
                    Text(
                      'Voir tout',
                      style: GoogleFonts.plusJakartaSans(
                        color: AppTheme.accentColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_ios_rounded, size: 12, color: AppTheme.accentColor),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // ── Product Grid (Responsive) ──
          catalog.isLoading && catalog.products.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isDesktop ? 4 : 2,
                    childAspectRatio: isDesktop ? 0.8 : 0.72,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 24,
                  ),
                  itemCount: catalog.products.length,
                  itemBuilder: (context, index) {
                    return ProductCard(product: catalog.products[index]);
                  },
                ),
          
          const SizedBox(height: 60),
          
          // ── Features Section (Responsive) ──
          _buildFeatures(isDesktop),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w900,
        color: Colors.grey.shade400,
        letterSpacing: 1.5,
      ),
    );
  }

  Widget _buildDesktopHero() {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.primaryColor, AppTheme.primaryColor.withOpacity(0.8)],
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.2),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -50,
            bottom: -50,
            child: Icon(Icons.shopping_basket_rounded, size: 300, color: Colors.white.withOpacity(0.1)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Découvrez l\'Excellence\nà Portée de Main',
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primaryColor,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: const Text('Explorer la Boutique', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileStyleSearch() {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Rechercher un produit...',
          hintStyle: GoogleFonts.inter(color: Colors.grey.shade400, fontSize: 14),
          prefixIcon: Icon(Icons.search_rounded, color: Colors.grey.shade400, size: 22),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildFeatures(bool isDesktop) {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.03),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.05)),
      ),
      child: isDesktop 
          ? Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _featureItem(Icons.verified_user_rounded, 'Sécurité Totale', 'Paiements 100% sécurisés'),
                _featureItem(Icons.local_shipping_rounded, 'Livraison Express', 'Chez vous en 24/48h'),
                _featureItem(Icons.support_agent_rounded, 'Support 24/7', 'Une équipe à votre écoute'),
              ],
            )
          : Column(
              children: [
                _featureItem(Icons.verified_user_rounded, 'Sécurité Totale', 'Paiements 100% sécurisés'),
                const SizedBox(height: 32),
                _featureItem(Icons.local_shipping_rounded, 'Livraison Express', 'Chez vous en 24/48h'),
                const SizedBox(height: 32),
                _featureItem(Icons.support_agent_rounded, 'Support 24/7', 'Une équipe à votre écoute'),
              ],
            ),
    );
  }

  Widget _featureItem(IconData icon, String title, String subtitle) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 28, color: AppTheme.primaryColor),
        ),
        const SizedBox(height: 16),
        Text(title, style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800, fontSize: 16)),
        const SizedBox(height: 4),
        Text(subtitle, style: GoogleFonts.inter(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}
