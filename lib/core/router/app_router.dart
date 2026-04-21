import 'package:go_router/go_router.dart';
import 'package:pandu_project/presentation/screens/chat_room_screen.dart';
import 'package:pandu_project/presentation/screens/contact_screen.dart';
import 'package:pandu_project/presentation/screens/home_screen.dart';
import 'package:pandu_project/presentation/screens/login_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      // GoRoute(
      //   path: '/onboarding',
      //   name: 'onboarding',
      //   builder: (_, __) => const OnboardingScreen(),
      // ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(path: '/home', name: 'home', builder: (_, __) => HomeScreen()),
      GoRoute(
        path: '/contact',
        name: 'contact',
        builder: (_, __) => ContactScreen(),
      ),
      GoRoute(
        path: '/chat/:id/:name',
        name: 'chat',
        builder: (context, state) {
          final String roomId = state.pathParameters['id']!;
          final String contactName = state.pathParameters['name']!;
          return ChatRoomScreen(contactName: contactName, chatRoomId: roomId);
        },
      ),
    ],
  );
}
