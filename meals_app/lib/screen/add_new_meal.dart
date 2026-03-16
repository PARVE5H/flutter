import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/models/meal.dart';
import 'package:meals_app/provider/meals_provider.dart';
import 'package:meals_app/provider/selected_categories_provider.dart';
import 'package:meals_app/widget/add_categories.dart';
import 'package:uuid/uuid.dart' show Uuid;

import '../widget/list_input_field.dart';

var uuid = Uuid();

class AddNewMeal extends ConsumerStatefulWidget {
  const AddNewMeal({super.key});
  @override
  ConsumerState<AddNewMeal> createState() => _AddNewMealState();
}

class _AddNewMealState extends ConsumerState<AddNewMeal> {
  List<String> ingredients = [];
  List<String> steps = [];
  final _titleController = TextEditingController();
  final _durationController = TextEditingController();
  final _imageController = TextEditingController();
  Complexity _selectedComplexity = Complexity.simple;
  Affordability _selectedAffordability = Affordability.affordable;
  bool isGlutenFree = false;
  bool isLactoseFree = false;
  bool isVegetarian = false;
  bool isVegan = false;

  @override
  void dispose() {
    _titleController.dispose();
    _durationController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  void _showAddCategoryOverlay() {
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      builder: (ctx) {
        return AddCategories();
      },
    );
  }

  void _saveRecipe() {
    String id = uuid.v4();
    final List<String> selectedCategory = ref.read(selectedCategoriesProvider);
    final enteredDuration = int.tryParse(_durationController.text);
    String enteredImageUrl = (_imageController.text.trim().isNotEmpty)
        ? _imageController.text
        : "https://upload.wikimedia.org/wikipedia/commons/d/d1/Image_not_available.png";

    if (_titleController.text.trim().isEmpty ||
        ingredients.isEmpty ||
        steps.isEmpty ||
        enteredDuration == null ||
        enteredDuration <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please add title, duration, ingredients and steps.'),
        ),
      );
      return;
    }

    final createdMeal = Meal(
      id: id,
      categories: selectedCategory,
      title: _titleController.text,
      imageUrl: enteredImageUrl,
      ingredients: ingredients,
      steps: steps,
      duration: enteredDuration,
      complexity: _selectedComplexity,
      affordability: _selectedAffordability,
      isGlutenFree: isGlutenFree,
      isLactoseFree: isLactoseFree,
      isVegetarian: isVegetarian,
      isVegan: isVegan,
    );

    ref.read(mealListProvider.notifier).setMealList(createdMeal);

    ingredients = [];
    steps = [];
    isGlutenFree = false;
    isLactoseFree = false;
    isVegetarian = false;
    isVegan = false;
    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Recipe  '${_titleController.text}'  saved.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add New Meal')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: ListView(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(label: Text("Title")),
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSecondaryContainer, // Text color while typing
              ),
            ),
            SizedBox(height: 15),
            Text(
              'Ingredients',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            SizedBox(height: 6),
            ListInputField(
              initialItems: [],
              hintText: 'e.g., 2 cups flour',
              onChanged: (list) => ingredients = list,
            ),
            Divider(),
            SizedBox(height: 15),
            Text(
              'Steps',
              textAlign: TextAlign.start,
              style: TextStyle(
                fontSize: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            SizedBox(height: 6),
            ListInputField(
              initialItems: [],
              hintText: 'e.g., Preheat oven to 180°C',
              onChanged: (list) => steps = list,
            ),
            Divider(),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      label: Text("Duration"),
                      suffix: Text('min'),
                    ),
                    controller: _durationController,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
                Spacer(),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Theme.of(
                      context,
                    ).colorScheme.onPrimaryContainer,
                  ),
                  onPressed: _showAddCategoryOverlay,
                  child: Text('Add Categories'),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                DropdownButton(
                  value: _selectedComplexity,
                  items: Complexity.values
                      .map(
                        (category) => DropdownMenuItem(
                          value: category,
                          child: Text(
                            category.name.toUpperCase(),
                            style: TextStyle(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSecondaryContainer,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _selectedComplexity = value;
                    });
                  },
                ),
                Spacer(),
                DropdownButton(
                  value: _selectedAffordability,
                  items: Affordability.values
                      .map(
                        (category) => DropdownMenuItem(
                          value: category,
                          child: Text(
                            category.name.toUpperCase(),
                            style: TextStyle(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSecondaryContainer,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _selectedAffordability = value;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 15),
            TextField(
              controller: _imageController,
              decoration: InputDecoration(label: Text("Image URL (optional)")),
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSecondaryContainer,
              ),
            ),
            SizedBox(height: 15),
            CheckboxListTile(
              title: Text("Gluten Free"),
              value: isGlutenFree,
              onChanged: (value) =>
                  setState(() => isGlutenFree = value ?? false),
            ),
            CheckboxListTile(
              title: Text("Lactose Free"),
              value: isLactoseFree,
              onChanged: (value) =>
                  setState(() => isLactoseFree = value ?? false),
            ),
            CheckboxListTile(
              title: Text("Vegetarian "),
              value: isVegetarian,
              onChanged: (value) =>
                  setState(() => isVegetarian = value ?? false),
            ),
            CheckboxListTile(
              title: Text("Vegan"),
              value: isVegan,
              onChanged: (value) => setState(() => isVegan = value ?? false),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor: Theme.of(
                  context,
                ).colorScheme.onPrimaryContainer, // Text and icon color
              ),
              onPressed: _saveRecipe,
              child: Text('Save Recipe'),
            ),
          ],
        ),
      ),
    );
  }
}
