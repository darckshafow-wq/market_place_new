import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:market_piece_new/controllers/catalog_controller.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';
import 'package:market_piece_new/views/widgets/product_card.dart';

class HomeClientView extends StatelessWidget {
  const HomeClientView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CatalogController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Hero Banner ──
          Container(
            width: double.infinity,
            height: 350,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: AppTheme.primaryGradient,
              image: const DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=1200'),
                fit: BoxFit.cover,
                opacity: 0.3,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Les Meilleures Pièces\nSont Ici.',
                    style: TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold, height: 1.1),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Découvrez des milliers de produits certifiés au meilleur prix.',
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.primaryColor,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Découvrir la collection', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 60),

          // ── Barre de recherche & Filtres rapides ──
          Row(
            children: [
              const Text('Produits du moment', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const Spacer(),
              _buildFilterChip('Tous', true),
              _buildFilterChip('Électronique', false),
              _buildFilterChip('Mode', false),
              _buildFilterChip('Auto', false),
            ],
          ),
          
          const SizedBox(height: 40),

          // ── Grille de produits ──
          controller.isLoading
              ? const Center(child: CircularProgressIndicator())
              : GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 0.78,
                    mainAxisSpacing: 30,
                    crossAxisSpacing: 30,
                  ),
                  itemCount: controller.products.length,
                  itemBuilder: (context, index) {
                    return ProductCard(product: controller.products[index]);
                  },
                ),
          
          const SizedBox(height: 60),
          
          // ── Section Engagement ──
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildFeature(Icons.verified_user, 'Paiement Sécurisé', 'Orange, MTN, Wave & Visa'),
                _buildFeature(Icons.local_shipping, 'Livraison Rapide', 'À domicile ou en point relais'),
                _buildFeature(Icons.support_agent, 'Service Client 24/7', 'Nous sommes là pour vous aider'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(left: 12),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (v) {},
        backgroundColor: Colors.white,
        selectedColor: AppTheme.primaryColor,
        labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black87),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade200)),
      ),
    );
  }

  Widget _buildFeature(IconData icon, String title, String subtitle) {
    return Column(
      children: [
        Icon(icon, size: 40, color: AppTheme.primaryColor),
        const SizedBox(height: 16),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}
