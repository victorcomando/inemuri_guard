import 'package:flutter/material.dart';
import '../l10n/app_language.dart';

import '../services/alarm_service.dart';

/// アラーム音の種類。設定の「検知の設定」に置く。
class ToneRow extends StatelessWidget {
  final AlarmService alarm;
  const ToneRow({super.key, required this.alarm});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.alarmTone,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Row(
          children: [
            Expanded(
              child: DropdownButton<AlarmTone>(
                isExpanded: true,
                value: alarm.tone,
                underline: const SizedBox(),
                items: [
                  for (final tone in AlarmTone.values)
                    DropdownMenuItem(
                      value: tone,
                      child: Text(tone.label(context.l10n)),
                    ),
                ],
                onChanged: (tone) {
                  if (tone != null) alarm.setTone(tone);
                },
              ),
            ),
            IconButton(
              tooltip: context.l10n.alarmTonePreview,
              icon: const Icon(Icons.play_circle_outline),
              onPressed: alarm.preview,
            ),
          ],
        ),
      ],
    );
  }
}
