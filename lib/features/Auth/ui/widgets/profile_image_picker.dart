import 'package:flutter/material.dart';

class ProfileImagePicker extends StatelessWidget {
  final VoidCallback onTap;
  final ImageProvider? image;

  const ProfileImagePicker({super.key, required this.onTap, this.image});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 48,
        backgroundImage: image,
        child: image == null ? const Icon(Icons.camera_alt, size: 28) : null,
      ),
    );
  }
}
