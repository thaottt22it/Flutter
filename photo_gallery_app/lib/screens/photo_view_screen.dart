// Displays a single photo in full-screen view.
import 'dart:io';
import 'package:flutter/material.dart';
import '../models/photo.dart';

class PhotoViewScreen extends StatelessWidget {
  final Photo photo;

  const PhotoViewScreen({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: Colors.black,
      body: Center(
        child: Hero(
          tag: photo.id,
          child: Image.file(File(photo.imagePath)),
        ),
      ),
    );
  }
}
