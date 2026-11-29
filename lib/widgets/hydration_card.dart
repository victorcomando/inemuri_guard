import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_language.dart';

import '../services/hydration_service.dart';
import '../theme/app_theme.dart';

/// 水分補給のリマインダー設定。設定タブ。
///
/// 仮眠タブではなく設定にあるのは、これが常設のリマインダーであって
/// セッション型のタイマーではないから。
class HydrationCard extends StatelessWidget {
  const HydrationCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final h = context.watch<HydrationService>();
    final next = h.nextAt;

    String nextText() {
      if (!h.enabled) return '';
      if (next == null) return context.l10n.hydrationInvalidHours;
      final sameDay = DateUtils.isSameDay(next, DateTime.now());
      return context.l10n.hydrationNext(
        TimeOfDay.fromDateTime(next).format(context),
        sameDay ? '' : context.l10n.hydrationTomorrow,
      );
    }

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.hydration,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              context.l10n.hydrationHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: h.enabled,
              onChanged: (v) => h.setEnabled(v),
              title: Text(context.l10n.hydrationToggle),
              subtitle: Text(
                nextText(),
                style: TextStyle(fontSize: 12, color: c.textDim),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.intervalLabel,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<int>(
                segments: [
                  for (final m in HydrationService.intervals)
                    ButtonSegment(
                      value: m,
                      label: Text(context.l10n.shortMinutes(m)),
                    ),
                ],
                selected: {h.intervalMinutes},
                showSelectedIcon: false,
                onSelectionChanged: h.enabled
                    ? (s) => h.setInterval(s.first)
                    : null,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              context.l10n.hydrationHours,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: _HourDropdown(
                    value: h.fromHour,
                    enabled: h.enabled,
                    onChanged: (v) => h.setHours(from: v),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text('〜'),
                ),
                Expanded(
                  child: _HourDropdown(
                    value: h.toHour,
                    enabled: h.enabled,
                    onChanged: (v) => h.setHours(to: v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              context.l10n.hydrationTimingHint,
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

class _HourDropdown extends StatelessWidget {
  final int value;
  final bool enabled;
  final ValueChanged<int> onChanged;
  const _HourDropdown({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      initialValue: value,
      isExpanded: true,
      decoration: const InputDecoration(
        isDense: true,
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      items: [
        for (var hr = 0; hr < 24; hr++)
          DropdownMenuItem(value: hr, child: Text(context.l10n.hourOfDay(hr))),
      ],
      onChanged: enabled ? (v) => v == null ? null : onChanged(v) : null,
    );
  }
}
