import 'package:flutter/material.dart';
import 'package:heroicons/heroicons.dart';
import 'package:pandu_project/core/constants/app_radius.dart';
import 'package:pandu_project/core/constants/app_spacing.dart';
import 'package:pandu_project/core/theme/app_colors.dart';

class CustomSnackBar extends StatelessWidget {
  final HeroIcons icon;
  final String message;
  final bool isError;
  const CustomSnackBar({
    required this.icon,
    required this.message,
    required this.isError,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SnackBar(
      content: Row(
        children: [
          HeroIcon(
            icon,
            size: 20,
            color: isError ? AppColors.bloodBurst : AppColors.greenKatamari,
          ),
          SizedBox(width: AppSpacing.s),
          Text(
            message,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isError ? AppColors.bloodBurst : AppColors.greenKatamari,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
      backgroundColor: isError
          ? AppColors.bloodBurst.withAlpha(50)
          : AppColors.greenKatamari.withAlpha(50),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: isError ? AppColors.bloodBurst : AppColors.greenKatamari,
        ),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      margin: EdgeInsets.all(AppSpacing.m),
    );
  }
}
