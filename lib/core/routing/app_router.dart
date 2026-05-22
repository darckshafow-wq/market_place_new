import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:market_piece_new/controllers/auth_controller.dart';
import 'package:market_piece_new/core/utils/responsive_layout.dart';

// ── Mobile Pages ──
import 'package:market_piece_new/views/mobile/pages/welcome/welcome_page.dart';
import 'package:market_piece_new/views/mobile/pages/auth/login_page.dart';
import 'package:market_piece_new/views/mobile/pages/auth/register_page.dart';
import 'package:market_piece_new/views/mobile/pages/home/home_page.dart';
import 'package:market_piece_new/views/mobile/pages/product/catalog_mobile_page.dart';
import 'package:market_piece_new/views/mobile/pages/order/orders_page.dart';
import 'package:market_piece_new/views/mobile/pages/auth/forgot_password_page.dart';
import 'package:market_piece_new/views/mobile/pages/stand/stands_mobile_page.dart';
import 'package:market_piece_new/views/mobile/pages/stand/stand_detail_page.dart';
import 'package:market_piece_new/views/mobile/pages/product/product_detail_page.dart';
import 'package:market_piece_new/views/mobile/pages/profile/profile_page.dart';
import 'package:market_piece_new/views/mobile/pages/stand/stand_setup_page.dart';
import 'package:market_piece_new/views/mobile/pages/notification/notifications_page.dart';
import 'package:market_piece_new/views/mobile/pages/payment/payment_page.dart';
import 'package:market_piece_new/views/mobile/pages/cart/cart_page.dart';

// ── Desktop Pages ──
import 'package:market_piece_new/views/desktop/pages/public/login_desktop_page.dart';
import 'package:market_piece_new/views/desktop/pages/public/home_desktop_page.dart';
import 'package:market_piece_new/views/desktop/pages/public/catalog_desktop_page.dart';
import 'package:market_piece_new/views/desktop/pages/public/product_detail_desktop_page.dart';
import 'package:market_piece_new/views/desktop/pages/public/profile_desktop_page.dart';
import 'package:market_piece_new/views/desktop/pages/public/stands_desktop_page.dart';
import 'package:market_piece_new/views/desktop/pages/gestion/marker/admin_dashboard_page.dart';
import 'package:market_piece_new/views/desktop/pages/gestion/super_admin/superadmin_dashboard_page.dart';

class AppRoutes {
  AppRoutes._();

  static const String welcome        = '/';
  static const String login          = '/login';
  static const String register       = '/register';
  static const String home           = '/home';
  static const String catalog        = '/catalog';
  static const String productDetail   = '/product-detail';
  static const String stands         = '/stands';
  static const String standDetail    = '/stand-detail';
  static const String standSetup     = '/stand-setup';
  static const String profile        = '/profile';
  static const String orders         = '/orders';
  static const String notifications   = '/notifications';
  static const String payment        = '/payment';
  static const String cart           = '/cart';
  static const String settings       = '/settings';
  static const String admin          = '/admin';
  static const String superAdmin     = '/super-admin';
  static const String forgotPassword = '/forgot-password';
}

// ── Garde d'authentification ──
class AuthGuard extends StatelessWidget {
  final Widget child;
  const AuthGuard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final authController = context.watch<AuthController>();
    
    if (!authController.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    
    return child;
  }
}

// ── Gestionnaire de routes ──
class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      
      // ── Publiques ──
      
      case AppRoutes.welcome:
        return _fade(const WelcomePage(), settings);

      case AppRoutes.login:
        return _fade(
          const ResponsiveLayout(
            mobile: LoginPage(),
            desktop: LoginDesktopPage(),
          ),
          settings,
        );

      case AppRoutes.register:
        return _fade(const RegisterPage(), settings);

      case AppRoutes.forgotPassword:
        return _fade(const ForgotPasswordPage(), settings);

      // ── Protégées ──

      case AppRoutes.home:
        return _fade(
          const AuthGuard(
            child: ResponsiveLayout(
              mobile: HomePage(),
              desktop: HomeDesktopPage(),
            ),
          ),
          settings,
        );

      case AppRoutes.catalog:
        return _fade(
          const AuthGuard(
            child: ResponsiveLayout(
              mobile: CatalogMobilePage(),
              desktop: CatalogDesktopPage(),
            ),
          ),
          settings,
        );

      case AppRoutes.productDetail:
        final productId = settings.arguments as String?;
        return _fade(
          AuthGuard(
            child: ResponsiveLayout(
              mobile: ProductDetailPage(productId: productId ?? ''),
              desktop: ProductDetailDesktopPage(productId: productId ?? ''),
            ),
          ),
          settings,
        );

      case AppRoutes.stands:
        return _fade(
          const AuthGuard(
            child: ResponsiveLayout(
              mobile: StandsMobilePage(),
              desktop: StandsDesktopPage(),
            ),
          ),
          settings,
        );

      case AppRoutes.standDetail:
        final standId = settings.arguments as String?;
        return _fade(
          AuthGuard(
            child: StandDetailPage(standId: standId ?? ''),
          ),
          settings,
        );

      case AppRoutes.standSetup:
        return _fade(const AuthGuard(child: StandSetupPage()), settings);

      case AppRoutes.profile:
        return _fade(
          const AuthGuard(
            child: ResponsiveLayout(
              mobile: ProfilePage(),
              desktop: ProfileDesktopPage(),
            ),
          ),
          settings,
        );

      case AppRoutes.orders:
        return _slide(
          const AuthGuard(
            child: ResponsiveLayout(
              mobile: OrdersPage(),
              desktop: OrdersPage(),
            ),
          ),
          settings,
        );

      case AppRoutes.notifications:
        return _slide(
          const AuthGuard(
            child: ResponsiveLayout(
              mobile: NotificationsPage(),
              desktop: NotificationsPage(),
            ),
          ),
          settings,
        );

      case AppRoutes.payment:
        return _slide(
          const AuthGuard(
            child: ResponsiveLayout(
              mobile: PaymentPage(),
              desktop: PaymentPage(),
            ),
          ),
          settings,
        );

      case AppRoutes.cart:
        return _slide(
          const AuthGuard(
            child: ResponsiveLayout(
              mobile: CartPage(),
              desktop: CartPage(),
            ),
          ),
          settings,
        );

      case AppRoutes.admin:
        return _fade(const AuthGuard(child: AdminDashboardPage()), settings);

      case AppRoutes.superAdmin:
        return _fade(const AuthGuard(child: SuperAdminDashboardPage()), settings);

      // ── 404 ──
      default:
        return _fade(
          Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.sentiment_dissatisfied_outlined,
                      size: 80, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  Text(
                    'Page introuvable',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 8),
                  Text('Route: ${settings.name}',
                      style: TextStyle(color: Colors.grey.shade400)),
                ],
              ),
            ),
          ),
          settings,
        );
    }
  }

  // Animations de transition
  static PageRouteBuilder _fade(Widget child, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  static PageRouteBuilder _slide(Widget child, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutQuart;
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
