import 'dart:io';

import 'package:flutter/material.dart';

class FullscreenImageScreen extends StatelessWidget {
  final String imagePath;

  const FullscreenImageScreen({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(backgroundColor: Colors.black, elevation: 0),

      body: InteractiveViewer(
        minScale: 0.5,
        maxScale: 8,

        child: Center(
          child: Image.file(
            File(imagePath),

            fit: BoxFit.contain,

            errorBuilder: (context, error, stackTrace) {
              return const Center(
                child: Text(
                  'Imagem não encontrada',
                  style: TextStyle(color: Colors.white),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
