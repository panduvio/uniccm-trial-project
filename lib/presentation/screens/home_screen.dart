import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:heroicons/heroicons.dart';
import 'package:pandu_project/core/constants/app_spacing.dart';
import 'package:pandu_project/core/extension/padding_extension.dart';
import 'package:pandu_project/core/theme/app_colors.dart';
import 'package:pandu_project/domain/entities/chat_room_entity.dart';
import 'package:pandu_project/presentation/providers/bloc/chat_room/room_bloc.dart';
import 'package:pandu_project/presentation/providers/page_provider.dart';
import 'package:pandu_project/presentation/widgets/chat_room_tile.dart';
import 'package:pandu_project/presentation/widgets/custom_button.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String username = '';
  List<ChatRoomEntity> chatRooms = [];

  @override
  void initState() {
    username = context.read<PageProvider>().activeUser.username;
    context.read<RoomBloc>().add(GetRooms(username));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.errigalWhite,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.goNamed('contact');
        },
        child: HeroIcon(HeroIcons.chatBubbleLeft),
      ),
      body: Center(
        child: BlocConsumer<RoomBloc, RoomState>(
          listener: (context, state) {
            if (state is SuccessToGetRoomsState) {
              chatRooms = state.rooms;
            }
          },
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: chatRooms.length,
                    itemBuilder: (context, index) {
                      return ChatRoomTile(
                        name: chatRooms[index].name == username
                            ? chatRooms[index].senderName
                            : chatRooms[index].name,
                        onPressed: () {
                          context.goNamed(
                            'chat',
                            pathParameters: {
                              'id': chatRooms[index].roomId,
                              'name': chatRooms[index].name == username
                                  ? chatRooms[index].senderName
                                  : chatRooms[index].name,
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: AppSpacing.s),
                CustomButton(
                  content: 'Log Out',
                  onTap: () {
                    context.goNamed('login');
                  },
                ).paddingAll(AppSpacing.xl),
              ],
            );
          },
        ),
      ),
    );
  }
}
