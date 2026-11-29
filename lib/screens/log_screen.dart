import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_language.dart';

import '../models/sleep_symptoms.dart';
import '../services/sleep_log_service.dart';
import '../services/stats_service.dart';
import '../theme/app_theme.dart';
import '../widgets/alarm_log_list.dart';
import '../widgets/sleep_time_card.dart';

class LogScreen extends StatelessWidget {
  const LogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final log = context.watch<SleepLogService>();
    final stats = context.watch<StatsService>();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const _RecordCard(),
        const SizedBox(height: 16),
        // 今日の検知の一覧。検知画面から移した（検知画面は始める・止めるだけに）。
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: AlarmLogList(stats: stats),
          ),
        ),
        const SizedBox(height: 16),
        const SleepTimeCard(),
        const SizedBox(height: 16),
        _PatternCard(log: log),
        const SizedBox(height: 16),
        if (log.needsClinicalAttention) ...[
          const _ConsultCard(),
          const SizedBox(height: 16),
        ],
        _SymptomCard(log: log),
        const SizedBox(height: 16),
        _HistoryCard(log: log),
      ],
    );
  }
}

/// The manual "someone told me I was asleep" button. Being noticed by another
/// person is a stronger signal than a sensor hit, so it gets top billing.
class _RecordCard extends StatelessWidget {
  const _RecordCard();

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final log = context.read<SleepLogService>();

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.logDrowsiness,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              context.l10n.logDrowsinessHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: c.accentAlert,
                  foregroundColor: c.accentAlertInk,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.record_voice_over_outlined, size: 20),
                label: Text(context.l10n.logReportedAction),
                onPressed: () async {
                  await log.add(SleepEventType.pointedOut);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context)
                    ..clearSnackBars()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(context.l10n.logSaved),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ),
                    );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PatternCard extends StatelessWidget {
  final SleepLogService log;
  const _PatternCard({required this.log});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    const week = Duration(days: 7);
    const fortnight = Duration(days: 14);

    final weekUnintended = log.unintendedSince(week).length;
    final daysAffected = log.daysAffectedLast(fortnight);
    final pointedOut = log.countLast(fortnight, SleepEventType.pointedOut);
    final histogram = log.hourHistogram(const Duration(days: 30));
    final peak = _peakHour(histogram);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.logPatterns,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 14),
            _StatLine(
              label: context.l10n.logWeekEpisodes,
              value: context.l10n.logEpisodeCount(weekUnintended),
            ),
            _StatLine(
              label: context.l10n.logAffectedDays,
              value: context.l10n.logDayCount(daysAffected),
            ),
            _StatLine(
              label: context.l10n.logReportedCount,
              value: context.l10n.logEpisodeCount(pointedOut),
            ),
            if (peak != null)
              _StatLine(
                label: context.l10n.logPeakHour,
                value: context.l10n.logAroundHour(
                  TimeOfDay(hour: peak, minute: 0).format(context),
                ),
              ),
            const SizedBox(height: 14),
            Text(
              context.l10n.logHourDistribution,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),
            _HourChart(histogram: histogram, color: c.accentAlert),
          ],
        ),
      ),
    );
  }

  int? _peakHour(List<int> histogram) {
    var best = -1;
    var bestCount = 0;
    for (var h = 0; h < histogram.length; h++) {
      if (histogram[h] > bestCount) {
        bestCount = histogram[h];
        best = h;
      }
    }
    return bestCount == 0 ? null : best;
  }
}

class _StatLine extends StatelessWidget {
  final String label;
  final String value;
  const _StatLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'monospace',
              fontWeight: FontWeight.bold,
              fontSize: 13.5,
              color: c.text,
            ),
          ),
        ],
      ),
    );
  }
}

/// 24 slim bars — enough to see "always after lunch" vs "all day", which is
/// exactly the distinction worth bringing to a doctor.
class _HourChart extends StatelessWidget {
  final List<int> histogram;
  final Color color;
  const _HourChart({required this.histogram, required this.color});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final maxValue = histogram.fold<int>(0, (m, v) => v > m ? v : m);
    return Column(
      children: [
        SizedBox(
          height: 54,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var h = 0; h < 24; h++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0.7),
                    child: Container(
                      height: maxValue == 0
                          ? 2
                          : (histogram[h] / maxValue * 50).clamp(2, 50),
                      decoration: BoxDecoration(
                        color: histogram[h] == 0
                            ? c.border
                            : color.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final hour in [0, 6, 12, 18, 23])
              Text(
                context.l10n.hourOfDay(hour),
                style: TextStyle(fontSize: 10, color: c.textDim),
              ),
          ],
        ),
      ],
    );
  }
}

