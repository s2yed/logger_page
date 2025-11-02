import 'package:flutter/widgets.dart';
import 'app_logger.dart';

/// Wrapper لكل صفحة، ياخد اسم الصفحة ويحسب الوقت وrebuilds
class PageTracker extends StatefulWidget {
  final String pageName;
  final Widget child;

  const PageTracker({required this.pageName, required this.child, super.key});

  @override
  State<PageTracker> createState() => _PageTrackerState();
}

class _PageTrackerState extends State<PageTracker> {
  late DateTime _enterTime;

  @override
  void initState() {
    super.initState();
    _enterTime = DateTime.now();

    // سجل دخول الصفحة فوراً
    AppLogger().logPage({
      'uid': AppLogger().newUid(),
      'page': widget.pageName,
      'enterTime': _enterTime.toIso8601String(),
      'event': 'push',
      'rebuildCount': 0,
    });
  }

  @override
  void dispose() {
    final exitTime = DateTime.now();
    final durationMs = exitTime.difference(_enterTime).inMilliseconds;

    AppLogger().logPage({
      'uid': AppLogger().newUid(),
      'page': widget.pageName,
      'enterTime': _enterTime.toIso8601String(),
      'exitTime': exitTime.toIso8601String(),
      'durationMs': durationMs,
      'rebuildCount': _rebuildCount,
      'event': 'pop',
    });
    super.dispose();
  }

  int _rebuildCount = 0;

  @override
  Widget build(BuildContext context) {
    _rebuildCount++;
    return widget.child;
  }
}
