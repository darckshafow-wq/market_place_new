import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/catalog_controller.dart';
import 'package:market_piece_new/controllers/cart_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProductDetailPage extends StatefulWidget {
  final String productId;

  const ProductDetailPage({super.key, required this.productId});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogController>();
    
    // Safety check to avoid "Bad state: No element"
    final products = catalog.products.where((p) => p.id == widget.productId);
    
    if (products.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(backgroundColor: Colors.white, elevation: 0, leading: const BackButton(color: Color(0xFF064E3B))),
        body: const Center(child: CircularProgressIndicator(color: Color(0xFF065F46))),
      );
    }

    final product = products.first;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(context, product),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCategoryAndRating(product),
                  const SizedBox(height: 16),
                  _buildTitleAndPrice(product),
                  const SizedBox(height: 24),
                  _buildSellerInfo(product),
                  const SizedBox(height: 32),
                  const _SectionTitle(title: 'Description'),
                  const SizedBox(height: 12),
                  _buildDescription(product),
                  const SizedBox(height: 32),
                  _buildQuantitySelector(),
                  const SizedBox(height: 140), // Space for bottom bar
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomBar(context, product),
    );
  }

  Widget _buildCategoryAndRating(product) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFF0FDF4),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            (product.category ?? 'GÉNÉRAL').toUpperCase(),
            style: const TextStyle(color: Color(0xFF059669), fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
        const Row(
          children: [
            Icon(Icons.star_rounded, color: Color(0xFFFFB800), size: 20),
            SizedBox(width: 4),
            Text('4.8', style: TextStyle(color: Color(0xFF111827), fontWeight: FontWeight.bold)),
            Text(' (120 avis)', style: TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
          ],
        ),
      ],
    );
  }

  Widget _buildTitleAndPrice(product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          product.name,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          product.formattedPrice,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF065F46),
          ),
        ),
      ],
    );
  }

  Widget _buildSellerInfo(product) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.storefront_rounded, color: Color(0xFF064E3B)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Vendu par', style: TextStyle(color: Color(0xFF6B7280), fontSize: 11)),
                Text(
                  'Stand de la Paix',
                  style: GoogleFonts.plusJakartaSans(color: const Color(0xFF111827), fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('Voir le stand', style: TextStyle(color: Color(0xFF059669), fontSize: 13, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(product) {
    return Text(
      product.description.isEmpty ? 'Ce produit d\'exception est sélectionné avec soin pour sa qualité et son authenticité.' : product.description,
      style: GoogleFonts.inter(color: const Color(0xFF4B5563), height: 1.6, fontSize: 15),
    );
  }

  Widget _buildQuantitySelector() {
    return Row(
      children: [
        const _SectionTitle(title: 'Quantité'),
        const Spacer(),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              _buildQtyBtn(Icons.remove, () {
                if (_quantity > 1) setState(() => _quantity--);
              }),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text('$_quantity', style: const TextStyle(color: Color(0xFF111827), fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              _buildQtyBtn(Icons.add, () => setState(() => _quantity++)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return IconButton(
      icon: Icon(icon, color: const Color(0xFF064E3B), size: 20),
      onPressed: onTap,
    );
  }

  Widget _buildSliverAppBar(BuildContext context, product) {
    return SliverAppBar(
      expandedHeight: 400,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF064E3B), size: 18),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      actions: [
        CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(icon: const Icon(Icons.favorite_border_rounded, color: Color(0xFF064E3B), size: 20), onPressed: () {}),
        ),
        const SizedBox(width: 8),
        CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(icon: const Icon(Icons.share_rounded, color: Color(0xFF064E3B), size: 20), onPressed: () {}),
        ),
        const SizedBox(width: 16),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: CachedNetworkImage(
          imageUrl: product.imageUrl ?? 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800',
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context, product) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          )
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Prix total', style: TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
                Text(
                  '${(product.price * _quantity).toInt()} FCFA',
                  style: GoogleFonts.plusJakartaSans(color: const Color(0xFF064E3B), fontSize: 22, fontWeight: FontWeight.w800),
                ),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: SizedBox(
                height: 60,
                child: ElevatedButton(
                  onPressed: () async {
                    final cart = context.read<CartController>();
                    final success = await cart.addToCart(product.id, _quantity);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(success ? 'Ajouté au panier !' : 'Erreur: ${cart.errorMessage}'),
                          backgroundColor: success ? const Color(0xFF065F46) : Colors.red,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF065F46),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Text('Ajouter au panier', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.plusJakartaSans(color: const Color(0xFF111827), fontSize: 18, fontWeight: FontWeight.bold),
    );
  }
}
