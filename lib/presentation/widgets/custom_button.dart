import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:pandu_project/core/constants/app_radius.dart';
import 'package:pandu_project/core/extension/alignment_extension.dart';
import 'package:pandu_project/core/extension/padding_extension.dart';
import 'package:pandu_project/core/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String content;
  final Function() onTap;
  final bool isOutline;
  final Color? borderColor;
  final Color? buttonColor;
  final Color? contentColor;
  const CustomButton({
    required this.content,
    this.isOutline = false,
    this.borderColor,
    this.buttonColor,
    this.contentColor,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      shape: OutlineInputBorder(
        borderSide: isOutline
            ? BorderSide(
                width: 1.5,
                color: borderColor ?? AppColors.ifICouldFly,
              )
            : BorderSide.none,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      color: isOutline
          ? AppColors.transparent
          : (buttonColor ?? AppColors.ifICouldFly),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: SizedBox(
          child: Text(
            content,
            style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: contentColor ?? AppColors.errigalWhite,
                  ),
          ).paddingSymmetrical(12, 8).withAlignment(Alignment.center),
        ),
      ),
    );
  }
}