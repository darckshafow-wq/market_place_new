# Imperfections et Solutions - Market Piece

## 1. Problèmes de Rendu (UI)
- **Imperfection** : Erreurs de `RenderFlex overflow` sur les écrans étroits (ex: TECNO CLA5).
- **Solution Appliquée** : Remplacement des `Row` statiques par des combinaisons `Expanded`/`Flexible`. Utilisation de `TextOverflow.ellipsis` pour les textes longs.
- **Action Future** : Implémenter des tests de widgets avec différentes tailles d'écran (Goldens).

## 2. Instabilité API
- **Imperfection** : Redirections HTTP causées par l'absence de slashes finaux (`/`) sur certaines routes.
- **Solution Appliquée** : Standardisation de toutes les routes dans `ApiService` et `UserService` avec un slash final.
- **Action Future** : Centraliser les endpoints dans une classe `ApiEndpoints` pour éviter les erreurs manuelles.

## 3. Gestion d'État (Performance)
- **Imperfection** : Plusieurs re-renders inutiles lors de la mise à jour des favoris ou du panier.
- **Solution** : Utiliser `Selector` (de Provider) au lieu de `Consumer` pour ne reconstruire que les parties spécifiques de l'UI.
