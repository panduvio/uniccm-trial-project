import 'package:flutter/material.dart';
import 'package:pandu_project/core/constants/app_radius.dart';
import 'package:pandu_project/core/constants/app_spacing.dart';
import 'package:pandu_project/core/theme/app_colors.dart';
import 'package:pandu_project/domain/entities/chat_message_entity.dart';

class ChatBubble extends StatelessWidget {
  final bool isSelf;
  final ChatMessageEntity chat;

  ChatBubble({required this.isSelf, required this.chat, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppSpacing.s),
      padding: EdgeInsets.all(AppSpacing.l),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.card),
          topRight: Radius.circular(AppRadius.card),
          bottomLeft: !isSelf
              ? Radius.circular(0)
              : Radius.circular(AppRadius.card),
          bottomRight: isSelf
              ? Radius.circular(0)
              : Radius.circular(AppRadius.card),
        ),
        color: isSelf ? AppColors.ifICouldFly : AppColors.white,
      ),
      child: Column(
        crossAxisAlignment: isSelf
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(
            chat.message,
            style: TextStyle(
              color: !isSelf ? AppColors.ifICouldFly : AppColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            '${chat.timestamp.hour}:${chat.timestamp.minute}',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: !isSelf ? AppColors.ifICouldFly : AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
