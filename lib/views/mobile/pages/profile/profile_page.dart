import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/controllers/auth_controller.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';
import 'package:market_piece_new/core/routing/app_router.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final user = auth.currentUser;

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(user),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  _buildProfileStats(),
                  const SizedBox(height: 32),
                  _buildSection('COMPTE', [
                    _buildMenuTile(Icons.person_outline_rounded, 'Informations personnelles', 'Nom, email, téléphone'),
                    _buildMenuTile(Icons.security_rounded, 'Sécurité', 'Mot de passe et authentification'),
                  ]),
                  const SizedBox(height: 24),
                  _buildSection('ACTIVITÉ', [
                    _buildMenuTile(Icons.shopping_bag_outlined, 'Mes Commandes', 'Historique et suivi'),
                    _buildMenuTile(Icons.favorite_border_rounded, 'Mes Favoris', 'Vos articles enregistrés'),
                    _buildMenuTile(Icons.storefront_rounded, 'Suivi de Stands', 'Vos vendeurs préférés'),
                  ]),
                  const SizedBox(height: 24),
                  _buildSection('PARAMÈTRES', [
                    _buildMenuTile(Icons.notifications_none_rounded, 'Notifications', 'Gérer vos alertes'),
                    _buildMenuTile(Icons.language_rounded, 'Langue', 'Français (FR)'),
                    _buildMenuTile(Icons.help_outline_rounded, 'Aide & Support', 'Centre d\'assistance'),
                  ]),
                  const SizedBox(height: 40),
                  _buildLogoutButton(auth),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(user) {
    return SliverAppBar(
      expandedHeight: 220,
      backgroundColor: const Color(0xFF064E3B),
      elevation: 0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          alignment: Alignment.center,
          children: [
            // Decorative background patterns
            Positioned(
              right: -50,
              top: -50,
              child: CircleAvatar(
                radius: 100,
                backgroundColor: Colors.white.withOpacity(0.05),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                _buildAvatar(user),
                const SizedBox(height: 12),
                Text(
                  user?.email.split('@')[0].toUpperCase() ?? 'UTILISATEUR',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                _RoleBadge(role: user?.role ?? 'user'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(user) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: CircleAvatar(
        radius: 42,
        backgroundColor: const Color(0xFF10B981),
        child: Text(
          user != null ? user.email[0].toUpperCase() : '?',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileStats() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatItem('Commandes', '12'),
          _buildVerticalDivider(),
          _buildStatItem('Favoris', '45'),
          _buildVerticalDivider(),
          _buildStatItem('Points', '250'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20, 
            fontWeight: FontWeight.w800, 
            color: const Color(0xFF111827)
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.inter(color: const Color(0xFF6B7280), fontSize: 11, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(height: 30, width: 1, color: const Color(0xFFE5E7EB));
  }

  Widget _buildSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 12),
          child: Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF9CA3AF),
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFF3F4F6)),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildMenuTile(IconData icon, String title, String subtitle) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFF0FDF4),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: const Color(0xFF059669), size: 22),
      ),
      title: Text(
        title, 
        style: GoogleFonts.plusJakartaSans(
          color: const Color(0xFF111827), 
          fontWeight: FontWeight.w700, 
          fontSize: 15
        )
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.inter(color: const Color(0xFF6B7280), fontSize: 12),
      ),
      trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFFD1D5DB)),
      onTap: () {},
    );
  }

  Widget _buildLogoutButton(AuthController auth) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: TextButton(
        onPressed: () async {
          await auth.logout();
          if (mounted) {
            Navigator.pushNamedAndRemoveUntil(context, AppRoutes.welcome, (route) => false);
          }
        },
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFFEF4444),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFFFEE2E2)),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.logout_rounded, size: 20),
            const SizedBox(width: 10),
            Text(
              'Se déconnecter', 
              style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.bold, fontSize: 16)
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final String role;
  const _RoleBadge({required this.role});

  @override
  Widget build(BuildContext context) {
    String label = role == 'market' ? 'VENDEUR' : 'CLIENT';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
