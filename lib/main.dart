import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ── Controllers ──
import 'package:market_piece_new/controllers/auth_controller.dart';
import 'package:market_piece_new/controllers/catalog_controller.dart';
import 'package:market_piece_new/controllers/stand_controller.dart';
import 'package:market_piece_new/controllers/cart_controller.dart';

// ── Providers ──
import 'package:market_piece_new/providers/theme_provider.dart';

// ── Core ──
import 'package:market_piece_new/core/theme/app_theme.dart';
import 'package:market_piece_new/core/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialiser le thème (lecture des préférences)
  final themeProvider = ThemeProvider();
  await themeProvider.init();

  // Restaurer la session JWT si l'utilisateur était connecté
  final authController = AuthController();
  await authController.restoreSession();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider.value(value: authController),
        ChangeNotifierProvider(create: (_) => CatalogController()),
        ChangeNotifierProvider(create: (_) => StandController()),
        ChangeNotifierProvider(create: (_) => CartController()),
      ],
      child: const MarketPieceApp(),
    ),
  );
}

class MarketPieceApp extends StatelessWidget {
  const MarketPieceApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final auth = context.watch<AuthController>();

    return MaterialApp(
      title: 'MarketPiece',
      debugShowCheckedModeBanner: false,

      // Thème
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,

      // Routing : si connecté → home, sinon → welcome
      initialRoute: auth.isAuthenticated ? AppRoutes.home : AppRoutes.welcome,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
