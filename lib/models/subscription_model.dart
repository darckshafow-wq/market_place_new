/// Modèle de souscription aligné sur le backend
class SubscriptionModel {
  final String agencyId;
  final String plan;
  final DateTime createdAt;
  final DateTime updatedAt;

  SubscriptionModel({
    required this.agencyId,
    required this.plan,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      agencyId: json['agency_id'] as String,
      plan: json['plan'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'agency_id': agencyId,
      'plan': plan,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  SubscriptionModel copyWith({
    String? agencyId,
    String? plan,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SubscriptionModel(
      agencyId: agencyId ?? this.agencyId,
      plan: plan ?? this.plan,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
