// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class EhAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EhAppBar({
    required this.title,
    this.actions,
    this.showBackButton = true,
    this.onBack,
    super.key,
  });

  final String title;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) => AppBar(
        title: Text(title,
            style: AppTextStyles.titleLarge.copyWith(color: AppColors.white)),
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        leading: showBackButton
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.white),
                onPressed: onBack ?? () => Navigator.maybePop(context),
              )
            : null,
        actions: actions,
      );

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
