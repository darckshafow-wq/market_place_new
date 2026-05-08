import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/stand_controller.dart';
import 'package:market_piece_new/controllers/catalog_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:market_piece_new/models/stand.dart';
import 'package:market_piece_new/views/widgets/product_card.dart';

class StandDetailPage extends StatefulWidget {
  final String standId;

  const StandDetailPage({super.key, required this.standId});

  @override
  State<StandDetailPage> createState() => _StandDetailPageState();
}

class _StandDetailPageState extends State<StandDetailPage> {
  Stand? _stand;
  bool _isInit = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInit) {
      final stands = context.read<StandController>().stands;
      try {
        _stand = stands.firstWhere((s) => s.id == widget.standId);
      } catch (_) {
        // Stand non trouvé
      }
      _isInit = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_stand == null) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator(color: Color(0xFF065F46))),
      );
    }

    final stand = _stand!;
    final catalog = context.watch<CatalogController>();
    // Filtrer les produits de ce stand (simulation avec les 4 premiers pour l'instant)
    final standProducts = catalog.products.take(4).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(context, stand),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStandTitle(stand),
                  const SizedBox(height: 24),
                  _buildHeaderActions(stand),
                  const SizedBox(height: 32),
                  const _SectionTitle(title: 'À propos'),
                  const SizedBox(height: 12),
                  _buildDescription(stand),
                  const SizedBox(height: 32),
                  const _SectionTitle(title: 'Produits du stand'),
                  const SizedBox(height: 16),
                  _buildProductGrid(standProducts),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderActions(Stand stand) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add_rounded, size: 20),
            label: const Text('Suivre le stand'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF065F46),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              elevation: 0,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.chat_bubble_outline_rounded, color: Color(0xFF064E3B)),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildStandTitle(Stand stand) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          stand.name,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Color(0xFFFFB800), size: 20),
            const SizedBox(width: 4),
            Text(
              '${stand.rating} (${stand.reviewsCount} avis)',
              style: GoogleFonts.inter(color: const Color(0xFF6B7280), fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 16),
            const Icon(Icons.verified_rounded, color: Color(0xFF3B82F6), size: 18),
            const SizedBox(width: 4),
            const Text('Vérifié', style: TextStyle(color: Color(0xFF3B82F6), fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _buildDescription(Stand stand) {
    return Text(
      stand.description.isEmpty ? 'Ce stand propose une sélection unique de produits de haute qualité, sélectionnés pour leur authenticité.' : stand.description,
      style: GoogleFonts.inter(color: const Color(0xFF4B5563), height: 1.6, fontSize: 14),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, Stand stand) {
    return SliverAppBar(
      expandedHeight: 280,
      backgroundColor: Colors.white,
      elevation: 0,
      pinned: true,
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
      flexibleSpace: FlexibleSpaceBar(
        background: CachedNetworkImage(
          imageUrl: stand.logoUrl.isNotEmpty ? stand.logoUrl : 'https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=800',
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildProductGrid(List standProducts) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
      ),
      itemCount: standProducts.length,
      itemBuilder: (context, index) {
        return ProductCard(product: standProducts[index]);
      },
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
