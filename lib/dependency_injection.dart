import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pandu_project/data/models/chat_message_model.dart';
import 'package:pandu_project/data/models/chat_room_model.dart';
import 'package:pandu_project/data/models/user_model.dart';
import 'package:pandu_project/data/repositories/chat_message_repository_impl.dart';
import 'package:pandu_project/data/repositories/chat_room_repository_impl.dart';
import 'package:pandu_project/data/repositories/user_repository_impl.dart';
import 'package:pandu_project/data/sources/chat_message_hive.dart';
import 'package:pandu_project/data/sources/chat_room_hive.dart';
import 'package:pandu_project/data/sources/user_hive.dart';
import 'package:pandu_project/domain/repositories/chat_message_repository.dart';
import 'package:pandu_project/domain/repositories/chat_room_repository.dart';
import 'package:pandu_project/domain/repositories/user_repository.dart';
import 'package:pandu_project/domain/usecases/chat_room/add_chat_room_usecase.dart';
import 'package:pandu_project/domain/usecases/chat_room/get_all_chat_rooms_usecase.dart';
import 'package:pandu_project/domain/usecases/chat_room/get_chat_room_by_name_usecase.dart';
import 'package:pandu_project/domain/usecases/message/get_all_chat_message_usecase.dart';
import 'package:pandu_project/domain/usecases/message/post_chat_usecase.dart';
import 'package:pandu_project/domain/usecases/user/get_all_users_usecase.dart';
import 'package:pandu_project/domain/usecases/user/get_user_data_usecase.dart';
import 'package:pandu_project/domain/usecases/user/user_login_usecase.dart';
import 'package:pandu_project/domain/usecases/user/user_register_usecase.dart';

final sl = GetIt.instance;

void setUp(
  Box<UserModel> userBox,
  Box<ChatRoomModel> chatRoomBox,
  Box<ChatMessageModel> chatMessageBox,
) {
  // Box
  sl.registerLazySingleton<Box<UserModel>>(() => userBox);
  sl.registerLazySingleton<Box<ChatRoomModel>>(() => chatRoomBox);
  sl.registerLazySingleton<Box<ChatMessageModel>>(() => chatMessageBox);

  // Hive
  sl.registerLazySingleton<UserHive>(() => UserHiveImpl(sl<Box<UserModel>>()));
  sl.registerLazySingleton<ChatRoomHive>(
    () => ChatRoomHiveImpl(sl<Box<ChatRoomModel>>()),
  );
  sl.registerLazySingleton<ChatMessageHive>(
    () => ChatMessageHiveImpl(sl<Box<ChatMessageModel>>()),
  );

  // Repositories
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(sl()));
  sl.registerLazySingleton<ChatMessageRepository>(
    () => ChatMessageRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<ChatRoomRepository>(
    () => ChatRoomRepositoryImpl(sl()),
  );

  // Usecases
  sl.registerLazySingleton<UserRegisterUsecase>(
    () => UserRegisterUsecase(sl()),
  );
  sl.registerLazySingleton<UserLoginUsecase>(() => UserLoginUsecase(sl()));
  sl.registerLazySingleton<GetUserDataUsecase>(() => GetUserDataUsecase(sl()));
  sl.registerLazySingleton<GetAllUsersUsecase>(() => GetAllUsersUsecase(sl()));

  sl.registerLazySingleton<GetAllChatMessageUsecase>(
    () => GetAllChatMessageUsecase(sl()),
  );
  sl.registerLazySingleton<PostChatUsecase>(() => PostChatUsecase(sl()));

  sl.registerLazySingleton<GetAllChatRoomsUsecase>(
    () => GetAllChatRoomsUsecase(sl()),
  );
  sl.registerLazySingleton<GetChatRoomByNameUsecase>(
    () => GetChatRoomByNameUsecase(sl()),
  );
  sl.registerLazySingleton<AddChatRoomUsecase>(() => AddChatRoomUsecase(sl()));
}
