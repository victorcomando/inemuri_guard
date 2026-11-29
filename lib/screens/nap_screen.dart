import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_language.dart';

import '../services/nap_timer_service.dart';
import '../services/sleep_log_service.dart';
import '../services/stats_service.dart';
import '../services/support_service.dart';
import '../theme/app_theme.dart';
import '../widgets/pomodoro_card.dart';
import '../widgets/ring_timer.dart';

/// What each nap length did in Brooks & Lack (2006) — the study that compared
/// 5 / 10 / 20 / 30-minute naps against a no-nap control in the same subjects.
/// Shown per-preset so the choice is informed rather than arbitrary.
Map<int, String> _napEvidence(AppLocalizations l10n) => {
  5: l10n.napFiveEvidence,
  10: l10n.napTenEvidence,
  20: l10n.napTwentyEvidence,
  30: l10n.napThirtyEvidence,
};

class NapScreen extends StatefulWidget {
  const NapScreen({super.key});

  @override
  State<NapScreen> createState() => _NapScreenState();
}

class _NapScreenState extends State<NapScreen> {
  NapPhase _prevPhase = NapPhase.idle;

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final nap = context.watch<NapTimerService>();
    final stats = context.read<StatsService>();
    final sleepLog = context.read<SleepLogService>();

    if (nap.phase == NapPhase.done && _prevPhase != NapPhase.done) {
      final minutes = nap.minutes;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final crossedLine = await stats.bumpNap(minutes);
        await sleepLog.add(SleepEventType.nap, note: '$minutes');
        if (context.mounted) {
          _showNapAnimalReveal(context, minutes);
        }
        if (crossedLine && context.mounted) {
          _showShortSleeperEasterEgg(context);
        }
        // Ask for a review only after the app has actually delivered value a
        // few times — asking earlier just earns one-star ratings.
        if (stats.napsAllTime == 3 || stats.napsAllTime == 12) {
          await SupportService.requestInAppReview();
        }
      });
    }
    _prevPhase = nap.phase;

    final nearEnd = nap.phase == NapPhase.running && nap.fraction <= 0.1;
    final ringColor = nearEnd ? c.accentAlert : c.accentNap;
    final evidence = _napEvidence(context.l10n);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.napPowerTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    context.l10n.napPowerHint,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: SizedBox(
                      width: 200,
                      height: 200,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(200, 200),
                            painter: RingTimerPainter(
                              fraction: nap.fraction,
                              trackColor: c.surface2,
                              progressColor: ringColor,
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                nap.formatted,
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontWeight: FontWeight.bold,
                                  fontSize: 48,
                                ),
                              ),
                              Text(
                                nap.phase == NapPhase.done
                                    ? context.l10n.napWakeTime
                                    : (nap.phase == NapPhase.running
                                          ? context.l10n.timeRemaining
                                          : context.l10n.napLength),
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  for (final m in NapTimerService.presets)
                    _NapPresetRow(
                      minutes: m,
                      evidence: evidence[m] ?? '',
                      recommended: m == NapTimerService.recommendedMinutes,
                      selected:
                          nap.minutes == m && nap.phase != NapPhase.running,
                      enabled: nap.phase != NapPhase.running,
                      onTap: () => nap.selectPreset(m),
                    ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: c.accentAlert,
                            foregroundColor: c.accentAlertInk,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: nap.phase == NapPhase.running
                              ? null
                              : () {
                                  nap.start();
                                },
                          child: Text(context.l10n.napStart),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed:
                              nap.phase == NapPhase.running ||
                                  nap.phase == NapPhase.done
                              ? () {
                                  nap.cancel();
                                }
                              : null,
                          child: Text(context.l10n.cancelAction),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const PomodoroCard(),
          const SizedBox(height: 16),
          const _EvidenceCard(),
        ],
      ),
    );
  }
}

