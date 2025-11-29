// lib/widgets/header_image.dart
import 'package:flutter/material.dart';

class HeaderImage extends StatelessWidget {
  final String assetPath;
  final double size;
  final Color fallbackColor;

  const HeaderImage({
    Key? key,
    required this.assetPath,
    this.size = 84,
    this.fallbackColor = const Color(0xFFE8F4F0),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: fallbackColor,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          assetPath,
          fit: BoxFit.cover,
          errorBuilder: (c, e, s) => Icon(Icons.image, size: size * 0.5, color: Theme.of(context).primaryColor),
        ),
      ),
    );
  }
}
