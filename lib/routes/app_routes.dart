import 'package:get/get.dart';
import 'package:ibank/presentation/views/auth/register_screen.dart';
import '../presentation/views/home_screen.dart';
import '../presentation/views/auth/login_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String login = '/login';
  static const String register = '/register';

  static final List<GetPage> pages = [
    GetPage(name: home, page: () => const HomeScreen()),
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(name: register, page: () => RegisterScreen()),
  ];
}
