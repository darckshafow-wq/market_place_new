import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/stand_controller.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:market_piece_new/core/routing/app_router.dart';

class StandsMobilePage extends StatefulWidget {
  const StandsMobilePage({super.key});

  @override
  State<StandsMobilePage> createState() => _StandsMobilePageState();
}

class _StandsMobilePageState extends State<StandsMobilePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StandController>().fetchStands();
    });
  }

  @override
  Widget build(BuildContext context) {
    final standController = context.watch<StandController>();

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: Text(
          'Les Stands',
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w800, 
            color: const Color(0xFF064E3B),
            fontSize: 22,
          ),
        ),
      ),
      body: standController.isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF065F46)))
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: standController.stands.length,
              itemBuilder: (context, index) {
                final stand = standController.stands[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.standDetail, arguments: stand.id);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      border: Border.all(color: const Color(0xFFF3F4F6)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Stand Cover / Logo
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                          child: CachedNetworkImage(
                            imageUrl: stand.logoUrl.isNotEmpty ? stand.logoUrl : 'https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=800',
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      stand.name,
                                      style: GoogleFonts.plusJakartaSans(
                                        color: const Color(0xFF111827),
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        const Icon(Icons.star_rounded, color: Color(0xFFFFB800), size: 16),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${stand.rating} (${stand.reviewsCount} avis)',
                                          style: GoogleFonts.inter(color: const Color(0xFF6B7280), fontSize: 13),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF0FDF4),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  'Visiter',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFF059669),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
