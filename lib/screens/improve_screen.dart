import 'package:flutter/material.dart';
import '../l10n/app_language.dart';

import '../theme/app_theme.dart';

/// Evidence-based habits for reducing daytime sleepiness.
///
/// Two things this screen is careful about:
///  * It leads with the honest caveat that sleep-hygiene advice *alone* has
///    not shown clinically meaningful benefit for insomnia in trials — CBT-I
///    is the guideline first-line treatment. Presenting tips as a cure would
///    misrepresent the evidence.
///  * Every claim carries its source so it can be checked.
class ImproveScreen extends StatelessWidget {
  const ImproveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.improveTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  context.l10n.improveIntro,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: c.surface2,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: c.border),
                  ),
                  child: Text(
                    context.l10n.improveInsomniaIntro,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        _HabitCard(
          number: 1,
          title: context.l10n.improveWakeSchedule,
          body: context.l10n.improveWakeScheduleBody,
          source: context.l10n.improveAasmSource,
        ),
        _HabitCard(
          number: 2,
          title: context.l10n.improveCaffeine,
          body: context.l10n.improveCaffeineBody,
          source:
              'Gardiner C, et al. "The effect of caffeine on subsequent sleep: '
              'A systematic review and meta-analysis." Sleep Med Rev. 2023;69:101764.',
        ),
        _HabitCard(
          number: 3,
          title: context.l10n.improveMorningLight,
          body: context.l10n.improveMorningLightBody,
          source: context.l10n.improveMorningLightSource,
        ),
        _HabitCard(
          number: 4,
          title: context.l10n.improveBedForSleep,
          body: context.l10n.improveBedForSleepBody,
          source: context.l10n.improveAasmSource,
        ),
        _HabitCard(
          number: 5,
          title: context.l10n.improveShortNap,
          body: context.l10n.improveShortNapBody,
          source: 'Brooks A, Lack L. SLEEP. 2006;29(6):831-840.',
        ),
        const SizedBox(height: 16),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.psychology_outlined,
                      size: 18,
                      color: c.accentGood,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        context.l10n.improveCbtTitle,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  context.l10n.improveCbtBody,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Trauer JM, et al. "Cognitive Behavioral Therapy for Chronic '
                  'Insomnia: A Systematic Review and Meta-analysis." '
                  'Ann Intern Med. 2015;163(3):191-204.',
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.5,
                    color: c.textDim,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Text(
              context.l10n.improveDisclaimer,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}

class _HabitCard extends StatelessWidget {
  final int number;
  final String title;
  final String body;
  final String source;

  const _HabitCard({
    required this.number,
    required this.title,
    required this.body,
    required this.source,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: c.accentGood.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Text(
                      '$number',
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: c.accentGood,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(body, style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 7),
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
          ),
        ),
      ),
    );
  }
}
