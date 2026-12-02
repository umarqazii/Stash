import 'dart:convert';

class WishlistItem {
  final String id;
  String name;
  String? imageUrl;
  String? imagePath;
  double price;
  Map<String, double> allocations;
  bool isPurchased;

  WishlistItem({
    required this.id,
    required this.name,
    this.imageUrl,
    this.imagePath,
    required this.price,
    Map<String, double>? allocations,
    this.isPurchased = false,
  }) : allocations = allocations ?? {};

  double get totalSaved {
    return allocations.values.fold(0.0, (sum, amount) => sum + amount);
  }

  double get remaining {
    return (price - totalSaved).clamp(0.0, double.infinity);
  }

  double get progress {
    if (price <= 0) return 0;
    return (totalSaved / price).clamp(0.0, 1.0);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'imagePath': imagePath,
      'price': price,
      'allocations': allocations,
      'isPurchased': isPurchased,
    };
  }

  factory WishlistItem.fromJson(Map<String, dynamic> json) {
    return WishlistItem(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      imagePath: json['imagePath'],
      price: (json['price'] as num).toDouble(),
      allocations: (json['allocations'] as Map<String, dynamic>).map(
            (key, value) => MapEntry(key, (value as num).toDouble()),
      ),
      isPurchased: json['isPurchased'] ?? false,
    );
  }

  String toJsonString() => jsonEncode(toJson());

  factory WishlistItem.fromJsonString(String source) {
    return WishlistItem.fromJson(jsonDecode(source));
  }
}
