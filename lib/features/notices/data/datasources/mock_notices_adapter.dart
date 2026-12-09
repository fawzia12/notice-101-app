import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../domain/entities/notice_debug_config.dart';
import 'notices_local_storage.dart';

typedef DebugConfigReader = NoticeDebugConfig Function();
typedef DebugFlagConsumer = bool Function();
typedef MockJsonLoader = Future<String> Function();

/// Dio [HttpClientAdapter] serving deterministic mock responses for:
/// - `GET /notices`
/// - `GET /notices?filter=unread`
/// - `POST /notices/{id}/read`
/// - `POST /notices/{id}/unread`
/// - `POST /notices/read-all`
class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter({
    required NoticesLocalStorage localStorage,
    required DebugConfigReader readDebugConfig,
    required DebugFlagConsumer consumeFailNextLoad,
    required DebugFlagConsumer consumeFailNextSave,
    MockJsonLoader? jsonLoader,
    Duration? defaultFetchDelay,
    Duration? mutationDelay,
  }) : _localStorage = localStorage,
       _readDebugConfig = readDebugConfig,
       _consumeFailNextLoad = consumeFailNextLoad,
       _consumeFailNextSave = consumeFailNextSave,
       _jsonLoader =
           jsonLoader ?? (() => rootBundle.loadString(_mockAssetPath)),
       _defaultFetchDelay = defaultFetchDelay ?? const Duration(seconds: 5),
       _mutationDelay = mutationDelay ?? const Duration(milliseconds: 500);

  static const _mockAssetPath = 'assets/mock/notices.json';

  final NoticesLocalStorage _localStorage;
  final DebugConfigReader _readDebugConfig;
  final DebugFlagConsumer _consumeFailNextLoad;
  final DebugFlagConsumer _consumeFailNextSave;
  final MockJsonLoader _jsonLoader;
  final Duration _defaultFetchDelay;
  final Duration _mutationDelay;

  List<Map<String, dynamic>>? _seedNotices;
  final Map<String, bool> _inMemoryReadFlags = {};
  bool _initialized = false;

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    final rawJson = await _jsonLoader();
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final list = (decoded['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList(growable: false);
    _seedNotices = list;

    final savedFlags = await _localStorage.loadReadFlags();
    for (final notice in list) {
      final id = notice['id'] as String;
      _inMemoryReadFlags[id] = savedFlags[id] ?? (notice['is_read'] as bool);
    }
    _initialized = true;
  }

  Future<void> resetToDefaults() async {
    await _localStorage.clearReadFlags();
    _initialized = false;
    _inMemoryReadFlags.clear();
    await _ensureInitialized();
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await _ensureInitialized();

    final method = options.method.toUpperCase();
    final path = options.uri.path;

    if (method == 'GET' && path == '/notices') {
      return _handleGetNotices(options);
    }
    if (method == 'POST' && path == '/notices/read-all') {
      return _handleMarkAllRead();
    }

    final singleReadMatch = RegExp(
      r'^/notices/([^/]+)/(read|unread)$',
    ).firstMatch(path);
    if (method == 'POST' && singleReadMatch != null) {
      final id = singleReadMatch.group(1)!;
      final markAsRead = singleReadMatch.group(2) == 'read';
      return _handleSetSingleRead(id, markAsRead);
    }

    return _jsonResponse(
      statusCode: 404,
      body: {'error': 'Not found: $method $path'},
    );
  }

  Future<ResponseBody> _handleGetNotices(RequestOptions options) async {
    final debug = _readDebugConfig();
    final delay = debug.fastDelay
        ? const Duration(milliseconds: 500)
        : _defaultFetchDelay;
    await Future<void>.delayed(delay);

    if (_consumeFailNextLoad()) {
      return _jsonResponse(
        statusCode: 503,
        body: {'error': 'Simulated network failure on GET /notices'},
      );
    }

    if (debug.simulateEmpty) {
      return _jsonResponse(
        statusCode: 200,
        body: {
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': <Map<String, dynamic>>[],
        },
      );
    }

    final filter = options.uri.queryParameters['filter'];
    final notices = _seedNotices!
        .map((item) {
          final id = item['id'] as String;
          return {
            ...item,
            'is_read': _inMemoryReadFlags[id] ?? (item['is_read'] as bool),
          };
        })
        .where((item) => filter != 'unread' || item['is_read'] == false)
        .toList(growable: false);

    return _jsonResponse(
      statusCode: 200,
      body: {
        'server_time': DateTime.now().toUtc().toIso8601String(),
        'notices': notices,
      },
    );
  }

  Future<ResponseBody> _handleSetSingleRead(String id, bool isRead) async {
    await Future<void>.delayed(_mutationDelay);

    if (_consumeFailNextSave()) {
      return _jsonResponse(
        statusCode: 500,
        body: {'error': 'Simulated save failure for $id'},
      );
    }

    if (!_inMemoryReadFlags.containsKey(id)) {
      return _jsonResponse(
        statusCode: 404,
        body: {'error': 'Notice $id not found'},
      );
    }

    _inMemoryReadFlags[id] = isRead;
    await _localStorage.saveReadFlags(
      Map<String, bool>.from(_inMemoryReadFlags),
    );

    return _jsonResponse(statusCode: 200, body: {'id': id, 'is_read': isRead});
  }

  Future<ResponseBody> _handleMarkAllRead() async {
    await Future<void>.delayed(_mutationDelay);

    if (_consumeFailNextSave()) {
      return _jsonResponse(
        statusCode: 500,
        body: {'error': 'Simulated save failure on mark all read'},
      );
    }

    var updated = 0;
    for (final entry in _inMemoryReadFlags.entries.toList()) {
      if (!entry.value) {
        _inMemoryReadFlags[entry.key] = true;
        updated++;
      }
    }
    await _localStorage.saveReadFlags(
      Map<String, bool>.from(_inMemoryReadFlags),
    );

    return _jsonResponse(statusCode: 200, body: {'updated': updated});
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, dynamic> body,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
