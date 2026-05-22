import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0;
  bool _isRetracted = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1200;
    final isTablet = size.width > 800 && size.width <= 1200;
    final isMobile = size.width <= 800;

    return Scaffold(
      drawer: isMobile ? Drawer(child: _buildSidebar(isMobile: true)) : null,
      body: Row(
        children: [
          // Navigation Sidebar (Desktop & Tablet)
          if (!isMobile) 
            _buildSidebar(isCompact: isTablet || _isRetracted, isMobile: isMobile),
          
          // Main Content Area
          Expanded(
            child: Container(
              color: const Color(0xFFF1F5F9),
              child: Column(
                children: [
                  _buildHeader(isMobile),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: _buildContent(isDesktop, isTablet, isMobile),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar({bool isCompact = false, bool isMobile = false}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isCompact ? 80 : 280,
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(5, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 24),
          if (!isMobile)
            Align(
              alignment: isCompact ? Alignment.center : Alignment.centerRight,
              child: IconButton(
                icon: Icon(isCompact ? Icons.menu_open_rounded : Icons.menu_rounded, color: Colors.white54),
                onPressed: () => setState(() => _isRetracted = !_isRetracted),
              ),
            ),
          const SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(isCompact ? 8 : 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.precision_manufacturing_rounded, color: Colors.white, size: isCompact ? 24 : 40),
          ),
          if (!isCompact) ...[
            const SizedBox(height: 16),
            Text(
              'GESTOR STAND',
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ],
          const SizedBox(height: 48),
          _buildSidebarItem(0, Icons.dashboard_rounded, 'Vue d\'ensemble', isCompact),
          _buildSidebarItem(1, Icons.inventory_2_rounded, 'Gestion Produits', isCompact),
          _buildSidebarItem(2, Icons.shopping_cart_rounded, 'Commandes', isCompact),
          _buildSidebarItem(3, Icons.analytics_rounded, 'Analyses', isCompact),
          _buildSidebarItem(4, Icons.settings_rounded, 'Paramètres', isCompact),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: InkWell(
              onTap: () {
                if (isMobile) Navigator.pop(context);
                Navigator.pop(context);
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Row(
                  mainAxisAlignment: isCompact ? MainAxisAlignment.center : MainAxisAlignment.start,
                  children: [
                    const Icon(Icons.arrow_back_rounded, color: Colors.white70, size: 20),
                    if (!isCompact) ...[
                      const SizedBox(width: 12),
                      Text(
                        'Retour Client',
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.white70,
                          fontWeight: FontWeight.w700,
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
    );
  }

  Widget _buildSidebarItem(int index, IconData icon, String title, bool isCompact) {
    final isSelected = _selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Tooltip(
        message: isCompact ? title : '',
        child: InkWell(
          onTap: () => setState(() => _selectedIndex = index),
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(horizontal: isCompact ? 0 : 16, vertical: 14),
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: isCompact ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  color: isSelected ? AppTheme.primaryColor : Colors.white60,
                  size: 22,
                ),
                if (!isCompact) ...[
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.plusJakartaSans(
                        color: isSelected ? AppTheme.primaryColor : Colors.white60,
                        fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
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

  Widget _buildHeader(bool isMobile) {
    return Container(
      height: 90,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 40),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 1, offset: Offset(0, 1)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (isMobile)
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu_rounded, color: AppTheme.primaryColor),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getSectionTitle(),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: isMobile ? 20 : 26,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.primaryColor,
                  letterSpacing: -0.5,
                ),
              ),
              if (!isMobile)
                Text(
                  'Bienvenue dans votre espace de gestion',
                  style: GoogleFonts.inter(fontSize: 13, color: Colors.grey.shade500),
                ),
            ],
          ),
          const Spacer(),
          if (!isMobile) ...[
            _headerButton(Icons.search_rounded),
            const SizedBox(width: 12),
            _headerButton(Icons.notifications_none_rounded, hasBadge: true),
            const SizedBox(width: 24),
            const VerticalDivider(width: 1, thickness: 1, indent: 20, endIndent: 20),
            const SizedBox(width: 24),
          ],
          Row(
            children: [
              if (!isMobile)
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'John Vendeur',
                      style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800, fontSize: 14),
                    ),
                    Text(
                      'Propriétaire',
                      style: GoogleFonts.inter(fontSize: 12, color: AppTheme.accentColor, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.accentColor, width: 2),
                ),
                child: CircleAvatar(
                  radius: isMobile ? 18 : 22,
                  backgroundColor: AppTheme.primaryColor,
                  child: const Icon(Icons.person, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _headerButton(IconData icon, {bool hasBadge = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          IconButton(
            icon: Icon(icon, color: AppTheme.primaryColor, size: 22),
            onPressed: () {},
          ),
          if (hasBadge)
            Positioned(
              right: 10,
              top: 10,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppTheme.errorColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _getSectionTitle() {
    switch (_selectedIndex) {
      case 0: return 'Tableau de bord';
      case 1: return 'Inventaire';
      case 2: return 'Commandes';
      case 3: return 'Analyses';
      case 4: return 'Paramètres';
      default: return '';
    }
  }

  Widget _buildContent(bool isDesktop, bool isTablet, bool isMobile) {
    switch (_selectedIndex) {
      case 0: return _buildDashboardOverview(isDesktop, isTablet, isMobile);
      default: 
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_awesome_rounded, size: 64, color: Colors.grey.shade200),
              const SizedBox(height: 16),
              Text(
                'Section en développement',
                style: GoogleFonts.plusJakartaSans(color: Colors.grey.shade400, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        );
    }
  }

  Widget _buildDashboardOverview(bool isDesktop, bool isTablet, bool isMobile) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stat Cards with Wrap for responsiveness
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: [
              _buildStatCard('CA', '2.5M FCFA', Icons.payments_rounded, Colors.blue, '+12%', isMobile),
              _buildStatCard('Commandes', '42', Icons.shopping_bag_rounded, Colors.orange, '+5%', isMobile),
              _buildStatCard('Clients', '128', Icons.group_rounded, Colors.green, '+24%', isMobile),
              _buildStatCard('Avis', '4.8/5', Icons.star_rounded, Colors.purple, '+0.2', isMobile),
            ],
          ),
          const SizedBox(height: 40),
          // Two column layout or single column based on width
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: _buildRecentOrdersSection()),
                const SizedBox(width: 32),
                Expanded(child: _buildTopProductsSection()),
              ],
            )
          else ...[
            _buildRecentOrdersSection(),
            const SizedBox(height: 32),
            _buildTopProductsSection(),
          ],
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color, String trend, bool isMobile) {
    final width = isMobile ? (MediaQuery.of(context).size.width - 56) / 2 : 240.0;
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: color, size: 20),
              ),
              if (!isMobile)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                  child: Text(trend, style: const TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(title, style: GoogleFonts.inter(color: Colors.grey.shade500, fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(value, style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppTheme.primaryColor)),
        ],
      ),
    );
  }

  Widget _buildRecentOrdersSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Commandes Récentes', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800)),
              TextButton(onPressed: () {}, child: const Text('Voir tout')),
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4,
            separatorBuilder: (_, __) => const Divider(height: 24),
            itemBuilder: (context, index) {
              return Row(
                children: [
                  CircleAvatar(radius: 18, backgroundColor: Colors.grey.shade100, child: Text('${index + 1}', style: const TextStyle(fontSize: 12))),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ORD-0${842 + index}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                        Text('Alice Koffi', style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
                      ],
                    ),
                  ),
                  Text('15k', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, fontSize: 13)),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                    child: const Text('Payé', style: TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTopProductsSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Top Produits', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          _topProductItem('Attiéké Poisson', '450', '4.9'),
          _topProductItem('Alloco Grillé', '320', '4.7'),
          _topProductItem('Poulet Braisé', '210', '4.8'),
        ],
      ),
    );
  }

  Widget _topProductItem(String name, String sales, String rating) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.fastfood_rounded, size: 20, color: Colors.grey)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text('$sales ventes', style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
              ],
            ),
          ),
          Row(children: [const Icon(Icons.star_rounded, color: Colors.orange, size: 14), const SizedBox(width: 4), Text(rating, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12))]),
        ],
      ),
    );
  }
}
