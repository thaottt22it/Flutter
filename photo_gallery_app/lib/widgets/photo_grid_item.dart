// Displays a single photo in the gallery grid.
import 'dart:io';
import 'package:flutter/material.dart';
import '../models/photo.dart';

class PhotoGridItem extends StatelessWidget {
  final Photo photo;
  final VoidCallback onTap;

  const PhotoGridItem({super.key, required this.photo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Hero(
        tag: photo.id,
        child: Image.file(
          File(photo.imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
