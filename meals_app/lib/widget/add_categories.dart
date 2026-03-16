import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals_app/provider/selected_categories_provider.dart';

class AddCategories extends ConsumerStatefulWidget {
  const AddCategories({super.key});

  @override
  ConsumerState<AddCategories> createState() {
    return _AddCategoriesState();
  }
}

class _AddCategoriesState extends ConsumerState<AddCategories> {
  bool isItalian = false;
  bool isQuickAndEasy = false;
  bool isHamburgers = false;
  bool isGerman = false;
  bool isLightAndLovely = false;
  bool isExotic = false;
  bool isBreakfast = false;
  bool isAsian = false;
  bool isFrench = false;
  bool isSummer = false;
  bool isIndian = false;

  List<String> _mapCategories() {
    List<String> selectedCategory = [];
    if (isItalian) selectedCategory.add('c1');
    if (isQuickAndEasy) selectedCategory.add('c2');
    if (isHamburgers) selectedCategory.add('c3');
    if (isGerman) selectedCategory.add('c4');
    if (isLightAndLovely) selectedCategory.add('c5');
    if (isExotic) selectedCategory.add('c6');
    if (isBreakfast) selectedCategory.add('c7');
    if (isAsian) selectedCategory.add('c8');
    if (isFrench) selectedCategory.add('c9');
    if (isSummer) selectedCategory.add('c10');
    if (isIndian) selectedCategory.add('c12');
    selectedCategory.add('c11');
    return selectedCategory;
  }

  void onSaveCategories() {
    List<String> selectedCategories = _mapCategories();
    ref
        .read(selectedCategoriesProvider.notifier)
        .setSelectedCategories(selectedCategories);
    Navigator.of(context).pop();
    print(selectedCategories);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: ListView(
        children: [
          SizedBox(height: 8),
          Text(
            'Add Categories',
            style: TextStyle(
              fontSize: 22,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          Divider(),
          CheckboxListTile(
            title: Text("Italian "),
            value: isItalian,
            onChanged: (value) => setState(() => isItalian = value ?? false),
          ),
          CheckboxListTile(
            title: Text("Quick & Easy"),
            value: isQuickAndEasy,
            onChanged: (value) =>
                setState(() => isQuickAndEasy = value ?? false),
          ),
          CheckboxListTile(
            title: Text("Hamburgers"),
            value: isHamburgers,
            onChanged: (value) => setState(() => isHamburgers = value ?? false),
          ),
          CheckboxListTile(
            title: Text("German"),
            value: isGerman,
            onChanged: (value) => setState(() => isGerman = value ?? false),
          ),
          CheckboxListTile(
            title: Text("Light & Lovely"),
            value: isLightAndLovely,
            onChanged: (value) =>
                setState(() => isLightAndLovely = value ?? false),
          ),
          CheckboxListTile(
            title: Text("Exotic"),
            value: isExotic,
            onChanged: (value) => setState(() => isExotic = value ?? false),
          ),
          CheckboxListTile(
            title: Text("Breakfast"),
            value: isBreakfast,
            onChanged: (value) => setState(() => isBreakfast = value ?? false),
          ),
          CheckboxListTile(
            title: Text("Asian"),
            value: isAsian,
            onChanged: (value) => setState(() => isAsian = value ?? false),
          ),
          CheckboxListTile(
            title: Text("Indian"),
            value: isIndian,
            onChanged: (value) => setState(() => isIndian = value ?? false),
          ),
          CheckboxListTile(
            title: Text("French"),
            value: isFrench,
            onChanged: (value) => setState(() => isFrench = value ?? false),
          ),
          CheckboxListTile(
            title: Text("Summer"),
            value: isSummer,
            onChanged: (value) => setState(() => isSummer = value ?? false),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("Cancel", style: TextStyle(color: Colors.red)),
              ),
              SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.primaryContainer,
                  foregroundColor: Theme.of(
                    context,
                  ).colorScheme.onPrimaryContainer,
                ),
                onPressed: onSaveCategories,

                child: Text(
                  'Save',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
              SizedBox(width: 14),
            ],
          ),
        ],
      ),
    );
  }
}
