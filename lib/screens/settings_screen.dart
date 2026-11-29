import 'package:flutter/material.dart';
import '../l10n/app_language.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../screens/terms_gate.dart';
import '../services/alarm_service.dart';
import '../services/car_trigger.dart';
import '../services/drowsiness_detector.dart';
import '../services/notification_service.dart';
import '../services/purchase_service.dart';
import '../services/stats_service.dart';
import '../services/support_service.dart';
import '../services/torch.dart';
import '../services/voice_stop.dart';
import '../theme/app_skin.dart';
import '../theme/app_theme.dart';
import '../widgets/breathing_card.dart';
import '../widgets/hydration_card.dart';
import '../widgets/tone_row.dart';
import '../widgets/quick_setup_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<StatsService>();
    final purchases = context.watch<PurchaseService>();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _DetectionSettingsCard(stats: stats),
        const QuickSetupCard(showShortcut: true),
        _WatchBridgeCard(stats: stats),
        const SizedBox(height: 16),
        if (CarTrigger.isSupported) ...[
          const _CarStartCard(),
          const SizedBox(height: 16),
        ],
        _PremiumCard(stats: stats, purchases: purchases),
        const SizedBox(height: 16),
        _SkinCard(stats: stats, purchases: purchases),
        const SizedBox(height: 16),
        const SizedBox(height: 16),
        const HydrationCard(),
        const SizedBox(height: 16),
        _BetaCard(stats: stats),
        const SizedBox(height: 16),
        const _SupportCard(),
        const SizedBox(height: 16),
        const _AboutCard(),
      ],
    );
  }
}

/// 検知まわりの、たまに触る設定。検知画面は「始める・止める・使う場所・秒数」
/// だけにして、残りはここに寄せる（だれでも使えるように、と本人の要望）。
class _DetectionSettingsCard extends StatelessWidget {
  final StatsService stats;
  const _DetectionSettingsCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    final alarm = context.read<AlarmService>();
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.settingsDetection,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(context.l10n.settingsStartOnOpen),
              subtitle: Text(context.l10n.settingsStartOnOpenHint),
              value: stats.autoStartDetection,
              onChanged: (v) => stats.setAutoStartDetection(v),
            ),
            if (VoiceStop.isSupported)
              ListenableBuilder(
                listenable: VoiceStop.instance,
                builder: (context, _) => SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(context.l10n.voiceStopTitle),
                  subtitle: Text(
                    VoiceStop.instance.unavailable
                        ? context.l10n.voiceUnavailable
                        : context.l10n.voiceStopHint,
                  ),
                  value: stats.voiceStop,
                  onChanged: (v) async {
                    await stats.setVoiceStop(v);
                    alarm.useVoice = v;
                    if (v) await VoiceStop.instance.prepare();
                  },
                ),
              ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(context.l10n.settingsIlluminate),
              subtitle: Text(context.l10n.settingsIlluminateHint),
              value: stats.illuminateInDark,
              onChanged: (v) => stats.setIlluminateInDark(v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.l10n.settingsFlashAlarm),
              subtitle: Text(context.l10n.settingsFlashAlarmHint),
              value: stats.flashAlarm,
              onChanged: (v) async {
                await stats.setFlashAlarm(v);
                alarm.useTorch = v && stats.useBackCamera && Torch.isSupported;
              },
            ),
            const Divider(height: 24),
            ToneRow(alarm: alarm),
          ],
        ),
      ),
    );
  }
}

/// 車に乗ったら始める。起動の手間を無くすための入口を 1 か所に集める。
class _CarStartCard extends StatelessWidget {
  const _CarStartCard();

