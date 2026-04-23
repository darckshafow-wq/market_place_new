# Roadmap des Innovations - Market Piece

## 1. Innovations Front-End (Mobile & Web)
### Recherche Visuelle et IA
- **Concept** : Permettre aux utilisateurs de prendre une photo d'un objet pour trouver des produits similaires sur la marketplace.
- **Conception** : Intégration d'un plugin `camera` et envoi de l'image à un service de Computer Vision (Google Vision API ou modèle TensorFlow Lite embarqué).

### Mode Hors-Ligne (Offline-First)
- **Concept** : Permettre la consultation des produits et du panier sans connexion internet.
- **Conception** : Utilisation de `Hive` ou `ObjectBox` pour le cache local. Synchronisation automatique des commandes dès le retour du réseau avec `WorkManager`.

### Réalité Augmentée (AR)
- **Concept** : Visualiser un produit (vêtement ou objet) dans son environnement ou sur soi.
- **Conception** : Intégration de `arcore_flutter_plugin` (Android) et `arkit_flutter_plugin` (iOS).

## 2. Innovations Back-End
### Architecture Microservices
- **Concept** : Séparer le service d'authentification, le catalogue et la gestion des paiements.
- **Conception** : Utilisation de Docker et Kubernetes. Communication via gRPC pour la performance ou RabbitMQ pour l'asynchronisme.

### Notifications Push Intelligentes
- **Concept** : Envoyer des alertes basées sur les préférences de l'utilisateur et sa géolocalisation.
- **Conception** : Intégration de Firebase Cloud Messaging (FCM) avec segmentation d'audience.

### Analyse Prédictive (Big Data)
- **Concept** : Suggérer des produits en fonction du comportement d'achat (Recommandation Engine).
- **Conception** : Mise en place d'un pipeline de données avec Python (Pandas/Scikit-learn) analysant les logs de commande.
