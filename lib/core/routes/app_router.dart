import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../features/notes/data/AddNotePage.dart';
import '../../features/presentation/controllers/authController.dart';
import '../../features/presentation/pages/homePage.dart';
import '../../features/presentation/pages/loginPage.dart';
import '../../features/presentation/pages/registrationPage.dart';
import '../../features/splash/splash_page.dart';

class AppRouter {
  static final AuthController authController = Get.put(AuthController());

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final loggedIn = authController.isLoggedIn.value;

      final isGoingToLogin = state.fullPath == '/login';
      final isGoingToRegister = state.fullPath == '/register';

      // If NOT logged in → block home
      if (!loggedIn && !(isGoingToLogin || isGoingToRegister)) {
        return '/login';
      }

      // If logged in → block login/register
      if (loggedIn && (isGoingToLogin || isGoingToRegister)) {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (c, s) => SplashPage()),
      GoRoute(path: '/login', builder: (c, s) => LoginPage()),
      GoRoute(path: '/register', builder: (c, s) => RegisterPage()),
      GoRoute(path: '/home', builder: (c, s) => HomePage()),
      GoRoute(path: '/add', builder: (c, s) => AddNotePage()),
    ],
  );
}