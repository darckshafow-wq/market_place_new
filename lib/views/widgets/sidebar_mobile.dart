import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/auth_controller.dart';
import 'package:market_piece_new/core/routing/app_router.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final user = auth.currentUser;
    final isVendeur = user?.isMarket ?? false;

    return Drawer(
      backgroundColor: AppTheme.surfaceColor,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Header
            Container(
              padding: const EdgeInsets.all(24.0),
              decoration: const BoxDecoration(
                color: Color(0xFF064E3B),
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(32)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                        child: Text(
                          user != null ? user.email[0].toUpperCase() : '?',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF064E3B),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.email.split('@')[0].toUpperCase() ?? 'VISITEUR',
                              style: GoogleFonts.plusJakartaSans(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            _RoleBadge(role: user?.role ?? 'guest'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),

            // Navigation Section
            _sectionTitle('MENU PRINCIPAL'),
            _buildItem(context, Icons.home_rounded, 'Accueil', AppRoutes.home),
            _buildItem(context, Icons.grid_view_rounded, 'Catalogue', AppRoutes.catalog),
            _buildItem(context, Icons.storefront_rounded, 'Les Stands', AppRoutes.stands),
            
            const SizedBox(height: 16),
            _sectionTitle('COMPTE'),
            _buildItem(context, Icons.person_outline_rounded, 'Mon Profil', AppRoutes.profile),
            _buildItem(context, Icons.shopping_bag_outlined, 'Mes Commandes', AppRoutes.orders),
            _buildItem(context, Icons.favorite_border_rounded, 'Mes Favoris', AppRoutes.home),

            if (isVendeur) ...[
              const SizedBox(height: 16),
              _sectionTitle('VENDEUR', color: const Color(0xFF059669)),
              _buildItem(context, Icons.add_circle_outline_rounded, 'Ajouter Produit', AppRoutes.home, isAccent: true),
              _buildItem(context, Icons.analytics_outlined, 'Statistiques', AppRoutes.home, isAccent: true),
            ],

            const Spacer(),

            // Logout
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: InkWell(
                onTap: () async {
                  await auth.logout();
                  if (context.mounted) {
                    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.welcome, (route) => false);
                  }
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.logout_rounded, color: Color(0xFFEF4444), size: 20),
                      SizedBox(width: 12),
                      Text(
                        'Déconnexion',
                        style: TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: color ?? const Color(0xFF9CA3AF),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, IconData icon, String title, String route, {bool isAccent = false}) {
    final currentRoute = ModalRoute.of(context)?.settings.name;
    final isActive = currentRoute == route;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: ListTile(
        onTap: () {
          Navigator.pop(context);
          if (!isActive) Navigator.pushNamed(context, route);
        },
        leading: Icon(
          icon,
          color: isActive ? const Color(0xFF065F46) : (isAccent ? const Color(0xFF059669) : const Color(0xFF6B7280)),
          size: 22,
        ),
        title: Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            color: isActive ? const Color(0xFF065F46) : (isAccent ? const Color(0xFF059669) : const Color(0xFF374151)),
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
            fontSize: 15,
          ),
        ),
        tileColor: isActive ? const Color(0xFF065F46).withOpacity(0.08) : Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        dense: true,
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final String role;
  const _RoleBadge({required this.role});

  @override
  Widget build(BuildContext context) {
    String label = role == 'market' ? 'Vendeur' : (role == 'super_admin' ? 'Admin' : 'Client');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label.toUpperCase(),
        style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w900, color: Colors.white),
      ),
    );
  }
}
