import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

class AppLogger {
  static final AppLogger _instance = AppLogger._internal();
  factory AppLogger() => _instance;
  AppLogger._internal();

  final _uuid = const Uuid();
  final List<Map<String, dynamic>> _logs = [];

  String newUid() => _uuid.v4();

  Future<File> _getFile() async {
    if (kDebugMode && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
      final dir = Directory('logs');
      if (!await dir.exists()) await dir.create(recursive: true);
      return File('${dir.path}/pages_logs.json');
    } else {
      final dir = await getApplicationDocumentsDirectory();
      return File('${dir.path}/pages_logs.json');
    }
  }

  void logPage(Map<String, dynamic> entry) async {
    _logs.add(entry);

    // ✅ اطبع في console
    print(const JsonEncoder.withIndent('  ').convert(entry));

    await save();
  }

  Future<void> save() async {
    final file = await _getFile();
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(_logs),
      flush: true,
    );
  }

  void clear() => _logs.clear();
}