  Future<void> _pickCar(BuildContext context) async {
    final car = context.read<CarTrigger>();
    final devices = await car.bondedDevices();
    if (!context.mounted) return;
    if (devices.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.carNoPairedDevices)));
      return;
    }
    final picked = await showModalBottomSheet<({String name, String address})?>(
      context: context,
      builder: (c) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 6),
              child: Text(
                c.l10n.carChooseAudio,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            for (final d in devices)
              ListTile(
                leading: const Icon(Icons.bluetooth),
                title: Text(d.name),
                subtitle: Text(d.address),
                onTap: () => Navigator.pop(c, d),
              ),
          ],
        ),
      ),
    );
    if (picked != null) await car.setCar(picked.address, picked.name);
  }

  @override
  Widget build(BuildContext context) {
    final car = context.watch<CarTrigger>();
    final c = AppColors.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.carAutoStart,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              context.l10n.carAutoStartHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.bluetooth_audio, color: c.accentGood),
              title: Text(context.l10n.carStartBluetooth),
              subtitle: Text(
                car.btName == null
                    ? context.l10n.carSelectBluetooth
                    : context.l10n.carStartOnConnect(car.btName!),
              ),
              trailing: car.btName == null
                  ? const Icon(Icons.chevron_right)
                  : IconButton(
                      icon: const Icon(Icons.close),
                      tooltip: context.l10n.disconnect,
                      onPressed: () => car.setCar(null, null),
                    ),
              onTap: () => _pickCar(context),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(context.l10n.carDetectDriving),
              subtitle: Text(context.l10n.carDetectDrivingHint),
              value: car.startOnDrive,
              onChanged: (v) async {
                final ok = await car.setStartOnDrive(v);
                if (v && !ok && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(context.l10n.carActivityPermission)),
                  );
                }
              },
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.carOtherShortcuts,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

/// 開発中の機能。使い道が限られる・まだ実機での検証が薄いものを、
/// 一般の画面から外してここに集める。開くまで見えない。
class _BetaCard extends StatelessWidget {
  final StatsService stats;
  const _BetaCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    final detector = context.watch<DrowsinessDetector>();
    final alarm = context.read<AlarmService>();
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(22, 0, 22, 18),
        title: Text(
          context.l10n.experimentalFeatures,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Text(
          context.l10n.experimentalFeaturesHint,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12),
        ),
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(context.l10n.settingsRearCamera),
            subtitle: Text(
              context.l10n.settingsRearCameraHint(
                Torch.isSupported ? context.l10n.settingsRearFlashHint : '',
              ),
            ),
            value: stats.useBackCamera,
            onChanged: (v) async {
              await stats.setUseBackCamera(v);
              alarm.useTorch = v && stats.flashAlarm && Torch.isSupported;
              // 見張っている最中なら、カメラをその場で開き直す。
              await detector.setUseBackCamera(v);
            },
          ),
          const SizedBox(height: 10),
          const BreathingCard(),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

/// 時計連携（β）。仕組みはスマホの通知をWear OSが自動で時計へ転送する
/// もので、専用の時計アプリは不要。オフにすると通知へ
/// FLAG_LOCAL_ONLY を付けて転送を止める。
class _WatchBridgeCard extends StatelessWidget {
  final StatsService stats;
  const _WatchBridgeCard({required this.stats});

  @override
  Widget build(BuildContext context) {
    final notifications = context.read<NotificationService>();

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.watchBridgeTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              context.l10n.watchBridgeHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: stats.watchBridge,
              onChanged: (v) {
                notifications.bridgeToWatch = v;
                stats.setWatchBridge(v);
              },
              title: Text(context.l10n.watchBridgeToggle),
              subtitle: Text(context.l10n.watchBridgeToggleHint),
            ),
            OutlinedButton.icon(
              icon: const Icon(Icons.watch_outlined),
              label: Text(context.l10n.watchBridgeTest),
              onPressed: !stats.watchBridge
                  ? null
                  : () async {
                      var sent = false;
                      try {
                        sent = await notifications.testWatchNotification();
                      } catch (_) {}
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            sent
                                ? context.l10n.watchBridgeTestSent
                                : context.l10n.watchBridgeTestFailed,
                          ),
                        ),
                      );
                    },
            ),
            Text(context.l10n.watchBridgeTroubleshooting),
            const SizedBox(height: 6),
            Text(context.l10n.watchBridgeLimitations),
          ],
        ),
      ),
    );
  }
}

