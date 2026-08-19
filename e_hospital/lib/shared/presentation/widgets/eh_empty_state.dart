// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:e_hospital/shared/presentation/widgets/eh_button.dart';
import 'package:flutter/material.dart';

class EhEmptyState extends StatelessWidget {
  const EhEmptyState({
    required this.title,
    required this.subtitle,
    this.icon = Icons.inbox,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 72, color: AppColors.textSecondary.withOpacity(0.5)),
              const SizedBox(height: 16),
              Text(title,
                  style: AppTextStyles.titleLarge, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: AppTextStyles.bodySmall,
                textAlign: TextAlign.center,
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 24),
                EhButton(text: actionLabel!, onPressed: onAction),
              ],
            ],
          ),
        ),
      );
}
