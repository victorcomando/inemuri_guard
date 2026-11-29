import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vibration/vibration.dart';
import '../l10n/app_language.dart';

import '../services/alarm_service.dart';
import '../services/pomodoro_service.dart';
import '../theme/app_theme.dart';
import 'range_slider_row.dart';
import 'ring_timer.dart';

/// ポモドーロのカード。仮眠タブの2枚目。
///
/// 区間の終わりは**静かに**知らせる。ここは作業の区切りであって、
/// 居眠りを叩き起こす場面ではない。[AlarmService.start] は使わず、
/// 一度だけの音（マナーモードを尊重）＋短い振動＋スナックバー。
/// 背面にいたときは [PomodoroService] が予約した通知が合図になる。
class PomodoroCard extends StatefulWidget {
  const PomodoroCard({super.key});

  @override
  State<PomodoroCard> createState() => _PomodoroCardState();
}

class _PomodoroCardState extends State<PomodoroCard> {
  late final PomodoroService _pomo;

  @override
  void initState() {
    super.initState();
    _pomo = context.read<PomodoroService>();
    _pomo.onPhaseEnd = _phaseEnded;
  }

  @override
  void dispose() {
    if (_pomo.onPhaseEnd == _phaseEnded) _pomo.onPhaseEnd = null;
    super.dispose();
  }

  Future<void> _phaseEnded(PomoPhase finished) async {
    if (!mounted) return;
    final alarm = context.read<AlarmService>();
    // preview はメディア音量で1回鳴らすだけ。アラーム経路は使わない。
    await alarm.preview();
    if (await Vibration.hasVibrator()) {
      await Vibration.vibrate(pattern: [0, 300, 150, 300]);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          finished == PomoPhase.work
              ? context.l10n.pomodoroWorkEndedMessage
              : context.l10n.pomodoroBreakEndedMessage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final pomo = context.watch<PomodoroService>();
    final work = pomo.phase == PomoPhase.work || pomo.phase == PomoPhase.idle;
    final ringColor = work ? c.accentAlert : c.accentNap;

    final String phaseLabel = switch (pomo.phase) {
      PomoPhase.idle => context.l10n.pomodoroIdle,
      PomoPhase.work =>
        pomo.isPaused
            ? context.l10n.pomodoroPaused
            : context.l10n.pomodoroWorking,
      PomoPhase.breakTime =>
        pomo.isPaused
            ? context.l10n.pomodoroPaused
            : context.l10n.pomodoroOnBreak,
      PomoPhase.workDone => context.l10n.pomodoroWorkDone,
      PomoPhase.breakDone => context.l10n.pomodoroBreakDone,
    };

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.pomodoro,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              context.l10n.pomodoroHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            Center(
              child: SizedBox(
                width: 160,
                height: 160,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(
                      painter: RingTimerPainter(
                        fraction: pomo.fraction,
                        trackColor: c.surface2,
                        progressColor: ringColor,
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          pomo.formatted,
                          style: Theme.of(context).textTheme.displaySmall
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                        ),
                        if (pomo.round > 0)
                          Text(
                            context.l10n.pomodoroRound(pomo.round),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                phaseLabel,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: c.accentAlert,
                      foregroundColor: c.accentAlertInk,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: (pomo.isRunning || pomo.isPaused)
                        ? null
                        : () => pomo.start(),
                    child: Text(context.l10n.startAction),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: pomo.isRunning
                        ? () => pomo.pause()
                        : (pomo.isPaused ? () => pomo.resume() : null),
                    child: Text(
                      pomo.isPaused
                          ? context.l10n.resumeAction
                          : context.l10n.pauseAction,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: pomo.phase == PomoPhase.idle
                        ? null
                        : () => pomo.reset(),
                    child: Text(context.l10n.resetAction),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            RangeSliderRow(
              title: context.l10n.pomodoroWork,
              value: pomo.workMinutes,
              min: PomodoroService.minWork,
              max: PomodoroService.maxWork,
              step: 5,
              unit: context.l10n.minuteUnit,
              minLabel: context.l10n.shorter,
              maxLabel: context.l10n.longer,
              color: c.accentAlert,
              onChanged: (v) => pomo.setWorkMinutes(v),
            ),
            const SizedBox(height: 8),
            RangeSliderRow(
              title: context.l10n.pomodoroBreak,
              value: pomo.breakMinutes,
              min: PomodoroService.minBreak,
              max: PomodoroService.maxBreak,
              unit: context.l10n.minuteUnit,
              minLabel: context.l10n.shorter,
              maxLabel: context.l10n.longer,
              color: c.accentNap,
              onChanged: (v) => pomo.setBreakMinutes(v),
            ),
            const SizedBox(height: 10),
            Text(
              context.l10n.pomodoroNotificationHint,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontSize: 12, color: c.textDim),
            ),
          ],
        ),
      ),
    );
  }
}
