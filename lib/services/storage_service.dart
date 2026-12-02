import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/wishlist_item.dart';

class StorageService {
  static const String _key = 'wishlist_items';

  static Future<List<WishlistItem>> loadItems() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(_key);

    if (data == null) {
      return [];
    }

    final List<dynamic> decoded = jsonDecode(data);

    return decoded
        .map((item) => WishlistItem.fromJson(item))
        .toList();
  }

  static Future<void> saveItems(List<WishlistItem> items) async {
    final prefs = await SharedPreferences.getInstance();

    final data = jsonEncode(
      items.map((item) => item.toJson()).toList(),
    );

    await prefs.setString(_key, data);
  }
}
