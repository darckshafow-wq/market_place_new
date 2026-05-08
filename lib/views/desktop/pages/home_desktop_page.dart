import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/auth_controller.dart';
import 'package:market_piece_new/core/routing/app_router.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';
import 'package:market_piece_new/views/desktop/pages/home_client_view.dart';
import 'package:market_piece_new/views/desktop/pages/stands_desktop_page.dart';
import 'package:market_piece_new/views/desktop/pages/profile_desktop_page.dart';
import 'package:market_piece_new/views/mobile/pages/order/orders_page.dart';

class HomeDesktopPage extends StatefulWidget {
  const HomeDesktopPage({super.key});

  @override
  State<HomeDesktopPage> createState() => _HomeDesktopPageState();
}

class _HomeDesktopPageState extends State<HomeDesktopPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final user = auth.currentUser;
    final isVendeur = user?.isMarket ?? false;
    final isSuperAdmin = user?.isSuperAdmin ?? false;

    return Scaffold(
      body: Row(
        children: [
          // ── Sidebar ──
          Container(
            width: 270,
            color: const Color(0xFFF8FAFC),
            child: Column(
              children: [
                const SizedBox(height: 36),

                // Logo
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      const Icon(Icons.storefront_rounded, color: AppTheme.primaryColor, size: 32),
                      const SizedBox(width: 10),
                      Text(
                        'MarketPiece',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // ── Marketplace ──
                _sectionTitle('MARKETPLACE'),
                _sidebarItem(0, Icons.shopping_bag_outlined, Icons.shopping_bag_rounded, 'Boutique'),
                _sidebarItem(1, Icons.storefront_outlined, Icons.storefront_rounded, 'Les Stands'),

                const SizedBox(height: 8),
                const Divider(indent: 20, endIndent: 20),
                const SizedBox(height: 8),

                // ── Mon Compte ──
                _sectionTitle('MON COMPTE'),
                _sidebarItem(2, Icons.person_outline_rounded, Icons.person_rounded, 'Profil'),
                _sidebarItem(3, Icons.receipt_long_outlined, Icons.receipt_long_rounded, 'Mes Commandes'),

                // ── Menu Vendeur (role = market) ──
                if (isVendeur || isSuperAdmin) ...[
                  const SizedBox(height: 8),
                  const Divider(indent: 20, endIndent: 20),
                  const SizedBox(height: 8),
                  _sectionTitle('MA BOUTIQUE', color: AppTheme.accentColor),
                  _sidebarItem(4, Icons.add_circle_outline_rounded, Icons.add_circle_rounded, 'Nouveau produit', accent: true),
                  _sidebarItem(5, Icons.bar_chart_rounded, Icons.bar_chart_rounded, 'Statistiques', accent: true),
                ],

                const Spacer(),

                // ── Aide ──
                _sidebarItem(9, Icons.help_outline_rounded, Icons.help_rounded, 'Aide & Support'),
                const SizedBox(height: 12),

                // ── Profil compact en bas ──
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: AppTheme.primaryColor,
                        child: Text(
                          user != null ? user.email[0].toUpperCase() : '?',
                          style: GoogleFonts.plusJakartaSans(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user?.email ?? '—',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.primaryColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              _roleLabel(user?.role ?? 'guest'),
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.logout_rounded, size: 18, color: AppTheme.errorColor),
                        tooltip: 'Déconnexion',
                        onPressed: () async {
                          await auth.logout();
                          if (context.mounted) {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              AppRoutes.welcome,
                              (route) => false,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),

          const VerticalDivider(width: 1, thickness: 1),

          // ── Zone Contenu ──
          Expanded(
            child: Column(
              children: [
                _buildTopBar(context, user?.email),
                Expanded(
                  child: Container(
                    color: Colors.white,
                    child: _buildContent(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, {Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: color ?? Colors.grey.shade500,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _sidebarItem(int index, IconData icon, IconData activeIcon, String label, {bool accent = false}) {
    final isSelected = _selectedIndex == index;
    final color = accent ? AppTheme.accentColor : AppTheme.primaryColor;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: InkWell(
        onTap: () => setState(() => _selectedIndex = index),
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          decoration: BoxDecoration(
            color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                isSelected ? activeIcon : icon,
                color: isSelected || accent ? color : Colors.grey.shade500,
                size: 22,
              ),
              const SizedBox(width: 14),
              Text(
                label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected || accent ? color : Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, String? email) {
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Row(
        children: [
          // Page title
          Text(
            _pageTitle(),
            style: GoogleFonts.plusJakartaSans(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppTheme.primaryColor,
            ),
          ),
          const Spacer(),

          // Search bar
          Container(
            width: 360,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              style: GoogleFonts.inter(fontSize: 13),
              decoration: InputDecoration(
                hintText: 'Rechercher un produit, un stand...',
                hintStyle: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade400),
                prefixIcon: const Icon(Icons.search_rounded, size: 18, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 11),
              ),
            ),
          ),
          const SizedBox(width: 20),

          // Notifications
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: AppTheme.primaryColor),
            onPressed: () {},
          ),
          const SizedBox(width: 8),

          // Avatar
          CircleAvatar(
            radius: 18,
            backgroundColor: AppTheme.primaryColor,
            child: Text(
              email != null && email.isNotEmpty ? email[0].toUpperCase() : '?',
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _pageTitle() {
    switch (_selectedIndex) {
      case 0: return 'Boutique';
      case 1: return 'Les Stands';
      case 2: return 'Mon Profil';
      case 3: return 'Mes Commandes';
      case 4: return 'Nouveau produit';
      case 5: return 'Statistiques';
      default: return 'MarketPiece';
    }
  }

  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0: return const HomeClientView();
      case 1: return const StandsDesktopPage();
      case 2: return const ProfileDesktopPage();
      case 3: return const OrdersPage();
      default:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.construction_rounded, size: 64, color: Colors.grey.shade200),
              const SizedBox(height: 16),
              Text(
                'Bientôt disponible',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
    }
  }

  String _roleLabel(String role) {
    switch (role) {
      case 'market': return 'Vendeur';
      case 'super_admin': return 'Admin';
      case 'user': return 'Client';
      default: return 'Invité';
    }
  }
}
