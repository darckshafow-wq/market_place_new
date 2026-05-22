import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:market_piece_new/core/routing/app_router.dart';
import 'package:market_piece_new/core/theme/app_theme.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 900) {
            return _buildDesktopLayout(context);
          } else {
            return _buildMobileLayout(context);
          }
        },
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Row(
      children: [
        // Left Side: Content
        Expanded(
          flex: 1,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.08),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLogo(),
                const SizedBox(height: 60),
                _buildTitle(isDesktop: true),
                const SizedBox(height: 24),
                _buildSubtitle(isDesktop: true),
                const SizedBox(height: 48),
                _buildButtons(context, isDesktop: true),
                const SizedBox(height: 60),
                _buildFooter(),
              ],
            ),
          ),
        ),
        // Right Side: Hero Image
        Expanded(
          flex: 1,
          child: Container(
            margin: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              image: const DecorationImage(
                image: AssetImage('assets/images/welcome_hero.png'),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 40,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    Colors.black.withOpacity(0.3),
                    Colors.transparent,
                    AppTheme.primaryColor.withOpacity(0.2),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          // Hero Image with Gradient
          Stack(
            children: [
              Container(
                height: size.height * 0.45,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/welcome_hero.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                foregroundDecoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.white.withOpacity(0.8),
                      Colors.white,
                    ],
                    stops: const [0.6, 0.9, 1.0],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                _buildLogo(),
                const SizedBox(height: 40),
                _buildTitle(isDesktop: false),
                const SizedBox(height: 20),
                _buildSubtitle(isDesktop: false),
                const SizedBox(height: 40),
                _buildButtons(context, isDesktop: false),
                const SizedBox(height: 48),
                const Divider(height: 1),
                const SizedBox(height: 32),
                _buildFooter(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppTheme.primaryColor.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.shopping_bag_outlined, color: AppTheme.primaryColor, size: 28),
        ),
        const SizedBox(width: 14),
        Text(
          'Market Piece',
          style: GoogleFonts.plusJakartaSans(
            color: AppTheme.primaryColor,
            fontSize: 22,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildTitle({required bool isDesktop}) {
    return RichText(
      text: TextSpan(
        style: GoogleFonts.plusJakartaSans(
          color: const Color(0xFF0F172A),
          fontSize: isDesktop ? 64 : 42,
          fontWeight: FontWeight.w900,
          height: 1.05,
          letterSpacing: -1.5,
        ),
        children: [
          const TextSpan(text: "L'excellence\ndu shopping,\n"),
          TextSpan(
            text: 'redéfinie.',
            style: TextStyle(color: AppTheme.accentColor),
          ),
        ],
      ),
    );
  }

  Widget _buildSubtitle({required bool isDesktop}) {
    return Text(
      "Découvrez une marketplace d'exception, alliant qualité, confiance et modernité pour tous vos besoins quotidiens et vos envies les plus exclusives.",
      style: GoogleFonts.inter(
        color: const Color(0xFF64748B),
        fontSize: isDesktop ? 18 : 15,
        height: 1.6,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildButtons(BuildContext context, {required bool isDesktop}) {
    return Column(
      children: [
        InkWell(
          onTap: () => Navigator.pushNamed(context, AppRoutes.register),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: isDesktop ? 400 : double.infinity,
            height: 70,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.accentColor, AppTheme.accentColor.withOpacity(0.8)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.accentColor.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Commencer l'aventure",
                    style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 22),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: isDesktop ? 400 : double.infinity,
          height: 70,
          child: OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.login),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.grey.shade200, width: 2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              backgroundColor: Colors.white,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.login_rounded, size: 22, color: Color(0xFF1E293B)),
                const SizedBox(width: 12),
                Text(
                  "Se connecter",
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFF1E293B),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return const Wrap(
      spacing: 32,
      runSpacing: 16,
      children: [
        _FooterItem(icon: Icons.verified_user_rounded, label: "Sécurisé"),
        _FooterItem(icon: Icons.local_shipping_rounded, label: "Livraison Premium"),
        _FooterItem(icon: Icons.support_agent_rounded, label: "Support 24/7"),
      ],
    );
  }
}

class _FooterItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FooterItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: AppTheme.primaryColor.withOpacity(0.5)),
        const SizedBox(width: 10),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            color: const Color(0xFF64748B),
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
