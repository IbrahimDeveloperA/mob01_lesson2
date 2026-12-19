// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:auto_route/auto_route.dart' as _i4;
import 'package:flutter/widgets.dart' as _i5;
import 'package:mob01_lesson2/ui/create_todo/create_todo_page.dart' as _i1;
import 'package:mob01_lesson2/ui/main/main_page.dart' as _i2;
import 'package:mob01_lesson2/ui/on_board/on_board_page.dart' as _i3;

/// generated route for
/// [_i1.CreateTodoPage]
class CreateTodoRoute extends _i4.PageRouteInfo<CreateTodoRouteArgs> {
  CreateTodoRoute({_i5.Key? key, List<_i4.PageRouteInfo>? children})
    : super(
        CreateTodoRoute.name,
        args: CreateTodoRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'CreateTodoRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreateTodoRouteArgs>(
        orElse: () => const CreateTodoRouteArgs(),
      );
      return _i1.CreateTodoPage(key: args.key);
    },
  );
}

class CreateTodoRouteArgs {
  const CreateTodoRouteArgs({this.key});

  final _i5.Key? key;

  @override
  String toString() {
    return 'CreateTodoRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreateTodoRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [_i2.MainPage]
class MainRoute extends _i4.PageRouteInfo<void> {
  const MainRoute({List<_i4.PageRouteInfo>? children})
    : super(MainRoute.name, initialChildren: children);

  static const String name = 'MainRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i2.MainPage();
    },
  );
}

/// generated route for
/// [_i3.OnBoardPage]
class OnBoardRoute extends _i4.PageRouteInfo<void> {
  const OnBoardRoute({List<_i4.PageRouteInfo>? children})
    : super(OnBoardRoute.name, initialChildren: children);

  static const String name = 'OnBoardRoute';

  static _i4.PageInfo page = _i4.PageInfo(
    name,
    builder: (data) {
      return const _i3.OnBoardPage();
    },
  );
}
