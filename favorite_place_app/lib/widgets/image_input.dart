import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImageInput extends StatefulWidget {
  const ImageInput({super.key, required this.onPickImage});
  final void Function(File image) onPickImage;
  @override
  State<ImageInput> createState() => _ImageInputState();
}

class _ImageInputState extends State<ImageInput> {
  File? _selectedImage;
  bool showImageOptions = false;

  void _showImageOptions() {
    setState(() {
      showImageOptions = true;
    });
  }

  void _openCamera() async {
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
      imageQuality: null,
    );
    if (pickedImage == null) {
      return;
    }
    setState(() {
      _selectedImage = File(pickedImage.path);
    });
    widget.onPickImage(_selectedImage!);
  }

  void _openGallery() async {
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 600,
    );
    if (pickedImage == null) {
      return;
    }
    setState(() {
      _selectedImage = File(pickedImage.path);
    });
    widget.onPickImage(_selectedImage!);
  }

  void _openPictureReSelector() {
    setState(() {
      _selectedImage = null;
      showImageOptions = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget imageOptions = Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextButton.icon(
            onPressed: _openCamera,
            icon: Icon(Icons.photo_camera),
            label: Text('Camera', style: TextStyle(fontSize: 18)),
          ),
          TextButton.icon(
            onPressed: _openGallery,
            icon: Icon(Icons.photo),
            label: Text('Gallery', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
    Widget content = showImageOptions
        ? imageOptions
        : TextButton.icon(
            onPressed: _showImageOptions,
            icon: Icon(Icons.camera),
            label: Text('Take Picture', style: TextStyle(fontSize: 18)),
          );

    if (_selectedImage != null) {
      content = GestureDetector(
        onTap: _openPictureReSelector,
        child: Stack(
          children: [
            Image.file(
              _selectedImage!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Positioned(
              right: 8,
              bottom: 8,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                color: Colors
                    .black54, // semi-transparent background for readability
                child: Text(
                  'Tap on Image for reselect',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      );
    }
    return Container(
      height: 250,
      width: double.infinity,
      alignment: Alignment.center,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: Theme.of(context).colorScheme.primary.withAlpha(55),
        ),
        borderRadius: BorderRadiusGeometry.all(Radius.circular(18)),
      ),
      child: content,
    );
  }
}