class _NapPresetRow extends StatelessWidget {
  final int minutes;
  final String evidence;
  final bool recommended;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  const _NapPresetRow({
    required this.minutes,
    required this.evidence,
    required this.recommended,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: selected ? c.accentNap : c.surface2,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: enabled ? onTap : null,
          child: Opacity(
            opacity: enabled ? 1 : 0.5,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  SizedBox(
                    width: 46,
                    child: Text(
                      context.l10n.shortMinutes(minutes),
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: selected ? c.accentNapInk : c.text,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      evidence,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: selected
                            ? c.accentNapInk.withValues(alpha: 0.85)
                            : c.textDim,
                      ),
                    ),
                  ),
                  if (recommended) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? c.accentNapInk.withValues(alpha: 0.2)
                            : c.accentGood.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        context.l10n.recommended,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.bold,
                          color: selected ? c.accentNapInk : c.accentGood,
                        ),
                      ),
                    ),
                  ],
                  if (selected) ...[
                    const SizedBox(width: 6),
                    Icon(Icons.check, size: 18, color: c.accentNapInk),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The evidence behind the numbers above, cited so it can be checked rather
/// than taken on faith. Deliberately states the limits of each finding.
class _EvidenceCard extends StatelessWidget {
  const _EvidenceCard();

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final body = Theme.of(context).textTheme.bodyMedium;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.science_outlined, size: 18, color: c.accentGood),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    context.l10n.napResearch,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _Finding(
              title: context.l10n.napTenBestTitle,
              body: context.l10n.napTenBestBody,
              source:
                  'Brooks A, Lack L. "A Brief Afternoon Nap Following Nocturnal '
                  'Sleep Restriction: Which Nap Duration is Most Recuperative?" '
                  'SLEEP. 2006;29(6):831-840.',
            ),
            Divider(height: 26, color: c.border),
            _Finding(
              title: context.l10n.napLongTitle,
              body: context.l10n.napLongBody,
              source:
                  'Hilditch CJ, McHill AW. "Sleep inertia: current insights." '
                  'Nature and Science of Sleep. 2019;11:155-165.',
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: c.surface2,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: c.border),
              ),
              child: Text(
                context.l10n.napResearchDisclaimer,
                style: body?.copyWith(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Finding extends StatelessWidget {
  final String title;
  final String body;
  final String source;
  const _Finding({
    required this.title,
    required this.body,
    required this.source,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(body, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 6),
        Text(
          source,
          style: TextStyle(
            fontSize: 11,
            height: 1.5,
            color: c.textDim,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}

class _NapAnimal {
  final String emoji;
  final String name;
  final String comment;
  const _NapAnimal(this.emoji, this.name, this.comment);
}

Map<int, _NapAnimal> _napAnimals(AppLocalizations l10n) => {
  5: _NapAnimal('🐹', l10n.napHamster, l10n.napHamsterMessage),
  10: _NapAnimal('🐿️', l10n.napSquirrel, l10n.napSquirrelMessage),
  20: _NapAnimal('🦦', l10n.napOtter, l10n.napOtterMessage),
  30: _NapAnimal('🐨', l10n.napKoala, l10n.napKoalaMessage),
};

/// Small, non-blocking reveal after every nap — just for fun, not a feature
/// anyone depends on.
void _showNapAnimalReveal(BuildContext context, int minutes) {
  final animal =
      _napAnimals(context.l10n)[minutes] ??
      _NapAnimal(
        '😴',
        context.l10n.napGenericAnimal,
        context.l10n.napGenericMessage,
      );
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        context.l10n.napAnimalReveal(animal.emoji, animal.name, animal.comment),
      ),
      duration: const Duration(seconds: 3),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

/// A little joke, not a feature: cross 30 minutes of naps in one day and
/// クイヤ shows up. クイヤ is a running internet gag from a 『ダウンタウンの
/// ガキの使いやあらへんで！』クイズ企画 — asked "9が嫌いな動物は？"
/// (正解は「9(く)を好かん」＝スカンク)、松本人志さんが即興で「クイヤ、
/// しっぽもある」と押し通したのが元ネタ。実在しない完全な架空の動物で、
/// ネット上の「生態」もぜんぶ後付けのフェイク。ここでは「1日30分睡眠」
/// ショートスリーパー系チャレンジへの軽いツッコミ役として拝借している。
void _showShortSleeperEasterEgg(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.napEasterEggTitle),
      content: Text(context.l10n.napEasterEggBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l10n.gotIt),
        ),
      ],
    ),
  );
}