class _SkinCard extends StatelessWidget {
  final StatsService stats;
  final PurchaseService purchases;
  const _SkinCard({required this.stats, required this.purchases});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.themeTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              stats.isPremium
                  ? context.l10n.themeFollowsSystem
                  : context.l10n.themePremiumHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 14),
            for (final skin in AppSkin.values) ...[
              // 有料テーマは単品で売らない。押すとプレミアムの購入に進む。
              _SkinRow(
                skin: skin,
                owned: stats.ownsSkin(skin),
                selected: stats.selectedSkin == skin,
                price: skin.productId == null
                    ? null
                    : purchases.priceFor(PurchaseService.premiumId),
                busy:
                    skin.productId != null &&
                    purchases.pendingProductId == PurchaseService.premiumId,
                onSelect: () => stats.selectSkin(skin),
                onBuy: purchases.available && skin.productId != null
                    ? () => purchases.buy(PurchaseService.premiumId)
                    : null,
              ),
              if (skin != AppSkin.values.last)
                Divider(height: 18, color: c.border),
            ],
          ],
        ),
      ),
    );
  }
}

class _SkinRow extends StatelessWidget {
  final AppSkin skin;
  final bool owned;
  final bool selected;
  final String? price;
  final bool busy;
  final VoidCallback onSelect;
  final VoidCallback? onBuy;

  const _SkinRow({
    required this.skin,
    required this.owned,
    required this.selected,
    required this.price,
    required this.busy,
    required this.onSelect,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final preview = Theme.of(context).brightness == Brightness.dark
        ? skin.dark
        : skin.light;

    return Row(
      children: [
        // A live swatch of the skin's own palette, so the choice is visible
        // before buying rather than a name on a list.
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: preview.bg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: c.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _Dot(preview.accentNap),
              const SizedBox(width: 3),
              _Dot(preview.accentAlert),
              const SizedBox(width: 3),
              _Dot(preview.accentGood),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                skin.label(context.l10n),
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontSize: 14),
              ),
              Text(
                skin.description(context.l10n),
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontSize: 11.5, height: 1.35),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Fixed-width trailing slot so a long price or label can never push
        // the row past the card edge.
        SizedBox(
          width: 74,
          child: Align(
            alignment: Alignment.centerRight,
            child: busy
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : owned
                ? (selected
                      ? Icon(Icons.check_circle, color: c.accentGood, size: 22)
                      : TextButton(
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: onSelect,
                          child: Text(context.l10n.themeApply),
                        ))
                : (onBuy != null && price != null)
                ? FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: c.accentNap,
                      foregroundColor: c.accentNapInk,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      textStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onPressed: onBuy,
                    child: Text(
                      price!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                : Text(
                    context.l10n.comingSoon,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(fontSize: 11.5),
                  ),
          ),
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  const _Dot(this.color);

  @override
  Widget build(BuildContext context) => Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

/// プレミアム（買い切り 980円）。売る商品はこれ一つ。
/// 起こす機能は全部無料のまま。有料は「無くても困らないが、あると毎日
/// ちょっと良い」もの——広告なし・テーマ全部・通知の差出人フィルタ。
class _PremiumCard extends StatelessWidget {
  final StatsService stats;
  final PurchaseService purchases;
  const _PremiumCard({required this.stats, required this.purchases});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final price = purchases.priceFor(PurchaseService.premiumId);
    final busy = purchases.pendingProductId == PurchaseService.premiumId;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.premiumTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              stats.isPremium
                  ? context.l10n.premiumPurchased
                  : context.l10n.premiumHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            for (final line in [
              context.l10n.premiumNoAds,
              context.l10n.premiumAllThemes,
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      stats.isPremium
                          ? Icons.check_circle
                          : Icons.check_circle_outline,
                      size: 18,
                      color: stats.isPremium ? c.accentGood : c.textDim,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        line,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 10),
            if (stats.isPremium)
              (stats.premium
                  ? const SizedBox.shrink()
                  : Text(
                      // 旧「広告除去」「テーマ」を買った人。追加の支払いは無い。
                      context.l10n.premiumLegacy,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                    ))
            else if (busy)
              const Center(child: CircularProgressIndicator())
            else if (purchases.available && price != null)
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: c.accentAlert,
                    foregroundColor: c.accentAlertInk,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () => purchases.buy(PurchaseService.premiumId),
                  child: Text(context.l10n.premiumBuy(price)),
                ),
              )
            else
              Text(
                // ストアに繋がっているのに値段が無い＝Play Console 側で
                // premium がまだ有効になっていない。接続失敗と混ぜない。
                purchases.storeReady
                    ? context.l10n.premiumUnavailable
                    : context.l10n.premiumStoreUnavailable,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: purchases.restore,
                child: Text(context.l10n.premiumRestore),
              ),
            ),
            if (purchases.lastError != null)
              Text(
                context.l10n.premiumPurchaseFailed(purchases.lastError!),
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: c.accentAlert),
              ),
          ],
        ),
      ),
    );
  }
}

