class Stand {
  final String id;
  final String name;
  final String description;
  final String logoUrl;
  final String ownerId;
  final double rating;
  final int reviewsCount;

  const Stand({
    required this.id,
    required this.name,
    required this.description,
    required this.logoUrl,
    required this.ownerId,
    required this.rating,
    required this.reviewsCount,
  });

  factory Stand.fromJson(Map<String, dynamic> json) {
    return Stand(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      logoUrl: json['logo_url'] ?? '',
      ownerId: json['owner_id'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewsCount: json['reviews_count'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'logo_url': logoUrl,
      'owner_id': ownerId,
      'rating': rating,
      'reviews_count': reviewsCount,
    };
  }
}
