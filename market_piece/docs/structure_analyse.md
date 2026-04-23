# Analyse Structurelle - Market Piece

## 1. Architecture Logicielle
Le projet suit le pattern **MVVM (Model-View-ViewModel)** :
- **Models** : Objets de données simples avec sérialisation JSON (`lib/models`).
- **ViewModels** : Gestion de l'état avec `ChangeNotifier` et `Provider` (`lib/viewmodels`).
- **Services** : Communication API pure avec Dio (`lib/services`).
- **Views** : Séparation stricte entre Mobile (Smartphone) et Desktop (Admin/Seller).

## 2. Sécurité et Authentification
- **Mécanisme** : JWT (JSON Web Token) stocké dans `SharedPreferences`.
- **RBAC** : Rôles extraits du payload JWT (email, role, sub) pour piloter l'interface.
- **Intercepteurs** : Injection automatique du token dans les headers HTTP via Dio.
- **Points de vigilance** : 
    - Le décodage JWT est fait manuellement (base64Url). 
    - Manque une validation de l'expiration du token avant les appels API.

## 3. Analyse des Widgets
- **Layout** : Utilisation de `ResponsiveLayout` pour le switch Mobile/Desktop.
- **Thème** : Centralisation dans `AppTheme` pour une maintenance facilitée.
- **Performance** : Utilisation de `FutureBuilder` et `Consumer` pour minimiser les re-renders.
