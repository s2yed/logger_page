import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'app_logger.dart';
import 'package:uuid/uuid.dart';

class GlobalPageLogger extends NavigatorObserver {
  final _uuid = const Uuid();
  final Map<Route<dynamic>, _PageInfo> _pages = {};

  @override
  void didPush(Route route, Route? previousRoute) {
    final now = DateTime.now();
    final uid = _uuid.v4();
    final pageName = _getPageName(route);

    _pages[route] = _PageInfo(
      uid: uid,
      name: pageName,
      enterTime: now,
      rebuildCount: 0,
    );

    AppLogger().logPage({
      'uid': uid,
      'page': pageName,
      'enterTime': now.toIso8601String(),
      'event': 'push',
      'rebuildCount': 0,
    });

    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    final now = DateTime.now();
    final info = _pages.remove(route);
    if (info != null) {
      final durationMs = now.difference(info.enterTime).inMilliseconds;
      AppLogger().logPage({
        'uid': info.uid,
        'page': info.name,
        'enterTime': info.enterTime.toIso8601String(),
        'exitTime': now.toIso8601String(),
        'durationMs': durationMs,
        'rebuildCount': info.rebuildCount,
        'event': 'pop',
      });
    }
    super.didPop(route, previousRoute);
  }

  void trackRebuild(Route route) {
    final info = _pages[route];
    if (info != null) {
      info.rebuildCount++;
    }
  }
  String _getPageName(Route route) {
    // لو MaterialPageRoute أو PageRouteBuilder
    if (route is MaterialPageRoute) {
      return route.builder.runtimeType.toString();
    } else if (route is PageRouteBuilder) {
      return route.pageBuilder.runtimeType.toString();
    }

    // fallback لأي route آخر
    return route.settings.name ?? route.runtimeType.toString();
  }

}

class _PageInfo {
  final String uid;
  final String name;
  final DateTime enterTime;
  int rebuildCount;

  _PageInfo({
    required this.uid,
    required this.name,
    required this.enterTime,
    required this.rebuildCount,
  });
}