/// Shown only when the pattern has persisted. Says "go talk to a doctor" —
/// never "you have X".
class _ConsultCard extends StatelessWidget {
  const _ConsultCard();

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: c.accentAlert.withValues(alpha: 0.5)),
          color: c.accentAlert.withValues(alpha: 0.06),
        ),
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.local_hospital_outlined,
                  size: 18,
                  color: c.accentAlert,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    context.l10n.logConsiderCare,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              context.l10n.logConsiderCareHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: c.surface2,
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: c.border),
              ),
              child: Text(
                context.l10n.logDiagnosisDisclaimer,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SymptomCard extends StatelessWidget {
  final SleepLogService log;
  const _SymptomCard({required this.log});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final symptoms = sleepSymptoms(context.l10n);
    final checkedUrgent = symptoms.any(
      (s) => s.urgent && log.checkedSymptomIds.contains(s.id),
    );

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.logSymptoms,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              context.l10n.logSymptomsHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            for (final s in symptoms)
              _SymptomTile(
                symptom: s,
                checked: log.checkedSymptomIds.contains(s.id),
                onChanged: (v) => log.toggleSymptom(s.id, v),
              ),
            if (checkedUrgent) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: c.accentAlert.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: c.accentAlert.withValues(alpha: 0.5),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: c.accentAlert,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        context.l10n.logDrivingWarning,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: c.text,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SymptomTile extends StatelessWidget {
  final SleepSymptom symptom;
  final bool checked;
  final ValueChanged<bool> onChanged;

  const _SymptomTile({
    required this.symptom,
    required this.checked,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => onChanged(!checked),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 26,
              height: 26,
              child: Checkbox(
                value: checked,
                visualDensity: VisualDensity.compact,
                onChanged: (v) => onChanged(v ?? false),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    symptom.label,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 13.5,
                      fontWeight: symptom.urgent
                          ? FontWeight.w700
                          : FontWeight.w400,
                      color: symptom.urgent ? c.accentAlert : c.text,
                    ),
                  ),
                  if (checked) ...[
                    const SizedBox(height: 3),
                    Text(
                      symptom.detail,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(fontSize: 11.5),
                    ),
                    const SizedBox(height: 3),
                    Wrap(
                      spacing: 5,
                      runSpacing: 4,
                      children: [
                        for (final r in symptom.related)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: c.surface2,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: c.border),
                            ),
                            child: Text(
                              r,
                              style: TextStyle(
                                fontSize: 10.5,
                                color: c.textDim,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  final SleepLogService log;
  const _HistoryCard({required this.log});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final recent = log.events.take(30).toList();

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.historyTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              context.l10n.historyRetention,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            if (recent.isEmpty)
              Text(
                context.l10n.historyEmpty,
                style: Theme.of(context).textTheme.bodyMedium,
              )
            else
              for (final e in recent)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: c.border)),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        switch (e.type) {
                          SleepEventType.pointedOut =>
                            Icons.record_voice_over_outlined,
                          SleepEventType.detected => Icons.visibility_outlined,
                          SleepEventType.nap => Icons.bedtime_outlined,
                        },
                        size: 17,
                        color: e.type == SleepEventType.nap
                            ? c.accentNap
                            : c.accentAlert,
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          e.displayLabel(context.l10n),
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(fontSize: 13),
                        ),
                      ),
                      Text(
                        _fmt(e.time),
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11.5,
                          color: c.textDim,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 16),
                        visualDensity: VisualDensity.compact,
                        constraints: const BoxConstraints(),
                        padding: const EdgeInsets.only(left: 6),
                        tooltip: context.l10n.deleteEntry,
                        onPressed: () => log.remove(e),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }

  String _fmt(DateTime t) {
    two(int v) => v.toString().padLeft(2, '0');
    return '${t.month}/${t.day} ${two(t.hour)}:${two(t.minute)}';
  }
}
