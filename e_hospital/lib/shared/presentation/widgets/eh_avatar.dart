// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class EhAvatar extends StatelessWidget {
  const EhAvatar({
    required this.name,
    this.imageUrl,
    this.size = 48.0,
    super.key,
  });

  final String name;
  final String? imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    final initials = name.isNotEmpty
        ? name.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase()
        : 'U';
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primary, width: 1.5),
      ),
      child: Center(
        child: Text(
          initials,
          style: AppTextStyles.titleMedium.copyWith(
            color: AppColors.primary,
            fontSize: size * 0.4,
          ),
        ),
      ),
    );
  }
}
