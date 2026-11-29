import '../l10n/app_language.dart';

/// Widely-published warning signs that accompany daytime sleepiness, and the
/// conditions a clinician would consider when they appear.
///
/// ⚠️ IMPORTANT — this is deliberately NOT a screening instrument.
///
/// It is not the Epworth Sleepiness Scale, STOP-BANG, or any other validated
/// questionnaire (those are copyrighted and require licensing anyway). There
/// is no score, no cut-off, and no verdict. Each item exists so the user can
/// (a) recognise a symptom worth mentioning and (b) walk into an appointment
/// able to describe it. `related` names conditions that are *associated with*
/// the symptom in the literature — never a conclusion about this user.
class SleepSymptom {
  final String id;
  final String label;
  final String detail;

  /// Conditions a doctor may want to rule out when this symptom is present.
  final List<String> related;

  /// Symptoms that warrant prompt medical advice on their own, regardless of
  /// how many others are ticked.
  final bool urgent;

  const SleepSymptom({
    required this.id,
    required this.label,
    required this.detail,
    required this.related,
    this.urgent = false,
  });
}

List<SleepSymptom> sleepSymptoms(AppLocalizations l10n) => <SleepSymptom>[
  SleepSymptom(
    id: 'driving',
    label: l10n.symptomDriving,
    detail: l10n.symptomDrivingHint,
    related: [l10n.symptomSeekCare],
    urgent: true,
  ),
  SleepSymptom(
    id: 'snore_stop',
    label: l10n.symptomSnore,
    detail: l10n.symptomSnoreHint,
    related: [l10n.conditionSleepApnea],
  ),
  SleepSymptom(
    id: 'morning_headache',
    label: l10n.symptomMorningHeadache,
    detail: l10n.symptomMorningHeadacheHint,
    related: [l10n.conditionSleepApnea],
  ),
  SleepSymptom(
    id: 'cataplexy',
    label: l10n.symptomCataplexy,
    detail: l10n.symptomCataplexyHint,
    related: [l10n.conditionNarcolepsy],
  ),
  SleepSymptom(
    id: 'sleep_paralysis',
    label: l10n.symptomSleepParalysis,
    detail: l10n.symptomSleepParalysisHint,
    related: [l10n.conditionNarcolepsy],
  ),
  SleepSymptom(
    id: 'sleep_attack',
    label: l10n.symptomSleepAttack,
    detail: l10n.symptomSleepAttackHint,
    related: [l10n.conditionNarcolepsy, l10n.conditionHypersomnia],
  ),
  SleepSymptom(
    id: 'thirst_urine',
    label: l10n.symptomThirst,
    detail: l10n.symptomThirstHint,
    related: [l10n.conditionDiabetes],
  ),
  SleepSymptom(
    id: 'fatigue_cold',
    label: l10n.symptomFatigue,
    detail: l10n.symptomFatigueHint,
    related: [l10n.conditionHypothyroidism, l10n.conditionAnemia],
  ),
  SleepSymptom(
    id: 'restless_legs',
    label: l10n.symptomRestlessLegs,
    detail: l10n.symptomRestlessLegsHint,
    related: [l10n.conditionRestlessLegs],
  ),
];
