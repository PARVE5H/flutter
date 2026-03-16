enum Complexity { simple, challenging, hard }

enum Affordability { affordable, pricey, luxurious }

class Meal {
  Meal({
    required this.id,
    required this.categories,
    required this.title,
    this.imageUrl,
    required this.ingredients,
    required this.steps,
    required this.duration,
    required this.complexity,
    required this.affordability,
    required this.isGlutenFree,
    required this.isLactoseFree,
    required this.isVegan,
    required this.isVegetarian,
  });

  final String id;
  final List<String> categories;
  final String title;
  String? imageUrl;
  final List<String> ingredients;
  final List<String> steps;
  final int duration;
  final Complexity complexity;
  final Affordability affordability;
  final bool isGlutenFree;
  final bool isLactoseFree;
  final bool isVegan;
  final bool isVegetarian;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'categories': categories,
      'title': title,
      'duration': duration,
      'complexity': complexity.index, // store enum as int
      'affordability': affordability.index, // store enum as int
      'imageUrl': imageUrl,
      'ingredients': ingredients,
      'steps': steps,
      'isGlutenFree': isGlutenFree,
      'isVegan': isVegan,
      'isVegetarian': isVegetarian,
      'isLactoseFree': isLactoseFree,
    };
  }

  factory Meal.fromMap(Map<String, dynamic> m) {
    return Meal(
      id: m['id'] as String,
      categories: List<String>.from(m['categories'] ?? []),
      title: m['title'] as String,
      duration: m['duration'] as int,
      complexity: Complexity.values[(m['complexity'] as int?) ?? 0],
      affordability: Affordability.values[(m['affordability'] as int?) ?? 0],
      imageUrl: m['imageUrl'] as String,
      ingredients: List<String>.from(m['ingredients'] ?? []),
      steps: List<String>.from(m['steps'] ?? []),
      isGlutenFree: m['isGlutenFree'] as bool? ?? false,
      isVegan: m['isVegan'] as bool? ?? false,
      isVegetarian: m['isVegetarian'] as bool? ?? false,
      isLactoseFree: m['isLactoseFree'] as bool? ?? false,
    );
  }
}
