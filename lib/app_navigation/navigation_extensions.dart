import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

extension GoRouterX on BuildContext {
  void safeGo(String path, {Object? extra}) =>
      GoRouter.of(this).go(path, extra: extra);

  Future<T?> safePush<T>(String path, {Object? extra}) =>
      GoRouter.of(this).push<T>(path, extra: extra);

  void safePop<T>([T? result]) {
    if (GoRouter.of(this).canPop()) GoRouter.of(this).pop(result);
  }
}
