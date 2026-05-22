import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/stand_controller.dart';
import 'package:market_piece_new/models/stand.dart';
import 'package:market_piece_new/views/desktop/pages/public/stand_detail_desktop_page.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';

class StandsDesktopPage extends StatefulWidget {
  const StandsDesktopPage({super.key});

  @override
  State<StandsDesktopPage> createState() => _StandsDesktopPageState();
}

class _StandsDesktopPageState extends State<StandsDesktopPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<StandController>().fetchStands());
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<StandController>();
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    if (controller.isLoading && controller.stands.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.error != null && controller.stands.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off, size: 60, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(controller.error!, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => controller.fetchStands(),
              child: const Text('Réessayer'),
            ),
          ],
        ),
      );
    }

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
                  'Explorez les Stands',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.primaryColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Découvrez des vendeurs certifiés et leurs collections uniques.',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: controller.stands.isEmpty
                ? const Center(child: Text('Aucun stand disponible pour le moment.'))
                : GridView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: isDesktop ? 40 : 20,
                      vertical: 8,
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isDesktop ? 3 : 1,
                      childAspectRatio: isDesktop ? 1.2 : 1.4,
                      mainAxisSpacing: 24,
                      crossAxisSpacing: 24,
                    ),
                    itemCount: controller.stands.length,
                    itemBuilder: (context, index) {
                      return _StandCard(stand: controller.stands[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _StandCard extends StatefulWidget {
  final Stand stand;
  const _StandCard({required this.stand});

  @override
  State<_StandCard> createState() => _StandCardState();
}

class _StandCardState extends State<_StandCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        transform: _isHovered 
            ? (Matrix4.identity()..translate(0, -12, 0)) 
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: _isHovered 
                  ? AppTheme.primaryColor.withOpacity(0.12) 
                  : Colors.black.withOpacity(0.05),
              blurRadius: _isHovered ? 40 : 25,
              offset: Offset(0, _isHovered ? 20 : 12),
            ),
          ],
          border: Border.all(
            color: _isHovered 
                ? AppTheme.primaryColor.withOpacity(0.3) 
                : Colors.grey.shade100,
            width: 2,
          ),
        ),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => StandDetailDesktopPage(standId: widget.stand.id),
              ),
            );
          },
          borderRadius: BorderRadius.circular(28),
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.primaryColor,
                            AppTheme.accentColor,
                          ],
                        ),
                      ),
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        padding: const EdgeInsets.all(2),
                        child: CircleAvatar(
                          radius: 38,
                          backgroundColor: Colors.grey.shade50,
                          backgroundImage: NetworkImage(widget.stand.logoUrl),
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.stand.name,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.primaryColor,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star_rounded, color: Colors.orange, size: 18),
                                const SizedBox(width: 6),
                                Text(
                                  widget.stand.rating.toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 13,
                                    color: Colors.orange,
                                  ),
                                ),
                                Text(
                                  ' (${widget.stand.reviewsCount} avis)',
                                  style: TextStyle(
                                    color: Colors.orange.withOpacity(0.8),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  widget.stand.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    color: Colors.grey.shade600,
                    fontSize: 15,
                    height: 1.6,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Spacer(),
                const Divider(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.verified_rounded, color: Color(0xFF10B981), size: 16),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Boutique Officielle',
                          style: GoogleFonts.plusJakartaSans(
                            color: const Color(0xFF059669),
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: _isHovered ? AppTheme.primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _isHovered ? AppTheme.primaryColor : AppTheme.primaryColor.withOpacity(0.3),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Explorer',
                            style: GoogleFonts.plusJakartaSans(
                              color: _isHovered ? Colors.white : AppTheme.primaryColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 16,
                            color: _isHovered ? Colors.white : AppTheme.primaryColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
