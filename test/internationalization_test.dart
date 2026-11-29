// Modified by victorcomando: cover Portuguese and language changes without losing setup.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:inemuri_guard/l10n/app_language.dart';
import 'package:inemuri_guard/screens/detect_screen.dart';
import 'package:inemuri_guard/screens/improve_screen.dart';
import 'package:inemuri_guard/screens/log_screen.dart';
import 'package:inemuri_guard/screens/nap_screen.dart';
import 'package:inemuri_guard/screens/settings_screen.dart';
import 'package:inemuri_guard/screens/terms_gate.dart';
import 'package:inemuri_guard/services/alarm_service.dart';
import 'package:inemuri_guard/services/alert_coordinator.dart';
import 'package:inemuri_guard/services/breathing_detector.dart';
import 'package:inemuri_guard/services/car_trigger.dart';
import 'package:inemuri_guard/services/device_readiness.dart';
import 'package:inemuri_guard/services/drowsiness_detector.dart';
import 'package:inemuri_guard/services/hydration_service.dart';
import 'package:inemuri_guard/services/nap_timer_service.dart';
import 'package:inemuri_guard/services/notification_service.dart';
import 'package:inemuri_guard/services/pomodoro_service.dart';
import 'package:inemuri_guard/services/purchase_service.dart';
import 'package:inemuri_guard/services/sleep_log_service.dart';
import 'package:inemuri_guard/services/sleep_time_log_service.dart';
import 'package:inemuri_guard/services/stats_service.dart';
import 'package:inemuri_guard/widgets/first_use_card.dart';
import 'package:inemuri_guard/widgets/sensitivity_control.dart';
import 'package:inemuri_guard/widgets/wake_up_overlay.dart';

import 'fake_scheduler.dart';

class _Detector extends DrowsinessDetector {
  @override
  Future<void> start() async {
    state = DetectorState.watching;
    inputStalled = false;
    noteFaceSeen();
    ingestEyes(1, 1);
    ingestPose(0, 0, 0);
    notifyListeners();
  }

  @override
  Future<void> stop() async {
    state = DetectorState.idle;
    notifyListeners();
  }
}

