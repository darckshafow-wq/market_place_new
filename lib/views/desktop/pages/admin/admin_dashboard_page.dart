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
      color: AppTheme.primaryColor,
      child: Column(
        children: [
          const SizedBox(height: 40),
          Text(
            'ADMIN PANEL',
            style: GoogleFonts.plusJakartaSans(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 40),
          _buildSidebarItem(0, Icons.dashboard_rounded, 'Tableau de bord'),
          _buildSidebarItem(1, Icons.inventory_2_rounded, 'Mes Produits'),
          _buildSidebarItem(2, Icons.shopping_cart_rounded, 'Commandes Recues'),
          _buildSidebarItem(3, Icons.analytics_rounded, 'Statistiques'),
          _buildSidebarItem(4, Icons.settings_rounded, 'Configuration Stand'),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout_rounded, color: Colors.white70),
            title: const Text('Retour Client', style: TextStyle(color: Colors.white70)),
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
        color: isSelected ? Colors.white.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: () => setState(() => _selectedIndex = index),
        leading: Icon(icon, color: isSelected ? Colors.white : Colors.white60),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white60,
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
              IconButton(icon: const Icon(Icons.notifications_none_rounded), onPressed: () {}),
              const SizedBox(width: 16),
              const CircleAvatar(backgroundColor: AppTheme.accentColor, child: Icon(Icons.person, color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }

  String _getSectionTitle() {
    switch (_selectedIndex) {
      case 0: return 'Vue d\'ensemble';
      case 1: return 'Gestion des Produits';
      case 2: return 'Commandes Clients';
      case 3: return 'Analyses de ventes';
      case 4: return 'Paramètres du Stand';
      default: return '';
    }
  }

  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0: return _buildDashboardOverview();
      default: return Center(child: Text('Contenu pour ${_getSectionTitle()} en cours de développement...'));
    }
  }

  Widget _buildDashboardOverview() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildStatCard('Ventes Totales', '2.540.000 FCFA', Icons.payments_rounded, Colors.blue),
              _buildStatCard('Commandes', '42', Icons.shopping_bag_rounded, Colors.orange),
              _buildStatCard('Nouveaux Clients', '12', Icons.group_rounded, Colors.green),
              _buildStatCard('Stock Faible', '5 articles', Icons.warning_rounded, Colors.red),
            ],
          ),
          const SizedBox(height: 40),
          const Text('Ventes Récentes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          _buildRecentOrdersTable(),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 20),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentOrdersTable() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black12),
      ),
      child: DataTable(
        columns: const [
          DataColumn(label: Text('ID Commande')),
          DataColumn(label: Text('Client')),
          DataColumn(label: Text('Montant')),
          DataColumn(label: Text('Statut')),
          DataColumn(label: Text('Date')),
        ],
        rows: [
          _buildOrderRow('ORD-123', 'Alice Koffi', '15.000 FCFA', 'Livré', 'Il y a 2h'),
          _buildOrderRow('ORD-124', 'Bob Diallo', '22.500 FCFA', 'En cours', 'Il y a 5h'),
          _buildOrderRow('ORD-125', 'Charlie Traoré', '8.000 FCFA', 'Annulé', 'Hier'),
        ],
      ),
    );
  }

  DataRow _buildOrderRow(String id, String client, String amount, String status, String date) {
    return DataRow(cells: [
      DataCell(Text(id, style: const TextStyle(fontWeight: FontWeight.bold))),
      DataCell(Text(client)),
      DataCell(Text(amount)),
      DataCell(Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: status == 'Livré' ? Colors.green.withOpacity(0.1) : (status == 'Annulé' ? Colors.red.withOpacity(0.1) : Colors.orange.withOpacity(0.1)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(status, style: TextStyle(color: status == 'Livré' ? Colors.green : (status == 'Annulé' ? Colors.red : Colors.orange), fontWeight: FontWeight.bold, fontSize: 12)),
      )),
      DataCell(Text(date)),
    ]);
  }
}
