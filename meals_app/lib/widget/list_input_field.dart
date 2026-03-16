import 'package:flutter/material.dart';

class ListInputField extends StatefulWidget {
  final List<String> initialItems;
  final ValueChanged<List<String>>? onChanged;
  final String hintText;
  final String emptyErrorText; // for validation if required
  final bool allowDuplicates;

  const ListInputField({
    Key? key,
    this.initialItems = const [],
    this.onChanged,
    this.hintText = 'Add item',
    this.emptyErrorText = 'Please add at least one item',
    this.allowDuplicates = false,
  }) : super(key: key);

  @override
  State<ListInputField> createState() => _ListInputFieldState();
}

class _ListInputFieldState extends State<ListInputField> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  late List<String> _items;

  @override
  void initState() {
    super.initState();
    _items = List.from(widget.initialItems);
  }

  void _notify() {
    widget.onChanged?.call(List.unmodifiable(_items));
    setState(() {}); // refresh UI
  }

  void _addItem() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    if (!widget.allowDuplicates && _items.contains(text)) {
      // optional: show a toast/snack-bar
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Item already added')));
      return;
    }
    _items.add(text);
    _controller.clear();
    _focusNode.requestFocus();
    _notify();
  }

  void _editItem(int index) async {
    final edited = await showDialog<String>(
      context: context,
      builder: (context) {
        final editController = TextEditingController(text: _items[index]);
        return AlertDialog(
          title: Text(
            'Edit item',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          content: TextField(
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSecondaryContainer,
            ),
            controller: editController,
            autofocus: true,
            minLines: 1,
            maxLines: 5,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor: Theme.of(
                  context,
                ).colorScheme.onPrimaryContainer, // Text and icon color
              ),
              onPressed: () =>
                  Navigator.pop(context, editController.text.trim()),
              child: Text(
                'Save',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (edited != null && edited.isNotEmpty) {
      if (!widget.allowDuplicates &&
          _items.contains(edited) &&
          _items[index] != edited) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Another item with same text exists')),
        );
        return;
      }
      _items[index] = edited;
      _notify();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Input row
        Row(
          children: [
            Expanded(
              child: TextField(
                style: TextStyle(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSecondaryContainer, // Text color while typing
                ),
                controller: _controller,
                focusNode: _focusNode,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _addItem(),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  // small rounded outline
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            SizedBox(width: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor: Theme.of(
                  context,
                ).colorScheme.onPrimaryContainer, // Text and icon color
              ),
              onPressed: _addItem,
              child: Text('Add'),
            ),
          ],
        ),

        SizedBox(height: 8),

        // List (reorderable + dismissible)
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 100),
          child: ReorderableListView.builder(
            shrinkWrap: true,
            itemCount: _items.length,
            onReorder: (oldIndex, newIndex) {
              setState(() {
                if (newIndex > oldIndex) newIndex -= 1;
                final item = _items.removeAt(oldIndex);
                _items.insert(newIndex, item);
                _notify();
              });
            },
            itemBuilder: (context, index) {
              final item = _items[index];
              return Dismissible(
                key: ValueKey(item + index.toString()),
                direction: DismissDirection.endToStart,
                onDismissed: (_) {
                  _items.removeAt(index);
                  _notify();
                },
                background: Container(
                  color: Colors.redAccent,
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 16),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                child: ListTile(
                  key: ValueKey('tile_$index'),
                  title: Text(item),
                  leading: Icon(Icons.drag_handle),
                  trailing: IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () => _editItem(index),
                  ),
                  onTap: () => _editItem(index),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }
}
