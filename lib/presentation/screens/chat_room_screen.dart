import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:pandu_project/core/constants/app_spacing.dart';
import 'package:pandu_project/core/extension/alignment_extension.dart';
import 'package:pandu_project/core/extension/padding_extension.dart';
import 'package:pandu_project/core/theme/app_colors.dart';
import 'package:pandu_project/domain/entities/chat_message_entity.dart';
import 'package:pandu_project/presentation/providers/bloc/chat_message/chat_bloc.dart';
import 'package:pandu_project/presentation/providers/page_provider.dart';
import 'package:pandu_project/presentation/widgets/chat_bubble.dart';
import 'package:pandu_project/presentation/widgets/custom_text_field.dart';

class ChatRoomScreen extends StatefulWidget {
  final String contactName;
  final String chatRoomId;
  const ChatRoomScreen({
    required this.contactName,
    required this.chatRoomId,
    super.key,
  });

  @override
  State<ChatRoomScreen> createState() =>
      _ChatRoomScreenState(contactName, chatRoomId);
}

class _ChatRoomScreenState extends State<ChatRoomScreen> {
  final String contactName;
  final String chatRoomId;
  TextEditingController messageController = TextEditingController();
  List<ChatMessageEntity> chats = [];
  String userId = '';

  _ChatRoomScreenState(this.contactName, this.chatRoomId);

  @override
  void initState() {
    context.read<ChatBloc>().add(GetChats(chatRoomId));
    userId = context.read<PageProvider>().activeUser.id;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => context.goNamed('home'),
          child: HeroIcon(HeroIcons.chevronLeft),
        ),
        backgroundColor: AppColors.errigalWhite,
        shadowColor: AppColors.black,
        title: Text(contactName),
      ),
      backgroundColor: AppColors.errigalWhite,
      body: BlocConsumer<ChatBloc, ChatState>(
        listener: (context, state) {
          if (state is SuccesToGetChats) {
            chats = state.chats;
            chats.sort((a, b) => a.timestamp.compareTo(b.timestamp));
          }
        },
        builder: (context, state) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: chats.length,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: double.maxFinite,
                      child:
                          ChatBubble(
                            isSelf: chats[index].userId == userId,
                            chat: chats[index],
                          ).withAlignment(
                            chats[index].userId == userId
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                          ),
                    );
                  },
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: messageController,
                      label: '',
                      hint: 'Message',
                    ),
                  ),
                  SizedBox(width: AppSpacing.s),
                  GestureDetector(
                    onTap: () {
                      final chat = ChatMessageEntity(
                        id: '',
                        chatRoomId: chatRoomId,
                        userId: userId,
                        message: messageController.text,
                        timestamp: DateTime.now(),
                      );
                      context.read<ChatBloc>().add(PostChat(chat));
                      messageController.clear();
                    },
                    child: HeroIcon(
                      HeroIcons.paperAirplane,
                      color: AppColors.ifICouldFly,
                    ),
                  ),
                ],
              ),
            ],
          ).paddingAll(AppSpacing.l);
        },
      ),
    );
  }
}
