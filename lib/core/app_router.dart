import 'package:go_router/go_router.dart';
import 'package:sunmi_scanner_app/views/home/home_view.dart';

class AppRouter{
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeView(),
      )
    ]
  );
}