import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';

class SuperAdminDashboardPage extends StatefulWidget {
  const SuperAdminDashboardPage({super.key});

  @override
  State<SuperAdminDashboardPage> createState() => _SuperAdminDashboardPageState();
}

class _SuperAdminDashboardPageState extends State<SuperAdminDashboardPage> {
  int _selectedIndex = 0;
  bool _isRetracted = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 1200;
    final isTablet = size.width > 850 && size.width <= 1200;
    final isMobile = size.width <= 850;

    return Scaffold(
      drawer: isMobile ? Drawer(child: _buildSidebar(isMobile: true)) : null,
      body: Row(
        children: [
          // Navigation Sidebar
          if (!isMobile) 
            _buildSidebar(isCompact: isTablet || _isRetracted, isMobile: isMobile),
          
          // Main Content Area
          Expanded(
            child: Container(
              color: const Color(0xFFF8FAFC),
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
      decoration: const BoxDecoration(
        color: Color(0xFF0F172A), // Tech Slate Base
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 15,
            offset: Offset(5, 0),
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
              color: AppTheme.accentColor.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.accentColor.withOpacity(0.3), width: 2),
            ),
            child: Icon(Icons.memory_rounded, color: AppTheme.accentColor, size: isCompact ? 24 : 40), // Changed icon to a tech/chip icon
          ),
          if (!isCompact) ...[
            const SizedBox(height: 16),
            Text(
              'SYSTEM CONTROL',
              style: GoogleFonts.plusJakartaSans(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
          ],
          const SizedBox(height: 48),
          _buildSidebarItem(0, Icons.speed_rounded, 'Vue Global', isCompact),
          _buildSidebarItem(1, Icons.people_alt_rounded, 'Utilisateurs', isCompact),
          _buildSidebarItem(2, Icons.storefront_rounded, 'Boutiques', isCompact),
          _buildSidebarItem(3, Icons.category_rounded, 'Catalogue', isCompact),
          _buildSidebarItem(4, Icons.shield_rounded, 'Modération', isCompact),
          _buildSidebarItem(5, Icons.settings_applications_rounded, 'Configuration', isCompact),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: InkWell(
              onTap: () {
                if (isMobile) Navigator.pop(context);
                Navigator.pop(context);
              },
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.red.withOpacity(0.2)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.power_settings_new_rounded, color: Colors.redAccent, size: 20),
                    if (!isCompact) ...[
                      const SizedBox(width: 12),
                      Text(
                        'Quitter',
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.w800,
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
    );
  }

  Widget _buildSidebarItem(int index, IconData icon, String title, bool isCompact) {
    final isSelected = _selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Tooltip(
        message: isCompact ? title : '',
        child: InkWell(
          onTap: () => setState(() => _selectedIndex = index),
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(horizontal: isCompact ? 0 : 16, vertical: 14),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.accentColor : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: isCompact ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  color: isSelected ? Colors.white : Colors.white54,
                  size: 22,
                ),
                if (!isCompact) ...[
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.plusJakartaSans(
                        color: isSelected ? Colors.white : Colors.white54,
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
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (isMobile)
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu_rounded, color: Color(0xFF0F172A)),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
          Row(
            children: [
              if (!isMobile) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.red.withOpacity(0.2)),
                  ),
                  child: Text(
                    'ROOT',
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.red,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
              ],
              Text(
                _getSectionTitle(),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: isMobile ? 20 : 26,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const Spacer(),
          if (!isMobile) ...[
            _headerIcon(Icons.search_rounded),
            _headerIcon(Icons.notifications_active_outlined, badge: true),
            const SizedBox(width: 24),
            const VerticalDivider(width: 1, thickness: 1),
            const SizedBox(width: 24),
          ],
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFF0F172A),
                child: Icon(Icons.security_rounded, color: AppTheme.accentColor, size: 20),
              ),
              if (!isMobile) ...[
                const SizedBox(width: 12),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Root Admin', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w900, fontSize: 14)),
                    Text('Accès Total', style: GoogleFonts.inter(fontSize: 11, color: Colors.grey.shade500)),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _headerIcon(IconData icon, {bool badge = false}) {
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
            child: Icon(icon, color: const Color(0xFF0F172A), size: 20),
          ),
          if (badge)
            Positioned(
              right: 2,
              top: 2,
              child: Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2))),
            ),
        ],
      ),
    );
  }

  String _getSectionTitle() {
    switch (_selectedIndex) {
      case 0: return 'Stats';
      case 1: return 'Users';
      case 2: return 'Stores';
      case 3: return 'Catalog';
      case 4: return 'Mod';
      case 5: return 'Config';
      default: return '';
    }
  }

  Widget _buildContent(bool isDesktop, bool isTablet, bool isMobile) {
    switch (_selectedIndex) {
      case 0: return _buildGlobalStats(isDesktop, isTablet, isMobile);
      case 1: return _buildUsersModule();
      case 2: return _buildStoresModule();
      case 3: return _buildCatalogModule();
      case 4: return _buildModerationModule();
      case 5: return _buildConfigModule();
      default: 
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.terminal_rounded, size: 64, color: Colors.grey.shade200),
              const SizedBox(height: 16),
              Text('Module Offline', style: GoogleFonts.plusJakartaSans(color: Colors.grey.shade400, fontWeight: FontWeight.w700)),
            ],
          ),
        );
    }
  }

  Widget _buildGlobalStats(bool isDesktop, bool isTablet, bool isMobile) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 20 : 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 24,
            runSpacing: 24,
            children: [
              _buildLargeStatCard('Volume', '152M', '+12%', Icons.payments_rounded, Colors.green, isMobile),
              _buildLargeStatCard('Users', '12.4K', '+340', Icons.people_rounded, Colors.blueAccent, isMobile),
              _buildLargeStatCard('Stands', '423', '+15', Icons.storefront_rounded, Colors.indigo, isMobile),
            ],
          ),
          const SizedBox(height: 40),
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: _buildSystemAlerts()),
                const SizedBox(width: 32),
                Expanded(child: _buildModerationSection()),
              ],
            )
          else ...[
            _buildSystemAlerts(),
            const SizedBox(height: 32),
            _buildModerationSection(),
          ],
        ],
      ),
    );
  }

  Widget _buildLargeStatCard(String title, String value, String growth, IconData icon, Color color, bool isMobile) {
    final width = isMobile ? (MediaQuery.of(context).size.width - 64) : 300.0;
    return Container(
      width: width,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 30, offset: const Offset(0, 15))],
      ),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(16)), child: Icon(icon, color: color, size: 24)),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(color: Colors.grey.shade500, fontSize: 13, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(value, style: GoogleFonts.plusJakartaSans(fontSize: 22, fontWeight: FontWeight.w900, color: const Color(0xFF0F172A))),
            ],
          ),
          const Spacer(),
          Text(growth, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSystemAlerts() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 30, offset: const Offset(0, 15))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Alertes Système', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 24),
          _alertItem('Surcharge Serveur Detectée', 'Il y a 5 min', Colors.red),
          _alertItem('Nouveau Partenaire Inscrit', 'Il y a 15 min', Colors.blue),
          _alertItem('Échec de transaction groupée', 'Il y a 1h', Colors.orange),
        ],
      ),
    );
  }

  Widget _alertItem(String title, String time, Color color) {
    return Padding(padding: const EdgeInsets.only(bottom: 16), child: Row(children: [Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)), const SizedBox(width: 12), Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13))), Text(time, style: TextStyle(color: Colors.grey.shade400, fontSize: 11))]));
  }

  Widget _buildModerationSection() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 30, offset: const Offset(0, 15))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Audit & Modération', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.orange.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Text('Prévention', style: TextStyle(color: Colors.orange.shade800, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text('Inspection des stands et détection de produits illicites.', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade500)),
          const SizedBox(height: 24),
          _moderationItem('Shop Elegance', '24 Produits'),
          _moderationItem('Fast Food 225', '12 Produits'),
          _moderationItem('Tech Center', '85 Produits'),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {}, 
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text('Recherche avancée'),
                SizedBox(width: 4),
                Icon(Icons.search_rounded, size: 16),
              ],
            )
          ),
        ],
      ),
    );
  }

  Widget _moderationItem(String name, String productCount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12), 
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, 
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Text(productCount, style: TextStyle(color: Colors.grey.shade500, fontSize: 11)),
            ],
          ),
          Row(
            children: [
              Tooltip(
                message: 'Voir le détail (Audit)',
                child: IconButton(onPressed: () {}, icon: const Icon(Icons.visibility_rounded, color: Colors.blueAccent, size: 20)),
              ),
              Tooltip(
                message: 'Bloquer / Suspendre',
                child: IconButton(onPressed: () {}, icon: const Icon(Icons.gavel_rounded, color: Colors.red, size: 20)),
              ),
            ]
          )
        ]
      )
    );
  }
  
  // ==========================================
  // MODULE: UTILISATEURS
  // ==========================================
  Widget _buildUsersModule() {
    return _buildGenericModuleCard(
      title: 'Gestion des Utilisateurs',
      subtitle: 'Contrôlez les accès et les rôles de tous les comptes de la plateforme.',
      icon: Icons.people_alt_rounded,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 5,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final isMarket = index % 2 == 0;
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            leading: CircleAvatar(
              backgroundColor: isMarket ? Colors.indigo.withOpacity(0.1) : Colors.green.withOpacity(0.1),
              child: Icon(isMarket ? Icons.storefront : Icons.person, color: isMarket ? Colors.indigo : Colors.green),
            ),
            title: Text('Utilisateur ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(isMarket ? 'Vendeur (Abonnement Actif)' : 'Client Standard'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.edit, color: Colors.blue, size: 20), onPressed: () {}),
                IconButton(icon: const Icon(Icons.block, color: Colors.red, size: 20), onPressed: () {}),
              ],
            ),
          );
        },
      ),
    );
  }

  // ==========================================
  // MODULE: BOUTIQUES (ABONNEMENTS)
  // ==========================================
  Widget _buildStoresModule() {
    return _buildGenericModuleCard(
      title: 'Suivi des Boutiques & Abonnements',
      subtitle: 'Gérez l\'état des stands et surveillez les dates de renouvellement.',
      icon: Icons.storefront_rounded,
      child: DataTable(
        headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        columns: const [
          DataColumn(label: Text('Nom du Stand')),
          DataColumn(label: Text('Statut Abonnement')),
          DataColumn(label: Text('Expiration')),
          DataColumn(label: Text('Actions')),
        ],
        rows: List.generate(4, (index) {
          return DataRow(cells: [
            DataCell(Text('Stand Premium $index', style: const TextStyle(fontWeight: FontWeight.bold))),
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                child: const Text('Actif (1 An)', style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
              )
            ),
            DataCell(Text('12/10/2027', style: TextStyle(color: Colors.grey.shade600))),
            DataCell(IconButton(icon: const Icon(Icons.visibility, color: Colors.blue), onPressed: () {})),
          ]);
        }),
      ),
    );
  }

  // ==========================================
  // MODULE: CATALOGUE
  // ==========================================
  Widget _buildCatalogModule() {
    return _buildGenericModuleCard(
      title: 'Catégories Mères',
      subtitle: 'Structurez l\'arbre des catégories disponible pour les vendeurs.',
      icon: Icons.category_rounded,
      action: ElevatedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('Nouvelle Catégorie'),
        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F172A), foregroundColor: Colors.white),
      ),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [
          _categoryChip('Électronique', Icons.computer),
          _categoryChip('Mode & Vêtements', Icons.checkroom),
          _categoryChip('Alimentation', Icons.fastfood),
          _categoryChip('Maison', Icons.chair),
        ],
      ),
    );
  }

  Widget _categoryChip(String label, IconData icon) {
    return Chip(
      avatar: Icon(icon, size: 16, color: Colors.white),
      label: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      backgroundColor: Colors.indigo,
      deleteIcon: const Icon(Icons.close, color: Colors.white, size: 16),
      onDeleted: () {},
    );
  }

  // ==========================================
  // MODULE: MODERATION
  // ==========================================
  Widget _buildModerationModule() {
    return _buildGenericModuleCard(
      title: 'Centre de Modération',
      subtitle: 'Recherchez et supprimez les produits illicites ou contrefaits.',
      icon: Icons.shield_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Rechercher un mot clé suspect...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              filled: true,
              fillColor: Colors.grey.shade50,
            ),
          ),
          const SizedBox(height: 24),
          const Text('Derniers signalements', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ListTile(
            tileColor: Colors.red.withOpacity(0.05),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            leading: const Icon(Icons.warning_rounded, color: Colors.red),
            title: const Text('Produit Suspect #8493'),
            subtitle: const Text('Signalé par 3 utilisateurs. Stand: Fast Food 225'),
            trailing: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
              onPressed: () {},
              child: const Text('Bannir le produit'),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // MODULE: CONFIGURATION
  // ==========================================
  Widget _buildConfigModule() {
    return _buildGenericModuleCard(
      title: 'Paramètres du Système',
      subtitle: 'Configurez les variables globales de la plateforme.',
      icon: Icons.settings_applications_rounded,
      child: Column(
        children: [
          _configRow('Frais de plateforme (%)', '15.0'),
          _configRow('Prix Abonnement (3 Mois)', '15,000 FCFA'),
          _configRow('Prix Abonnement (1 An)', '50,000 FCFA'),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.all(16)),
              child: const Text('Sauvegarder les modifications', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  Widget _configRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(
            width: 150,
            child: TextField(
              decoration: InputDecoration(
                hintText: value,
                isDense: true,
                border: const OutlineInputBorder(),
              ),
            ),
          )
        ],
      ),
    );
  }

  // ==========================================
  // HELPER COMPONENT
  // ==========================================
  Widget _buildGenericModuleCard({required String title, required String subtitle, required IconData icon, required Widget child, Widget? action}) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(40),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 30, offset: const Offset(0, 15))]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFF0F172A).withOpacity(0.05), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: const Color(0xFF0F172A), size: 28)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: GoogleFonts.plusJakartaSans(fontSize: 22, fontWeight: FontWeight.w900)),
                      Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
                    ],
                  ),
                ),
                if (action != null) action,
              ],
            ),
            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 32),
            child,
          ],
        ),
      ),
    );
  }
}
