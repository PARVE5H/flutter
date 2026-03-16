import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectedCategoriesNotifier extends StateNotifier<List<String>> {
  SelectedCategoriesNotifier() : super([]);
  void setSelectedCategories(List<String> selectedCategory) {
    state = selectedCategory;
  }
}

final selectedCategoriesProvider =
    StateNotifierProvider<SelectedCategoriesNotifier, List<String>>(
      (ref) => SelectedCategoriesNotifier(),
    );
