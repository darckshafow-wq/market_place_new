import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/auth_controller.dart';
import 'package:market_piece_new/core/routing/app_router.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';
import 'package:market_piece_new/views/desktop/pages/public/home_client_view.dart';
import 'package:market_piece_new/views/desktop/pages/public/stands_desktop_page.dart';
import 'package:market_piece_new/views/desktop/pages/public/profile_desktop_page.dart';
import 'package:market_piece_new/views/mobile/pages/order/orders_page.dart';

class HomeDesktopPage extends StatefulWidget {
  const HomeDesktopPage({super.key});

  @override
  State<HomeDesktopPage> createState() => _HomeDesktopPageState();
}

class _HomeDesktopPageState extends State<HomeDesktopPage> {
  int _selectedIndex = 0;
  final List<int> _history = [0];

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return;
    setState(() {
      _selectedIndex = index;
      _history.add(index);
    });
  }

  void _goBack() {
    if (_history.length > 1) {
      setState(() {
        _history.removeLast();
        _selectedIndex = _history.last;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final user = auth.currentUser;
    final isVendeur = user?.isMarket ?? false;
    final isSuperAdmin = user?.isSuperAdmin ?? false;
    final size = MediaQuery.of(context).size;
    final isCompact = size.width < 1100;

    return Scaffold(
      body: Row(
        children: [
          // ── Sidebar ──
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isCompact ? 80 : 280,
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              border: Border(right: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Column(
              children: [
                const SizedBox(height: 36),

                // Logo
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: isCompact ? 0 : 24),
                  child: Row(
                    mainAxisAlignment: isCompact ? MainAxisAlignment.center : MainAxisAlignment.start,
                    children: [
                      const Icon(Icons.storefront_rounded, color: AppTheme.primaryColor, size: 32),
                      if (!isCompact) ...[
                        const SizedBox(width: 12),
                        Text(
                          'MarketPiece',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.primaryColor,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // ── Marketplace ──
                if (!isCompact) _sectionTitle('MARKETPLACE'),
                _sidebarItem(0, Icons.shopping_bag_outlined, Icons.shopping_bag_rounded, 'Boutique', isCompact),
                _sidebarItem(1, Icons.storefront_outlined, Icons.storefront_rounded, 'Les Stands', isCompact),

                const SizedBox(height: 12),
                const Divider(indent: 20, endIndent: 20),
                const SizedBox(height: 12),

                // ── Mon Compte ──
                if (!isCompact) _sectionTitle('MON COMPTE'),
                _sidebarItem(2, Icons.person_outline_rounded, Icons.person_rounded, 'Profil', isCompact),
                _sidebarItem(3, Icons.receipt_long_outlined, Icons.receipt_long_rounded, 'Mes Commandes', isCompact),

                // ── Menu Vendeur ──
                if (isVendeur || isSuperAdmin) ...[
                  const SizedBox(height: 12),
                  const Divider(indent: 20, endIndent: 20),
                  const SizedBox(height: 12),
                  if (!isCompact) _sectionTitle('MA BOUTIQUE', color: AppTheme.accentColor),
                  _sidebarItem(4, Icons.add_circle_outline_rounded, Icons.add_circle_rounded, 'Nouveau produit', isCompact, accent: true),
                  _sidebarItem(5, Icons.bar_chart_rounded, Icons.bar_chart_rounded, 'Statistiques', isCompact, accent: true),
                ],

                const Spacer(),

                // ── Déconnexion ──
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: InkWell(
                    onTap: () async {
                      await auth.logout();
                      if (!context.mounted) return;
                      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.welcome, (route) => false);
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        color: AppTheme.errorColor.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: isCompact ? MainAxisAlignment.center : MainAxisAlignment.start,
                        children: [
                          const Icon(Icons.logout_rounded, size: 20, color: AppTheme.errorColor),
                          if (!isCompact) ...[
                            const SizedBox(width: 12),
                            Text(
                              'Déconnexion',
                              style: GoogleFonts.plusJakartaSans(
                                color: AppTheme.errorColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),

          // ── Zone Contenu ──
          Expanded(
            child: Column(
              children: [
                _buildTopBar(context, user?.email),
                Expanded(
                  child: Container(
                    color: Colors.white,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: _buildContent(),
                    ),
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
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: color ?? Colors.grey.shade400,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _sidebarItem(int index, IconData icon, IconData activeIcon, String label, bool isCompact, {bool accent = false}) {
    final isSelected = _selectedIndex == index;
    final color = accent ? AppTheme.accentColor : AppTheme.primaryColor;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Tooltip(
        message: isCompact ? label : '',
        child: InkWell(
          onTap: () => _onItemTapped(index),
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(horizontal: isCompact ? 0 : 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: isCompact ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                Icon(
                  isSelected ? activeIcon : icon,
                  color: isSelected || accent ? color : Colors.grey.shade500,
                  size: 24,
                ),
                if (!isCompact) ...[
                  const SizedBox(width: 16),
                  Text(
                    label,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                      color: isSelected || accent ? color : Colors.grey.shade600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, String? email) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Row(
        children: [
          // Back button if history exists
          if (_history.length > 1)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: IconButton.filledTonal(
                onPressed: _goBack,
                icon: const Icon(Icons.arrow_back_rounded),
                style: IconButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor.withOpacity(0.05),
                  foregroundColor: AppTheme.primaryColor,
                ),
              ),
            ),

          // Page title
          Text(
            _pageTitle(),
            style: GoogleFonts.plusJakartaSans(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppTheme.primaryColor,
            ),
          ),
          const Spacer(),

          // Search bar
          Container(
            width: 400,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: TextField(
              style: GoogleFonts.inter(fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Rechercher un produit, un stand...',
                hintStyle: GoogleFonts.inter(fontSize: 14, color: Colors.grey.shade400),
                prefixIcon: const Icon(Icons.search_rounded, size: 20, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(width: 24),

          // Notifications
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded, color: AppTheme.primaryColor, size: 26),
                onPressed: () {},
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppTheme.accentColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),

          // Avatar
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.primaryColor.withOpacity(0.2), width: 2),
            ),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: AppTheme.primaryColor,
              child: Text(
                email != null && email.isNotEmpty ? email[0].toUpperCase() : '?',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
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
      case 0: return const HomeClientView(key: ValueKey('boutique'));
      case 1: return const StandsDesktopPage(key: ValueKey('stands'));
      case 2: return ProfileDesktopPage(key: const ValueKey('profil'), onBack: _history.length > 1 ? _goBack : null);
      case 3: return const OrdersPage(key: ValueKey('commandes'));
      default:
        return Center(
          key: const ValueKey('default'),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.construction_rounded, size: 80, color: Colors.grey.shade200),
              ),
              const SizedBox(height: 24),
              Text(
                'Bientôt disponible',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 20,
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        );
    }
  }
}
