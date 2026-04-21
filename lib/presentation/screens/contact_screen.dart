import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:pandu_project/core/constants/app_spacing.dart';
import 'package:pandu_project/core/extension/alignment_extension.dart';
import 'package:pandu_project/core/extension/padding_extension.dart';
import 'package:pandu_project/core/theme/app_colors.dart';
import 'package:pandu_project/domain/entities/chat_room_entity.dart';
import 'package:pandu_project/domain/entities/user_entity.dart';
import 'package:pandu_project/presentation/providers/bloc/chat_room/room_bloc.dart';
import 'package:pandu_project/presentation/providers/bloc/user/user_bloc.dart';
import 'package:pandu_project/presentation/providers/page_provider.dart';
import 'package:pandu_project/presentation/widgets/chat_room_tile.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  List<UserEntity> users = [];
  String username = '';
  String contactName = '';

  @override
  void initState() {
    username = context.read<PageProvider>().activeUser.username;
    context.read<UserBloc>().add(GetAllUsers());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.errigalWhite,
      body: BlocConsumer<UserBloc, UserState>(
        listener: (context, state) {
          if (state is SuccessToGetAllDataState) {
            users = state.users;
            users.removeWhere((user) => user.name == username);
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => context.goNamed('home'),
                      child: HeroIcon(HeroIcons.chevronLeft),
                    ),
                    SizedBox(width: AppSpacing.s),
                    Text(
                      'Let\'s Start a Conversation!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ).withAlignment(Alignment.centerLeft).paddingAll(AppSpacing.xl),
                BlocConsumer<RoomBloc, RoomState>(
                  listener: (context, state) {
                    if (state is SuccessToAddRoomState) {
                      context.goNamed(
                        'chat',
                        pathParameters: {
                          'id': state.roomId,
                          'name': contactName,
                        },
                      );
                    }
                  },
                  builder: (context, state) {
                    return Expanded(
                      child: ListView.builder(
                        itemCount: users.length,
                        itemBuilder: (context, index) {
                          final room = ChatRoomEntity(
                            roomId: '',
                            name: users[index].name,
                            senderName: username,
                          );
                          return ChatRoomTile(
                            name: users[index].name,
                            onPressed: () {
                              print('success');
                              contactName = users[index].name;
                              context.read<RoomBloc>().add(AddRoom(room));
                            },
                          );
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