class _SupportCard extends StatelessWidget {
  const _SupportCard();

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.supportTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(
              context.l10n.supportHint,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            _ActionTile(
              icon: Icons.star_outline,
              color: c.accentNap,
              label: context.l10n.supportReview,
              subtitle: context.l10n.supportReviewHint,
              onTap: SupportService.openStoreListing,
            ),
            _ActionTile(
              icon: Icons.share_outlined,
              color: c.accentGood,
              label: context.l10n.supportShare,
              subtitle: context.l10n.supportShareHint,
              onTap: SupportService.shareApp,
            ),
            _ActionTile(
              icon: Icons.alternate_email,
              color: c.text,
              label: context.l10n.supportPost,
              subtitle: context.l10n.supportPostHint,
              onTap: SupportService.shareOnX,
            ),
            _ActionTile(
              icon: Icons.coffee_outlined,
              color: c.accentAlert,
              label: context.l10n.supportCoffee,
              subtitle: context.l10n.supportCoffeeHint,
              onTap: SupportService.openBuyMeACoffee,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color),
      title: Text(
        label,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 14),
      ),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }
}

/// 🛠 開発者モードの合言葉。動作確認と画面撮影のためのもの。
/// なまえがお（同じ開発者の別アプリ）と同じ仕組みで揃えてある。
/// 開発者モードの合言葉。公開リポジトリに書かないので、ビルド時に
/// `--dart-define=DEV_PASSPHRASE=...` で渡す。無ければ開発者モードは開かない。
const String _kDevPassphrase = String.fromEnvironment('DEV_PASSPHRASE');

class _AboutCard extends StatelessWidget {
  const _AboutCard();

  Future<void> _askDevPassword(BuildContext context) async {
    final ctrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(context.l10n.developerMode),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          obscureText: true,
          decoration: InputDecoration(
            labelText: context.l10n.developerPassphrase,
          ),
          onSubmitted: (_) => Navigator.pop(c, true),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(context.l10n.cancelAction),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(context.l10n.enableAction),
          ),
        ],
      ),
    );
    final input = ctrl.text.trim();
    ctrl.dispose();
    if (ok != true || !context.mounted) return;
    if (_kDevPassphrase.isEmpty || input != _kDevPassphrase) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.developerPassphraseWrong)),
      );
      return;
    }
    // ⚠️ 動作確認・スクショ撮影中に広告が挟まらないようにするためだけの
    //    フラグ。課金の代わりにはならない（購入フローとは別経路）。
    await context.read<StatsService>().setAdsRemoved(true);
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.developerEnabled)));
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ⚠️ 一般ユーザーの目に触れない場所に置く。見出しの長押しで開く
            //    （なまえがおはボタン露出だが、こちらはボタン数を増やしたく
            //    ないので長押しにした）。
            GestureDetector(
              onLongPress: () => _askDevPassword(context),
              child: Text(
                context.l10n.aboutTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.aboutBody,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            // 車載機器と同じ水準の免責。用途としては残すが、責任の所在は
            // 運転者にあることを、ここと背面カメラの説明の両方で言う。
            Text(
              context.l10n.aboutDrivingTitle,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(
              context.l10n.aboutDrivingBody,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 4,
              children: [
                TextButton(
                  onPressed: () => launchUrl(
                    Uri.parse(TermsGate.termsUrlFor(context.l10n.localeName)),
                    mode: LaunchMode.externalApplication,
                  ),
                  child: Text(context.l10n.termsLink),
                ),
                TextButton(
                  onPressed: () => launchUrl(
                    Uri.parse(TermsGate.privacyUrlFor(context.l10n.localeName)),
                    mode: LaunchMode.externalApplication,
                  ),
                  child: Text(context.l10n.privacyLink),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
