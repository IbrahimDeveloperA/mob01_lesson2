import 'package:flutter/material.dart';
import 'package:mob01_lesson2/router/app_router.dart';

class Application extends StatelessWidget {
  Application({super.key});

  final AppRouter _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: _appRouter.config());
  }
}
