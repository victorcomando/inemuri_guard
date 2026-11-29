import 'dart:async';
import '../l10n/app_language.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// 背面でも瞼を見続けるための native 実装への窓口。
///
/// Flutter の camera プラグインは CameraX を Activity のライフサイクルに
/// 縛るため、画面を離れるとカメラを手放す。native 側（[EyeService]）は
/// Camera2 を Service が持つので、その縛りから外れる。
///
/// ここが返すのは「顔が居るか」と「左右それぞれの目の開き具合」だけ。
/// しきい値も PERCLOS も Dart 側（DrowsinessDetector）に置いたままにしてある。
/// 同じ判断を二か所に書くと、必ず片方だけ直して食い違うため。
class NativeEye {
  NativeEye._();

  static const _method = MethodChannel('inemuri/eye');
  static const _events = EventChannel('inemuri/eye_events');

  static StreamSubscription? _sub;
  static bool _running = false;
  static bool get isRunning => _running;

  /// native 経路が使えるか。Android 以外では常に false。
  static bool get isSupported =>
      defaultTargetPlatform == TargetPlatform.android;

  /// カメラを受け取る（背面に入る直前に呼ぶ）。
  /// サービス自体は [start] で前面にいるうちに前景化してある。
  /// Android 14 は camera 型の前景サービスを背面から**開始**できないので、
  /// 開始と取得を分けてある。ここを一つにすると SecurityException で落ちる。
  static Future<void> acquire({bool useBackCamera = false}) async {
    if (!isSupported || !_running) return;
    try {
      await _method.invokeMethod('acquire', {'back': useBackCamera});
    } catch (e) {
      debugPrint('NativeEye could not acquire: $e');
    }
  }

  /// 前面に戻るのでカメラを手放す。Flutter 側がプレビューに使う。
  static Future<void> release() async {
    if (!isSupported || !_running) return;
    try {
      await _method.invokeMethod('release', {'back': false});
    } catch (e) {
      debugPrint('NativeEye could not release: $e');
    }
  }

  /// 目の開き具合が届くたびに呼ばれる。
  /// [face] が false のときは顔が映っていない（離席と睡眠は区別できないので、
  /// 呼び出し側で鳴らさない判断をすること）。
  /// [onReading] は瞼の値が要る側だけ渡す。
  static Future<void> start({
    String? notificationText,
    bool useBackCamera = false,
    void Function(bool face, double? left, double? right)? onReading,
    void Function(double pitch, double yaw, double roll)? onPose,
    void Function(String message)? onFailed,
  }) async {
    if (!isSupported) return;
    if (_running) {
      if (onReading != null) _attach(onReading, onPose, onFailed);
      return;
    }
    try {
      if (onReading != null) _attach(onReading, onPose, onFailed);
      await _method.invokeMethod('start', {
        'text': notificationText ?? AppLanguage.current.running,
        'back': useBackCamera,
      });
      _running = true;
    } catch (e) {
      // 権限が無い・前面にいない等。前面にいる間は Flutter 側のカメラで
      // 動くので、ここで落とさない。
      debugPrint('NativeEye could not start: $e');
      await stop();
    }
  }

  static void _attach(
    void Function(bool face, double? left, double? right) onReading,
    void Function(double pitch, double yaw, double roll)? onPose,
    void Function(String message)? onFailed,
  ) {
    _sub?.cancel();
    _sub = _events.receiveBroadcastStream().listen(
      (e) {
        if (e is! Map) return;
        // 見張れなくなった知らせ。黙って止まるより、止まったと言うほうがよい。
        final failure = e['error'];
        if (failure is String) {
          _running = false;
          onFailed?.call(failure);
          return;
        }
        onReading(
          e['face'] == true,
          (e['left'] as num?)?.toDouble(),
          (e['right'] as num?)?.toDouble(),
        );
        // 頭の角度。顔があるときだけ付いてくる。
        final px = e['pitch'], py = e['yaw'], pz = e['roll'];
        if (onPose != null && px is num && py is num && pz is num) {
          onPose(px.toDouble(), py.toDouble(), pz.toDouble());
        }
      },
      onError: (Object err) {
        onFailed?.call(AppLanguage.current.cameraStreamStopped);
      },
    );
  }

  static Future<void> stop() async {
    await _sub?.cancel();
    _sub = null;
    if (!isSupported) {
      _running = false;
      return;
    }
    try {
      await _method.invokeMethod('stop');
    } catch (e) {
      debugPrint('NativeEye could not stop: $e');
    }
    _running = false;
  }

  static Future<void> startBreathing(String notificationText) async {
    if (!isSupported) return;
    try {
      await _method.invokeMethod('startBreathing', {'text': notificationText});
    } catch (e) {
      debugPrint('Could not start background microphone monitoring: $e');
    }
  }

  static Future<void> stopBreathing() async {
    if (!isSupported) return;
    try {
      await _method.invokeMethod('stopBreathing');
    } catch (e) {
      debugPrint('Could not stop background microphone monitoring: $e');
    }
  }
}
