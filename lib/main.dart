import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pandu_project/core/router/app_router.dart';
import 'package:pandu_project/data/models/chat_message_model.dart';
import 'package:pandu_project/data/models/chat_room_model.dart';
import 'package:pandu_project/data/models/user_model.dart';
import 'package:pandu_project/dependency_injection.dart';
import 'package:pandu_project/presentation/providers/bloc/chat_message/chat_bloc.dart';
import 'package:pandu_project/presentation/providers/bloc/chat_room/room_bloc.dart';
import 'package:pandu_project/presentation/providers/bloc/user/user_bloc.dart';
import 'package:pandu_project/presentation/providers/page_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(ChatMessageModelAdapter());
  Hive.registerAdapter(ChatRoomModelAdapter());

  final chatRoomBox = await Hive.openBox<ChatRoomModel>('chatRooms');
  final chatMessageBox = await Hive.openBox<ChatMessageModel>('chatMessages');
  final userBox = await Hive.openBox<UserModel>('users');

  setUp(userBox, chatRoomBox, chatMessageBox);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => PageProvider()),
        BlocProvider(create: (context) => UserBloc()),
        BlocProvider(create: (context) => RoomBloc()),
        BlocProvider(create: (context) => ChatBloc()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
    );
  }
}
