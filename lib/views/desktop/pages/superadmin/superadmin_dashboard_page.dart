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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Navigation Sidebar
          _buildSidebar(),
          
          // Main Content Area
          Expanded(
            child: Container(
              color: Colors.grey.shade50,
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(
                    child: _buildContent(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 280,
      color: const Color(0xFF020617), // Very dark
      child: Column(
        children: [
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.admin_panel_settings_rounded, color: AppTheme.accentColor, size: 30),
              const SizedBox(width: 12),
              Text(
                'SUPERADMIN',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          _buildSidebarItem(0, Icons.speed_rounded, 'Vue Global'),
          _buildSidebarItem(1, Icons.people_alt_rounded, 'Utilisateurs'),
          _buildSidebarItem(2, Icons.storefront_rounded, 'Stands / Boutiques'),
          _buildSidebarItem(3, Icons.category_rounded, 'Catégories'),
          _buildSidebarItem(4, Icons.shield_rounded, 'Modération'),
          _buildSidebarItem(5, Icons.settings_applications_rounded, 'Paramètres Système'),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
            title: const Text('Quitter', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            onTap: () => Navigator.pop(context),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(int index, IconData icon, String title) {
    final isSelected = _selectedIndex == index;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.accentColor.withOpacity(0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isSelected ? Border.all(color: AppTheme.accentColor.withOpacity(0.3)) : null,
      ),
      child: ListTile(
        onTap: () => setState(() => _selectedIndex = index),
        leading: Icon(icon, color: isSelected ? AppTheme.accentColor : Colors.white54),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white54,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            _getSectionTitle(),
            style: GoogleFonts.plusJakartaSans(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                child: const Text('MODE MAINTENANCE', style: TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 24),
              const CircleAvatar(backgroundColor: Colors.purple, child: Icon(Icons.admin_panel_settings, color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }

  String _getSectionTitle() {
    switch (_selectedIndex) {
      case 0: return 'Statistiques Globales';
      case 1: return 'Gestion des Utilisateurs';
      case 2: return 'Audit des Stands';
      case 3: return 'Configuration Catalogue';
      case 4: return 'File de Modération';
      case 5: return 'Paramètres du Système';
      default: return '';
    }
  }

  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0: return _buildGlobalStats();
      case 1: return _buildUserManagement();
      default: return Center(child: Text('Module ${_getSectionTitle()} en maintenance...'));
    }
  }

  Widget _buildUserManagement() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Liste des Utilisateurs', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.person_add_rounded),
                label: const Text('Ajouter un utilisateur'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentColor,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          _buildUserFilterBar(),
          const SizedBox(height: 24),
          _buildUserTable(),
        ],
      ),
    );
  }

  Widget _buildUserFilterBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher par nom ou email...',
                prefixIcon: const Icon(Icons.search_rounded),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
          ),
          const SizedBox(width: 16),
          _buildFilterChip('Tous'),
          const SizedBox(width: 8),
          _buildFilterChip('Clients'),
          const SizedBox(width: 8),
          _buildFilterChip('Vendeurs'),
          const SizedBox(width: 8),
          _buildFilterChip('Admin'),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    return FilterChip(
      label: Text(label),
      onSelected: (_) {},
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade200)),
    );
  }

  Widget _buildUserTable() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: DataTable(
        headingRowColor: MaterialStateProperty.all(Colors.grey.shade50),
        columns: const [
          DataColumn(label: Text('Utilisateur')),
          DataColumn(label: Text('Rôle')),
          DataColumn(label: Text('Statut')),
          DataColumn(label: Text('Date d\'inscription')),
          DataColumn(label: Text('Actions')),
        ],
        rows: [
          _buildUserRow('Jean Dupont', 'jean@example.com', 'Client', 'Actif', '12/03/2024'),
          _buildUserRow('Marie Koné', 'marie@shop.ci', 'Vendeur', 'Actif', '05/02/2024'),
          _buildUserRow('Admin Principal', 'admin@market.com', 'Super Admin', 'Actif', '01/01/2024'),
          _buildUserRow('Boutique Test', 'test@store.com', 'Vendeur', 'Suspendu', '20/04/2024'),
        ],
      ),
    );
  }

  DataRow _buildUserRow(String name, String email, String role, String status, String date) {
    return DataRow(cells: [
      DataCell(
        Row(
          children: [
            CircleAvatar(radius: 16, backgroundColor: AppTheme.accentColor.withOpacity(0.1), child: Text(name[0], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
            const SizedBox(width: 12),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(email, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
      DataCell(Text(role)),
      DataCell(
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: status == 'Actif' ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(status, style: TextStyle(color: status == 'Actif' ? Colors.green : Colors.red, fontWeight: FontWeight.bold, fontSize: 11)),
        ),
      ),
      DataCell(Text(date)),
      DataCell(
        Row(
          children: [
            IconButton(icon: const Icon(Icons.edit_outlined, size: 20), onPressed: () {}),
            IconButton(icon: const Icon(Icons.delete_outline_rounded, size: 20, color: Colors.redAccent), onPressed: () {}),
          ],
        ),
      ),
    ]);
  }

  Widget _buildGlobalStats() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildLargeStatCard('Volume d\'affaires', '152.000.000 FCFA', '+12% ce mois', Icons.trending_up_rounded, Colors.green),
              _buildLargeStatCard('Utilisateurs Actifs', '12.450', '+340 aujourd\'hui', Icons.person_add_rounded, Colors.blue),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildLargeStatCard('Stands Ouverts', '423', '15 en attente', Icons.store_mall_directory_rounded, Colors.purple),
              _buildLargeStatCard('Transactions', '8.210', '98.5% de succès', Icons.receipt_long_rounded, Colors.orange),
            ],
          ),
          const SizedBox(height: 40),
          const Text('Stands en attente d\'approbation', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildApprovalList(),
        ],
      ),
    );
  }

  Widget _buildLargeStatCard(String title, String value, String trend, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 20),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(width: 24),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.grey, fontSize: 16)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(trend, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApprovalList() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 3,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final titles = ['Boutique de Mode Abidjan', 'Tech Store CI', 'Épices du Marché'];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            leading: CircleAvatar(backgroundColor: Colors.grey.shade200, child: const Icon(Icons.store)),
            title: Text(titles[index], style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Demande soumise il y a 2 jours'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(onPressed: () {}, child: const Text('Détails')),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text('Approuver'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
