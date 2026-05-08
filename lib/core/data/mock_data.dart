import 'package:market_piece_new/models/product_model.dart';
import 'package:market_piece_new/models/user.dart';
import 'package:market_piece_new/models/stand.dart';

class MockData {
  // --- UTILISATEURS (Pour simuler l'authentification) ---
  static const List<User> users = [
    User(
      id: 'u1',
      name: 'Darck Market',
      email: 'darck@market.com',
      avatarUrl: 'https://i.pravatar.cc/150?u=darck',
      phoneNumber: '+225 0707070707',
    ),
    User(
      id: 'u2',
      name: 'Awa Koné',
      email: 'awa@piece.com',
      avatarUrl: 'https://i.pravatar.cc/150?u=awa',
      phoneNumber: '+225 0505050505',
    ),
  ];

  // --- STANDS (Boutiques des vendeurs) ---
  static const List<Stand> stands = [
    Stand(
      id: 's1',
      name: 'Abidjan Tech',
      description: 'Spécialiste Apple et Samsung en Côte d\'Ivoire.',
      logoUrl: 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?w=200',
      ownerId: 'u1',
      rating: 4.9,
      reviewsCount: 250,
    ),
    Stand(
      id: 's2',
      name: 'Elegance Ivoirienne',
      description: 'Prêt-à-porter et accessoires de luxe.',
      logoUrl: 'https://images.unsplash.com/photo-1441984904996-e0b6ba687e12?w=200',
      ownerId: 'u2',
      rating: 4.7,
      reviewsCount: 120,
    ),
    Stand(
      id: 's3',
      name: 'Auto Prestige',
      description: 'Vente et location de véhicules de luxe.',
      logoUrl: 'https://images.unsplash.com/photo-1562141961-b5d1852d7e41?w=200',
      ownerId: 'u1',
      rating: 4.5,
      reviewsCount: 45,
    ),
  ];

  // --- PRODUITS ---
  static List<ProductModel> products = [
    ProductModel(
      id: '1',
      name: 'iPhone 15 Pro Max',
      description: '256GB, Titane Naturel, Neuf scellé.',
      price: 850000,
      imageUrl: 'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=500',
      category: 'Électronique',
      standId: 's1',
    ),
    ProductModel(
      id: '2',
      name: 'MacBook Pro M3',
      description: '14 pouces, 16GB RAM, 512GB SSD.',
      price: 1200000,
      imageUrl: 'https://images.unsplash.com/photo-1517336714460-45792651e276?w=500',
      category: 'Électronique',
      standId: 's1',
    ),
    ProductModel(
      id: '3',
      name: 'Robe de soirée Wax',
      description: 'Fait main, tissus premium, taille L.',
      price: 35000,
      imageUrl: 'https://images.unsplash.com/photo-1567401893414-76b7b1e5a7a5?w=500',
      category: 'Mode',
      standId: 's2',
    ),
    ProductModel(
      id: '4',
      name: 'Range Rover Velar',
      description: 'Année 2021, 45000km, Full options.',
      price: 45000000,
      imageUrl: 'https://images.unsplash.com/photo-1520031441872-265e4ff70366?w=500',
      category: 'Auto',
      standId: 's3',
    ),
  ];

  // --- CATÉGORIES ---
  static const List<String> categories = [
    'Tous',
    'Électronique',
    'Mode',
    'Maison',
    'Auto',
    'Beauté',
  ];
}
