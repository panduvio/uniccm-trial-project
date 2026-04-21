import 'package:flutter/material.dart';
import 'package:pandu_project/core/constants/app_radius.dart';
import 'package:pandu_project/core/constants/app_spacing.dart';
import 'package:pandu_project/core/extension/padding_extension.dart';
import 'package:pandu_project/core/theme/app_colors.dart';

class ChatRoomTile extends StatelessWidget {
  final String name;
  final Function() onPressed;
  const ChatRoomTile({required this.name, required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.all(AppSpacing.s),
        width: double.maxFinite,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.card),
          color: AppColors.errigalWhite,
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(30),
              spreadRadius: 2,
              blurRadius: 7,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: Text(
          name,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
        ),
      ).paddingSymmetrical(AppSpacing.xl, AppSpacing.s),
    );
  }
}
