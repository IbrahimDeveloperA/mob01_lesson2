import 'package:auto_route/auto_route.dart';
import 'package:mob01_lesson2/router/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: OnBoardRoute.page, initial: true),
    AutoRoute(page: MainRoute.page),
    AutoRoute(page: CreateTodoRoute.page),
  ];
}