class _Alarm extends ChangeNotifier implements AlarmService {
  int previews = 0;
  @override
  AlarmTone tone = AlarmTone.chime;
  @override
  bool useTorch = false;
  @override
  Future<void> preview() async => previews++;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget localized(Widget home, {double textScale = 1}) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  localeListResolutionCallback: (locales, _) =>
      AppLanguage.resolve(locales ?? []),
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(
      context,
    ).copyWith(textScaler: TextScaler.linear(textScale)),
    child: child!,
  ),
  home: home,
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test(
    'locale resolution honors supported device preferences and fallback',
    () {
      expect(
        AppLanguage.resolve([const Locale('ja', 'JP')]),
        const Locale('ja'),
      );
      expect(
        AppLanguage.resolve([const Locale('en', 'GB'), const Locale('ja')]),
        const Locale('en'),
      );
      expect(
        AppLanguage.resolve([const Locale('fr'), const Locale('ja')]),
        const Locale('ja'),
      );
      expect(AppLanguage.resolve([const Locale('fr')]), const Locale('en'));
      expect(AppLanguage.resolve([]), const Locale('en'));
      expect(
        AppLanguage.resolve([const Locale('pt', 'BR')]),
        const Locale('pt'),
      );
      expect(
        AppLanguage.resolve([const Locale('pt', 'PT')]),
        const Locale('pt'),
      );
      expect(
        AppLanguage.resolve([const Locale('es'), const Locale('pt', 'BR')]),
        const Locale('pt'),
      );
      expect(
        AppLanguage.resolve([const Locale('en'), const Locale('pt', 'BR')]),
        const Locale('en'),
      );
      expect(
        AppLanguage.resolve([const Locale('pt', 'BR'), const Locale('ja')]),
        const Locale('pt'),
      );
    },
  );

  for (final code in ['ja', 'en', 'pt']) {
    testWidgets('$code terms are readable and agreement remains explicit', (
      tester,
    ) async {
      tester.binding.platformDispatcher.localesTestValue = [Locale(code)];
      var accepted = false;
      await tester.binding.setSurfaceSize(const Size(320, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        localized(TermsGate(onAccept: () => accepted = true), textScale: 1.5),
      );
      await tester.pumpAndSettle();
      expect(accepted, false);
      await tester.tap(find.text(AppLanguage.current.agreeStart));
      expect(accepted, true);
      expect(tester.takeException(), isNull);
    });
  }

  for (final code in ['en', 'pt']) {
    testWidgets('$code secondary tabs render in the selected language', (
      tester,
    ) async {
      tester.binding.platformDispatcher.localesTestValue = [Locale(code)];
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final scheduler = FakeScheduler();
      final stats = StatsService();
      await stats.bumpAlarm('目の開閉');

      for (final (screen, expected) in [
        (
          const SettingsScreen(),
          code == 'pt' ? 'Configurações de detecção' : 'Detection settings',
        ),
        (
          const NapScreen(),
          code == 'pt' ? 'Timer de cochilo rápido' : 'Power nap timer',
        ),
        (
          const LogScreen(),
          code == 'pt' ? 'Movimento das pálpebras' : 'Eyelid movement',
        ),
        (
          const ImproveScreen(),
          code == 'pt'
              ? 'Reduzir a sonolência durante o dia'
              : 'Reduce daytime sleepiness',
        ),
      ]) {
        await tester.pumpWidget(
          KeyedSubtree(
            key: ValueKey(screen.runtimeType),
            child: MultiProvider(
              providers: [
                ChangeNotifierProvider.value(value: stats),
                Provider(create: (_) => NotificationService()),
                ChangeNotifierProvider<AlarmService>(create: (_) => _Alarm()),
                ChangeNotifierProvider<DrowsinessDetector>(
                  create: (_) => _Detector(),
                ),
                ChangeNotifierProvider(create: (_) => DeviceReadiness()),
                ChangeNotifierProvider(create: (_) => CarTrigger()),
                ChangeNotifierProvider(create: (_) => PurchaseService(stats)),
                ChangeNotifierProvider(create: (_) => BreathingDetector()),
                ChangeNotifierProvider(
                  create: (_) => HydrationService(scheduler),
                ),
                ChangeNotifierProvider(create: (_) => NapTimerService()),
                ChangeNotifierProvider(
                  create: (_) => PomodoroService(scheduler),
                ),
                ChangeNotifierProvider(create: (_) => SleepLogService()),
                ChangeNotifierProvider(create: (_) => SleepTimeLogService()),
              ],
              child: localized(Scaffold(body: screen)),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text(expected), findsOneWidget);
        if (screen is SettingsScreen) {
          final l10n = AppLanguage.current;
          final beta = find.text(l10n.experimentalFeatures);
          await tester.scrollUntilVisible(beta, 300);
          await tester.tap(beta);
          await tester.pumpAndSettle();
          final microphone = code == 'pt'
              ? 'Iniciar detecção por microfone'
              : 'Start microphone detection';
          await tester.scrollUntilVisible(find.text(microphone), 200);
          expect(find.text(microphone), findsOneWidget);
        }
        final japanese = RegExp(r'[\u3040-\u30ff\u3400-\u9fff]');
        final labels = tester.widgetList<Text>(find.byType(Text));
        expect(
          labels.map((label) => label.data ?? '').where(japanese.hasMatch),
          isEmpty,
        );
      }
    });

    testWidgets('$code first use, sound check, input recovery and stop', (
      tester,
    ) async {
      tester.binding.platformDispatcher.localesTestValue = [Locale(code)];
      final l = AppLanguage.current;
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            DeviceReadiness.channel,
            (_) async => {'alarmVolume': 4, 'notifications': true},
          );
      final stats = StatsService();
      await stats.load();
      final detector = _Detector();
      final alarm = _Alarm();
      final breathing = BreathingDetector();
      final nap = NapTimerService();
      final device = DeviceReadiness();
      final alerts = AlertCoordinator(
        detector: detector,
        breathing: breathing,
        nap: nap,
        applyAlarm: (_) async {},
      );
      final boundary = GlobalKey();
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: stats),
            ChangeNotifierProvider<DrowsinessDetector>.value(value: detector),
            ChangeNotifierProvider<AlarmService>.value(value: alarm),
            ChangeNotifierProvider.value(value: breathing),
            ChangeNotifierProvider.value(value: alerts),
            ChangeNotifierProvider.value(value: device),
          ],
          child: RepaintBoundary(
            key: boundary,
            child: localized(
              const Scaffold(body: SafeArea(child: DetectScreen())),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(detector.state, DetectorState.idle);
      expect(
        tester
            .widget<OutlinedButton>(
              find.widgetWithText(OutlinedButton, l.checkSound),
            )
            .onPressed,
        isNull,
      );
      await tester.drag(find.byType(ListView), const Offset(0, 3000));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byKey(const Key('watch-toggle')),
        200,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.startMonitoring));
      await tester.pumpAndSettle();
      expect(find.text(l.stopMonitoring), findsOneWidget);
      // 一覧が長いと先頭のカードは描画範囲の外に出るので、先頭へ戻す。
      await tester.drag(find.byType(ListView), const Offset(0, 3000));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(l.checkSound));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.checkSound));
      await tester.pumpAndSettle();
      expect(alarm.previews, 1);
      expect(stats.setupCompleted, false);
      await tester.tap(find.text(l.setupComplete));
      await tester.pumpAndSettle();
      expect(stats.setupCompleted, true);
      expect(find.text(l.setupTitle), findsNothing);
      detector.inputStalled = true;
      detector.notifyListeners();
      await tester.pumpAndSettle();
      expect(find.text(l.cameraInputStopped), findsOneWidget);
      await tester.ensureVisible(find.text(l.reconnectCamera));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l.reconnectCamera));
      await tester.pumpAndSettle();
      expect(detector.inputStalled, false);
      await tester.drag(find.byType(ListView), const Offset(0, 3000));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byKey(const Key('watch-toggle')),
        200,
      );
      await tester.pumpAndSettle();
      await tester.runAsync(() async {
        final render =
            boundary.currentContext!.findRenderObject()
                as RenderRepaintBoundary;
        final image = await render.toImage(pixelRatio: 1);
        final data = await image.toByteData(format: ui.ImageByteFormat.png);
        await File(
          'build/$code-monitor-preview.png',
        ).writeAsBytes(data!.buffer.asUint8List());
        image.dispose();
      });
      await tester.tap(find.text(l.stopMonitoring));
      await tester.pumpAndSettle();
      expect(detector.state, DetectorState.idle);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      alerts.dispose();
      breathing.dispose();
      nap.dispose();
      device.dispose();
    });
  }

  test('legacy and new sleep notes follow the language at display time', () {
    final pt = lookupAppLocalizations(const Locale('pt'));
    final en = lookupAppLocalizations(const Locale('en'));
    for (final note in ['10分', '10']) {
      final entry = SleepEvent(
        time: DateTime(2026, 11, 29),
        type: SleepEventType.nap,
        note: note,
      );
      expect(entry.displayLabel(pt), 'Cochilo planejado · 10 min');
      expect(entry.displayLabel(en), 'Planned nap · 10 min');
      expect(entry.note, note);
    }
    for (final note in ['姿勢の傾き', 'posture']) {
      final entry = SleepEvent(
        time: DateTime(2026, 11, 29),
        type: SleepEventType.detected,
        note: note,
      );
      expect(
        entry.displayLabel(pt),
        'Detectado pelo app · Inclinação da cabeça',
      );
      expect(entry.displayLabel(en), 'Detected by the app · Head tilt');
    }
  });

  testWidgets('system language change retains first-use progress', (
    tester,
  ) async {
    final detector = _Detector();
    final stats = StatsService();
    final alarm = _Alarm();
    await stats.load();
    await detector.start();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: stats),
          ChangeNotifierProvider<DrowsinessDetector>.value(value: detector),
          ChangeNotifierProvider<AlarmService>.value(value: alarm),
        ],
        child: localized(
          const Scaffold(body: SingleChildScrollView(child: FirstUseCard())),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('音を確認する'));
    await tester.pumpAndSettle();
    tester.binding.platformDispatcher.localesTestValue = const [Locale('en')];
    await tester.pumpAndSettle();
    expect(find.text('I heard it — finish setup'), findsOneWidget);
    expect(detector.state, DetectorState.watching);
    tester.binding.platformDispatcher.localesTestValue = const [
      Locale('pt', 'BR'),
    ];
    await tester.pumpAndSettle();
    expect(find.text('Ouvi o som — concluir'), findsOneWidget);
    expect(detector.state, DetectorState.watching);
    await tester.tap(find.text('Ouvi o som — concluir'));
    await tester.pumpAndSettle();
    expect(stats.setupCompleted, true);
    expect(alarm.previews, 1);
  });

  testWidgets(
    'English alert and custom sensitivity fit narrow large-text screens',
    (tester) async {
      tester.binding.platformDispatcher.localesTestValue = const [Locale('en')];
      await tester.binding.setSurfaceSize(const Size(320, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      var stopped = false;
      await tester.pumpWidget(
        localized(
          Scaffold(
            body: WakeUpOverlay(
              active: true,
              message: 'Wake up! Open your eyes',
              onWake: () => stopped = true,
            ),
          ),
          textScale: 2,
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('I’m awake — stop'));
      expect(stopped, true);
      expect(tester.takeException(), isNull);
      final stats = StatsService();
      await stats.load();
      await stats.setSensitivity(DetectionSensitivity.custom);
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: stats),
            ChangeNotifierProvider<DrowsinessDetector>(
              create: (_) => _Detector(),
            ),
          ],
          child: localized(
            const Scaffold(
              body: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: SensitivityControl(),
                ),
              ),
            ),
            textScale: 2,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('seconds of closed eyes'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  test('alarm action follows the language without changing its identifier', () {
    final binding = TestWidgetsFlutterBinding.ensureInitialized();
    final notifications = NotificationService();
    expect(
      notifications.alarmNotificationDetails().actions!.single.title,
      '止める',
    );
    binding.platformDispatcher.localesTestValue = const [Locale('en')];
    final action = notifications.alarmNotificationDetails().actions!.single;
    expect(action.title, 'Stop');
    expect(action.id, NotificationService.stopActionId);
    binding.platformDispatcher.localesTestValue = const [Locale('pt', 'BR')];
    final portuguese = notifications.alarmNotificationDetails().actions!.single;
    expect(portuguese.title, 'Parar');
    expect(portuguese.id, NotificationService.stopActionId);
  });
}
