import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:meals_app/models/meal.dart';

class FavoriteMealsNotifier extends StateNotifier<List<Meal>> {
  static const String boxName = 'favoritesBox';
  static const String key = 'favorite_meals';
  late Box _box;
  FavoriteMealsNotifier() : super([]) {
    _init();
  }
  Future<void> _init() async {
    try {
      _box = await Hive.openBox(boxName);
      final raw = _box.get(key);
      if (raw == null) {
        state = [];
        return;
      }
      final List<dynamic> rawList = raw as List<dynamic>;
      final loaded = rawList
          .map((e) => Meal.fromMap(Map<String, dynamic>.from(e)))
          .toList();
      state = List<Meal>.unmodifiable(loaded);
    } catch (e) {
      state = [];
    }
  }

  Future<void> _saveToHive() async {
    try {
      final jsonList = state.map((m) => m.toMap()).toList();
      await _box.put(key, jsonList);
    } catch (e) {}
  }

  bool toggleMealFavoriteStatus(Meal meal) {
    final mealIsFavorite = state.contains(meal);
    if (mealIsFavorite) {
      state = state.where((m) => m.id != meal.id).toList();
      _saveToHive();
      return false;
    } else {
      state = [...state, meal];
      _saveToHive();
      return true;
    }
  }

  Future<void> add(Meal meal) async {
    if (state.any((m) => m.id == meal.id)) return;
    state = [...state, meal];
    await _saveToHive();
  }

  Future<void> removeById(String id) async {
    state = state.where((m) => m.id != id).toList();
    await _saveToHive();
  }

  bool isFavorite(String mealId) {
    return state.any((m) => m.id == mealId);
  }

  Future<void> clearAll() async {
    state = [];
    await _box.delete(key);
  }
}

final favoriteMealsProvider =
    StateNotifierProvider<FavoriteMealsNotifier, List<Meal>>((ref) {
      return FavoriteMealsNotifier();
    });
