// Modified by victorcomando: generated for the Portuguese localization fork.
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('pt'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Drowsiness Guard'**
  String get appName;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick setup'**
  String get setupTitle;

  /// No description provided for @setupReady.
  ///
  /// In en, this message translates to:
  /// **'Your face and eyes are visible. Now check the sound.'**
  String get setupReady;

  /// No description provided for @setupSteps.
  ///
  /// In en, this message translates to:
  /// **'1. Tap “Start monitoring” below and allow the camera.\n2. Position your phone so your face and eyes are visible.\n3. Check the sound.'**
  String get setupSteps;

  /// No description provided for @soundOutputFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not play the sound. Check the volume and audio output.'**
  String get soundOutputFailed;

  /// No description provided for @checkSound.
  ///
  /// In en, this message translates to:
  /// **'Check the sound'**
  String get checkSound;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get saveFailed;

  /// No description provided for @setupComplete.
  ///
  /// In en, this message translates to:
  /// **'I heard it — finish setup'**
  String get setupComplete;

  /// No description provided for @dismissForNow.
  ///
  /// In en, this message translates to:
  /// **'Dismiss for now'**
  String get dismissForNow;

  /// No description provided for @setupHint.
  ///
  /// In en, this message translates to:
  /// **'Next time, you can start with your saved settings. You can set up notifications and watch alerts later in Settings.'**
  String get setupHint;

  /// No description provided for @cameraRecoveryHint.
  ///
  /// In en, this message translates to:
  /// **'Tap “Reconnect camera” below. Close any other app that is using the camera.'**
  String get cameraRecoveryHint;

  /// No description provided for @faceRecoveryHint.
  ///
  /// In en, this message translates to:
  /// **'Keep only your face in view and improve the lighting. Restart monitoring when a different person uses the app.'**
  String get faceRecoveryHint;

  /// No description provided for @eyeRecoveryHint.
  ///
  /// In en, this message translates to:
  /// **'Adjust your angle or reflections on glasses. Closed eyes cannot be detected while your eyes are unreadable.'**
  String get eyeRecoveryHint;

  /// No description provided for @micListening.
  ///
  /// In en, this message translates to:
  /// **'Microphone active (breathing sound detection)'**
  String get micListening;

  /// No description provided for @micStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting microphone'**
  String get micStarting;

  /// No description provided for @micStopped.
  ///
  /// In en, this message translates to:
  /// **'Microphone input stopped'**
  String get micStopped;

  /// No description provided for @micPermission.
  ///
  /// In en, this message translates to:
  /// **'Check microphone permission'**
  String get micPermission;

  /// No description provided for @deviceSettingsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change this setting. Open your device settings to change it.'**
  String get deviceSettingsFailed;

  /// No description provided for @beforeUsing.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get beforeUsing;

  /// No description provided for @volumeZero.
  ///
  /// In en, this message translates to:
  /// **'Alarm volume is zero. Turn it up, then tap “Test sound”.'**
  String get volumeZero;

  /// No description provided for @openVolume.
  ///
  /// In en, this message translates to:
  /// **'Open volume settings'**
  String get openVolume;

  /// No description provided for @notificationHint.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications to stop an alarm without reopening the app.'**
  String get notificationHint;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get enableNotifications;

  /// No description provided for @shortcutHint.
  ///
  /// In en, this message translates to:
  /// **'Add a Quick Settings tile to open the app by swiping down from the top of your screen.'**
  String get shortcutHint;

  /// No description provided for @shortcutAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to Quick Settings'**
  String get shortcutAdded;

  /// No description provided for @addShortcut.
  ///
  /// In en, this message translates to:
  /// **'Add to Quick Settings'**
  String get addShortcut;

  /// No description provided for @shortcutManual.
  ///
  /// In en, this message translates to:
  /// **'Edit Quick Settings and add “Drowsiness Guard”.'**
  String get shortcutManual;

  /// No description provided for @sensitivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Detection sensitivity'**
  String get sensitivityTitle;

  /// No description provided for @sensitivityStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get sensitivityStandard;

  /// No description provided for @sensitivitySensitive.
  ///
  /// In en, this message translates to:
  /// **'Sensitive'**
  String get sensitivitySensitive;

  /// No description provided for @sensitivityCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get sensitivityCustom;

  /// No description provided for @thresholdTitle.
  ///
  /// In en, this message translates to:
  /// **'Seconds before alerting'**
  String get thresholdTitle;

  /// No description provided for @mapsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open maps.'**
  String get mapsFailed;

  /// No description provided for @positionPhone.
  ///
  /// In en, this message translates to:
  /// **'Stand your phone up, facing you.'**
  String get positionPhone;

  /// No description provided for @continueWorking.
  ///
  /// In en, this message translates to:
  /// **'Monitoring is active. You can continue your task.'**
  String get continueWorking;

  /// No description provided for @positionHint.
  ///
  /// In en, this message translates to:
  /// **'Keep your face and eyes in view. You can adjust settings later.'**
  String get positionHint;

  /// No description provided for @preparing.
  ///
  /// In en, this message translates to:
  /// **'Getting ready…'**
  String get preparing;

  /// No description provided for @stopMonitoring.
  ///
  /// In en, this message translates to:
  /// **'Stop monitoring'**
  String get stopMonitoring;

  /// No description provided for @startMonitoring.
  ///
  /// In en, this message translates to:
  /// **'Start monitoring'**
  String get startMonitoring;

  /// No description provided for @soundFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not play the sound. Check your volume settings.'**
  String get soundFailed;

  /// No description provided for @testSound.
  ///
  /// In en, this message translates to:
  /// **'Test sound'**
  String get testSound;

  /// No description provided for @hidePreview.
  ///
  /// In en, this message translates to:
  /// **'Hide preview'**
  String get hidePreview;

  /// No description provided for @showPreview.
  ///
  /// In en, this message translates to:
  /// **'Show preview'**
  String get showPreview;

  /// No description provided for @cameraPermission.
  ///
  /// In en, this message translates to:
  /// **'Open camera permissions'**
  String get cameraPermission;

  /// No description provided for @reconnectCamera.
  ///
  /// In en, this message translates to:
  /// **'Reconnect camera'**
  String get reconnectCamera;

  /// No description provided for @restSafely.
  ///
  /// In en, this message translates to:
  /// **'Stop somewhere safe and rest'**
  String get restSafely;

  /// No description provided for @restSafelyHint.
  ///
  /// In en, this message translates to:
  /// **'If you feel drowsy, park somewhere safe and rest. Use maps only after parking.'**
  String get restSafelyHint;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @watchOptions.
  ///
  /// In en, this message translates to:
  /// **'Sensitivity and placement'**
  String get watchOptions;

  /// No description provided for @car.
  ///
  /// In en, this message translates to:
  /// **'Car'**
  String get car;

  /// No description provided for @desk.
  ///
  /// In en, this message translates to:
  /// **'Desk'**
  String get desk;

  /// No description provided for @drivingWarning.
  ///
  /// In en, this message translates to:
  /// **'Do not operate the app while driving. It is an aid and cannot guarantee your safety.'**
  String get drivingWarning;

  /// No description provided for @parkThenMaps.
  ///
  /// In en, this message translates to:
  /// **'Park first, then open maps'**
  String get parkThenMaps;

  /// No description provided for @detectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Detection details'**
  String get detectionDetails;

  /// No description provided for @falseAlertHint.
  ///
  /// In en, this message translates to:
  /// **'Alerted while you were awake? You can adjust sensitivity.'**
  String get falseAlertHint;

  /// No description provided for @adjustSensitivity.
  ///
  /// In en, this message translates to:
  /// **'Adjust sensitivity'**
  String get adjustSensitivity;

  /// No description provided for @sensitivityManual.
  ///
  /// In en, this message translates to:
  /// **'Sensitivity stays as you set it. Change it only if needed.'**
  String get sensitivityManual;

  /// No description provided for @starting.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get starting;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @beginDetection.
  ///
  /// In en, this message translates to:
  /// **'Start monitoring'**
  String get beginDetection;

  /// No description provided for @navDetect.
  ///
  /// In en, this message translates to:
  /// **'Monitor'**
  String get navDetect;

  /// No description provided for @navNap.
  ///
  /// In en, this message translates to:
  /// **'Nap'**
  String get navNap;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navImprove.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get navImprove;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @notificationArrived.
  ///
  /// In en, this message translates to:
  /// **'A notification arrived'**
  String get notificationArrived;

  /// No description provided for @drowsinessDetection.
  ///
  /// In en, this message translates to:
  /// **'Drowsiness detection'**
  String get drowsinessDetection;

  /// No description provided for @napTimer.
  ///
  /// In en, this message translates to:
  /// **'Nap timer'**
  String get napTimer;

  /// No description provided for @raiseHead.
  ///
  /// In en, this message translates to:
  /// **'⚠ Wake up! Raise your head'**
  String get raiseHead;

  /// No description provided for @openEyes.
  ///
  /// In en, this message translates to:
  /// **'⚠ Wake up! Open your eyes'**
  String get openEyes;

  /// No description provided for @breathingAlert.
  ///
  /// In en, this message translates to:
  /// **'⚠ Sleep-like breathing detected'**
  String get breathingAlert;

  /// No description provided for @wakeTime.
  ///
  /// In en, this message translates to:
  /// **'⏰ Time to wake up!'**
  String get wakeTime;

  /// No description provided for @monitoringStatus.
  ///
  /// In en, this message translates to:
  /// **'Monitoring status'**
  String get monitoringStatus;

  /// No description provided for @restartMic.
  ///
  /// In en, this message translates to:
  /// **'Restart microphone detection'**
  String get restartMic;

  /// No description provided for @returnToResume.
  ///
  /// In en, this message translates to:
  /// **'Return to the app to resume'**
  String get returnToResume;

  /// No description provided for @drowsinessSigns.
  ///
  /// In en, this message translates to:
  /// **'Possible signs of drowsiness'**
  String get drowsinessSigns;

  /// No description provided for @monitoringMic.
  ///
  /// In en, this message translates to:
  /// **'Monitoring microphone'**
  String get monitoringMic;

  /// No description provided for @pomodoro.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro'**
  String get pomodoro;

  /// No description provided for @currentMode.
  ///
  /// In en, this message translates to:
  /// **'Current mode'**
  String get currentMode;

  /// No description provided for @idle.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get idle;

  /// No description provided for @previewHidden.
  ///
  /// In en, this message translates to:
  /// **'Preview hidden. Detection is still running.'**
  String get previewHidden;

  /// No description provided for @cameraStartingHint.
  ///
  /// In en, this message translates to:
  /// **'Starting camera…'**
  String get cameraStartingHint;

  /// No description provided for @cameraUnavailableHint.
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable. Check camera permission.'**
  String get cameraUnavailableHint;

  /// No description provided for @pressStartHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the start button to begin'**
  String get pressStartHint;

  /// No description provided for @eyesUnknown.
  ///
  /// In en, this message translates to:
  /// **'Eyes —'**
  String get eyesUnknown;

  /// No description provided for @faceMissing.
  ///
  /// In en, this message translates to:
  /// **'No face'**
  String get faceMissing;

  /// No description provided for @headTilted.
  ///
  /// In en, this message translates to:
  /// **'Head tilted'**
  String get headTilted;

  /// No description provided for @lookingAway.
  ///
  /// In en, this message translates to:
  /// **'Looking away'**
  String get lookingAway;

  /// No description provided for @poseOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Eyes unreadable. Monitoring posture only'**
  String get poseOnlyHint;

  /// No description provided for @checkingEyesPose.
  ///
  /// In en, this message translates to:
  /// **'Checking eyes and posture'**
  String get checkingEyesPose;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @detected.
  ///
  /// In en, this message translates to:
  /// **'Detected'**
  String get detected;

  /// No description provided for @stopAlarm.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopAlarm;

  /// No description provided for @illuminating.
  ///
  /// In en, this message translates to:
  /// **'Lighting up the screen to find your face.\nNormal brightness returns when your face is detected.'**
  String get illuminating;

  /// No description provided for @awakeStop.
  ///
  /// In en, this message translates to:
  /// **'I’m awake — stop'**
  String get awakeStop;

  /// No description provided for @eyesOpenToStop.
  ///
  /// In en, this message translates to:
  /// **'Keep your eyes open for 3 seconds to stop.'**
  String get eyesOpenToStop;

  /// No description provided for @cameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Camera unavailable'**
  String get cameraUnavailable;

  /// No description provided for @cameraStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting camera'**
  String get cameraStarting;

  /// No description provided for @monitoringStopped.
  ///
  /// In en, this message translates to:
  /// **'Monitoring stopped'**
  String get monitoringStopped;

  /// No description provided for @cameraInputStopped.
  ///
  /// In en, this message translates to:
  /// **'Camera input stopped'**
  String get cameraInputStopped;

  /// No description provided for @targetFaceMissing.
  ///
  /// In en, this message translates to:
  /// **'Your face is not visible'**
  String get targetFaceMissing;

  /// No description provided for @poseOnly.
  ///
  /// In en, this message translates to:
  /// **'Monitoring posture only (eyes unreadable)'**
  String get poseOnly;

  /// No description provided for @checkingFaceEyes.
  ///
  /// In en, this message translates to:
  /// **'Checking face and eyes'**
  String get checkingFaceEyes;

  /// No description provided for @watchingEyesPose.
  ///
  /// In en, this message translates to:
  /// **'Monitoring eyes and posture'**
  String get watchingEyesPose;

  /// No description provided for @watchingEyes.
  ///
  /// In en, this message translates to:
  /// **'Monitoring eyes'**
  String get watchingEyes;

  /// No description provided for @running.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get running;

  /// No description provided for @eyesClosedReason.
  ///
  /// In en, this message translates to:
  /// **'Your eyes have stayed closed'**
  String get eyesClosedReason;

  /// No description provided for @headTiltReason.
  ///
  /// In en, this message translates to:
  /// **'Your head has stayed tilted. Sit upright'**
  String get headTiltReason;

  /// No description provided for @breathingReason.
  ///
  /// In en, this message translates to:
  /// **'Regular, sleep-like breathing sounds detected'**
  String get breathingReason;

  /// No description provided for @napReason.
  ///
  /// In en, this message translates to:
  /// **'Your nap timer has ended'**
  String get napReason;

  /// No description provided for @alarmOutputFailed.
  ///
  /// In en, this message translates to:
  /// **'Alarm output failed. Check sound settings.'**
  String get alarmOutputFailed;

  /// No description provided for @micInputFailed.
  ///
  /// In en, this message translates to:
  /// **'Microphone input stopped. Check permission and restart.'**
  String get micInputFailed;

  /// No description provided for @toneChime.
  ///
  /// In en, this message translates to:
  /// **'Chime'**
  String get toneChime;

  /// No description provided for @toneSiren.
  ///
  /// In en, this message translates to:
  /// **'Siren'**
  String get toneSiren;

  /// No description provided for @toneBell.
  ///
  /// In en, this message translates to:
  /// **'Ringing bell'**
  String get toneBell;

  /// No description provided for @possibleDrowsiness.
  ///
  /// In en, this message translates to:
  /// **'Possible signs of drowsiness detected'**
  String get possibleDrowsiness;

  /// No description provided for @wakeUp.
  ///
  /// In en, this message translates to:
  /// **'Wake up'**
  String get wakeUp;

  /// No description provided for @alarmChannel.
  ///
  /// In en, this message translates to:
  /// **'Drowsiness and nap alarms'**
  String get alarmChannel;

  /// No description provided for @alarmChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Alerts for closed eyes, sleep-like breathing or the end of a nap, with mirroring to compatible watches'**
  String get alarmChannelDescription;

  /// No description provided for @pomodoroDescription.
  ///
  /// In en, this message translates to:
  /// **'Signals when a work or break interval ends'**
  String get pomodoroDescription;

  /// No description provided for @hydration.
  ///
  /// In en, this message translates to:
  /// **'Hydration'**
  String get hydration;

  /// No description provided for @hydrationDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders to drink water at your chosen interval'**
  String get hydrationDescription;

  /// No description provided for @restChannel.
  ///
  /// In en, this message translates to:
  /// **'Rest reminders'**
  String get restChannel;

  /// No description provided for @restChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders to park somewhere safe and rest when drowsiness is detected in car mode'**
  String get restChannelDescription;

  /// No description provided for @watchTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Drowsiness Guard — watch test'**
  String get watchTestTitle;

  /// No description provided for @watchTestBody.
  ///
  /// In en, this message translates to:
  /// **'Check whether your watch vibrated. This is a test.'**
  String get watchTestBody;

  /// No description provided for @takeRest.
  ///
  /// In en, this message translates to:
  /// **'Time to rest'**
  String get takeRest;

  /// No description provided for @sensitivityExplanation.
  ///
  /// In en, this message translates to:
  /// **'Alerts after {seconds} seconds of closed eyes or a tilted head. Higher sensitivity can trigger alerts during brief movements. PERCLOS and breathing settings stay unchanged.'**
  String sensitivityExplanation(int seconds);

  /// No description provided for @optionsSummary.
  ///
  /// In en, this message translates to:
  /// **'{sensitivity} · {placement}'**
  String optionsSummary(String sensitivity, String placement);

  /// No description provided for @eyesOpenRemaining.
  ///
  /// In en, this message translates to:
  /// **'Keep your eyes open: {seconds}s remaining'**
  String eyesOpenRemaining(int seconds);

  /// No description provided for @napRunning.
  ///
  /// In en, this message translates to:
  /// **'{minutes}-minute nap in progress'**
  String napRunning(int minutes);

  /// No description provided for @pomodoroStatus.
  ///
  /// In en, this message translates to:
  /// **'{phase} {time}'**
  String pomodoroStatus(String phase, String time);

  /// No description provided for @eyeReading.
  ///
  /// In en, this message translates to:
  /// **'Eyes {state} {percent}%'**
  String eyeReading(String state, String percent);

  /// No description provided for @closedDuration.
  ///
  /// In en, this message translates to:
  /// **'Closed {seconds}s'**
  String closedDuration(String seconds);

  /// No description provided for @durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String durationSeconds(int seconds);

  /// No description provided for @sliderEndpoint.
  ///
  /// In en, this message translates to:
  /// **'{value} ({label})'**
  String sliderEndpoint(String value, String label);

  /// No description provided for @workPhase.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get workPhase;

  /// No description provided for @breakPhase.
  ///
  /// In en, this message translates to:
  /// **'On a break'**
  String get breakPhase;

  /// No description provided for @eyesClosed.
  ///
  /// In en, this message translates to:
  /// **'closed'**
  String get eyesClosed;

  /// No description provided for @eyesOpen.
  ///
  /// In en, this message translates to:
  /// **'open'**
  String get eyesOpen;

  /// No description provided for @lessSensitive.
  ///
  /// In en, this message translates to:
  /// **'Less sensitive'**
  String get lessSensitive;

  /// No description provided for @restBody.
  ///
  /// In en, this message translates to:
  /// **'Drowsiness detected. Park somewhere safe and rest.'**
  String get restBody;

  /// No description provided for @restDetails.
  ///
  /// In en, this message translates to:
  /// **'Drowsiness detected. Park somewhere safe and rest. After parking, tap to open the app and find nearby parking on a map.'**
  String get restDetails;

  /// No description provided for @termsTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get termsTitle;

  /// No description provided for @termsIntro.
  ///
  /// In en, this message translates to:
  /// **'Read the points below, then tap “Agree and start” to use the app.'**
  String get termsIntro;

  /// No description provided for @termsAidTitle.
  ///
  /// In en, this message translates to:
  /// **'An aid, with limits'**
  String get termsAidTitle;

  /// No description provided for @termsAidBody.
  ///
  /// In en, this message translates to:
  /// **'This app is not a substitute for sleep, a medical device or a safety system.'**
  String get termsAidBody;

  /// No description provided for @termsMissTitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts can be missed or incorrect'**
  String get termsMissTitle;

  /// No description provided for @termsMissBody.
  ///
  /// In en, this message translates to:
  /// **'Darkness, glasses, sunglasses, masks or a face outside the camera view can affect detection. No alert does not mean it is safe to continue.'**
  String get termsMissBody;

  /// No description provided for @termsDrivingTitle.
  ///
  /// In en, this message translates to:
  /// **'In a vehicle, use only as an aid'**
  String get termsDrivingTitle;

  /// No description provided for @termsDrivingBody.
  ///
  /// In en, this message translates to:
  /// **'You remain responsible for driving safely and following local laws. Do not operate the app while driving. If you feel drowsy, park somewhere safe and rest. We accept no liability for accidents or damage caused by relying on this app.'**
  String get termsDrivingBody;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyTitle;

  /// No description provided for @termsPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Camera and breathing detection run on your device without saving recordings (the only recording is the dashcam you open yourself, saved on this device). In car mode, speed limit alerts (on by default) send the rough area you\'re in, a square about 2 km across, to an OpenStreetMap map server. Optional voice control uses your device’s speech recognition service, which may send audio to its provider. Advertising and purchase services also use network connections.'**
  String get termsPrivacyBody;

  /// No description provided for @termsAsIsTitle.
  ///
  /// In en, this message translates to:
  /// **'Provided as is'**
  String get termsAsIsTitle;

  /// No description provided for @termsAsIsBody.
  ///
  /// In en, this message translates to:
  /// **'Accuracy and continued availability are not guaranteed. Purchases and refunds follow Google Play’s rules.'**
  String get termsAsIsBody;

  /// No description provided for @termsFull.
  ///
  /// In en, this message translates to:
  /// **'Full terms'**
  String get termsFull;

  /// No description provided for @privacyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyLink;

  /// No description provided for @agreeStart.
  ///
  /// In en, this message translates to:
  /// **'Agree and start'**
  String get agreeStart;

  /// No description provided for @termsRequired.
  ///
  /// In en, this message translates to:
  /// **'You must agree to use the app.'**
  String get termsRequired;

  /// No description provided for @voiceStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop by voice'**
  String get voiceStopTitle;

  /// No description provided for @voiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is unavailable for this language. Use the on-screen button, volume keys or notification stop button.'**
  String get voiceUnavailable;

  /// No description provided for @voiceStopHint.
  ///
  /// In en, this message translates to:
  /// **'Say “stop” or “I’m awake” while the alarm is ringing. This uses your device’s speech recognition service, which may send audio to its provider. Unavailable while breathing detection uses the microphone.'**
  String get voiceStopHint;

  /// No description provided for @walkLightTitle.
  ///
  /// In en, this message translates to:
  /// **'Night walk light'**
  String get walkLightTitle;

  /// No description provided for @walkLightBody.
  ///
  /// In en, this message translates to:
  /// **'Blinks the rear light twice a second so drivers can spot you. Unlike a reflector, it doesn\'t need their headlights to hit you, so it shows from the side and at angles too. Point the light toward the road and wear the phone in a chest pocket or on a strap. Don\'t walk while looking at the screen.'**
  String get walkLightBody;

  /// No description provided for @walkLightStart.
  ///
  /// In en, this message translates to:
  /// **'Start blinking'**
  String get walkLightStart;

  /// No description provided for @walkLightStop.
  ///
  /// In en, this message translates to:
  /// **'Stop blinking'**
  String get walkLightStop;

  /// No description provided for @walkLightUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This device\'s light isn\'t available.'**
  String get walkLightUnsupported;

  /// No description provided for @dashcamTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashcam (experimental)'**
  String get dashcamTitle;

  /// No description provided for @dashcamIntro.
  ///
  /// In en, this message translates to:
  /// **'Records the road with the rear camera in one-minute clips, keeping the newest 10 (about 10 minutes) and overwriting the oldest. A hard jolt or the Protect button keeps the previous clip and the current one from being overwritten.'**
  String get dashcamIntro;

  /// No description provided for @dashcamOpen.
  ///
  /// In en, this message translates to:
  /// **'Open dashcam'**
  String get dashcamOpen;

  /// No description provided for @dashcamStart.
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get dashcamStart;

  /// No description provided for @dashcamStop.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get dashcamStop;

  /// No description provided for @dashcamProtect.
  ///
  /// In en, this message translates to:
  /// **'Protect'**
  String get dashcamProtect;

  /// No description provided for @dashcamProtectedNow.
  ///
  /// In en, this message translates to:
  /// **'Protected the clips around this moment'**
  String get dashcamProtectedNow;

  /// No description provided for @dashcamLocked.
  ///
  /// In en, this message translates to:
  /// **'Protected clips'**
  String get dashcamLocked;

  /// No description provided for @dashcamRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent clips (will be overwritten)'**
  String get dashcamRecent;

  /// No description provided for @dashcamEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet'**
  String get dashcamEmpty;

  /// No description provided for @dashcamBusy.
  ///
  /// In en, this message translates to:
  /// **'Drowsiness monitoring is using the camera. Only one camera can be open at a time, so stop monitoring before recording.'**
  String get dashcamBusy;

  /// No description provided for @dashcamLimits.
  ///
  /// In en, this message translates to:
  /// **'Records only while this screen is open (switching apps stops it). No audio is recorded. Clips stay on this device and leave it only when you share them. There\'s a gap of under a second between clips. This doesn\'t replace a dedicated dashcam.'**
  String get dashcamLimits;

  /// No description provided for @dashcamShare.
  ///
  /// In en, this message translates to:
  /// **'Share / save'**
  String get dashcamShare;

  /// No description provided for @dashcamDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get dashcamDelete;

  /// No description provided for @speedLimitToggle.
  ///
  /// In en, this message translates to:
  /// **'Speed limit alerts'**
  String get speedLimitToggle;

  /// No description provided for @speedLimitHelp.
  ///
  /// In en, this message translates to:
  /// **'If you go over the road\'s speed limit for 3 seconds, you\'ll get a short beep and vibration. Limits come from OpenStreetMap, so the rough area you\'re in (a square about 2 km across) is sent to that map server. Your speed, exact position and device identifiers are not sent. Roads without speed-limit data show nothing. Always follow the actual road signs.'**
  String get speedLimitHelp;

  /// No description provided for @speedLimitNow.
  ///
  /// In en, this message translates to:
  /// **'Limit {limit}'**
  String speedLimitNow(String limit);

  /// No description provided for @speedNow.
  ///
  /// In en, this message translates to:
  /// **'Now {speed} km/h'**
  String speedNow(String speed);

  /// No description provided for @speedLimitUnknown.
  ///
  /// In en, this message translates to:
  /// **'No speed-limit data'**
  String get speedLimitUnknown;

  /// No description provided for @speedLimitDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission is off, so speed limits aren\'t available.'**
  String get speedLimitDenied;

  /// No description provided for @speedLimitLocationOff.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off on this device.'**
  String get speedLimitLocationOff;

  /// No description provided for @speedLimitNetwork.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load map data (no signal?).'**
  String get speedLimitNetwork;

  /// No description provided for @osmCredit.
  ///
  /// In en, this message translates to:
  /// **'Map data © OpenStreetMap contributors'**
  String get osmCredit;

  /// No description provided for @roadForwardCollision.
  ///
  /// In en, this message translates to:
  /// **'Closing in on the car ahead'**
  String get roadForwardCollision;

  /// No description provided for @roadTooClose.
  ///
  /// In en, this message translates to:
  /// **'You\'re following too closely'**
  String get roadTooClose;

  /// No description provided for @roadLeadMoved.
  ///
  /// In en, this message translates to:
  /// **'The car ahead has moved'**
  String get roadLeadMoved;

  /// No description provided for @roadCarBehind.
  ///
  /// In en, this message translates to:
  /// **'Car coming up behind you'**
  String get roadCarBehind;

  /// No description provided for @roadSignalRed.
  ///
  /// In en, this message translates to:
  /// **'The light is red'**
  String get roadSignalRed;

  /// No description provided for @roadSignalGo.
  ///
  /// In en, this message translates to:
  /// **'The light is green'**
  String get roadSignalGo;

  /// No description provided for @roadSpeedCamera.
  ///
  /// In en, this message translates to:
  /// **'Speed camera ahead'**
  String get roadSpeedCamera;

  /// No description provided for @roadOverspeed.
  ///
  /// In en, this message translates to:
  /// **'You\'re over the speed limit'**
  String get roadOverspeed;

  /// No description provided for @dashcamAssist.
  ///
  /// In en, this message translates to:
  /// **'Watch the road ahead'**
  String get dashcamAssist;

  /// No description provided for @dashcamAssistNote.
  ///
  /// In en, this message translates to:
  /// **'While recording, it speaks up if you close in fast on the car ahead, follow too closely, when the car ahead moves off at a light, and for speed cameras ahead (only those mapped on OpenStreetMap). Distances are rough, and it misses things at night, in rain, against the light and far away. It never controls the car.'**
  String get dashcamAssistNote;

  /// No description provided for @roadLeadInfo.
  ///
  /// In en, this message translates to:
  /// **'Car ahead ~{meters} m'**
  String roadLeadInfo(String meters);

  /// No description provided for @roadNoLead.
  ///
  /// In en, this message translates to:
  /// **'No car ahead'**
  String get roadNoLead;

  /// No description provided for @walkModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Walking mode (experimental)'**
  String get walkModeTitle;

  /// No description provided for @walkModeOpen.
  ///
  /// In en, this message translates to:
  /// **'Cars behind you, reading the lights'**
  String get walkModeOpen;

  /// No description provided for @walkBehind.
  ///
  /// In en, this message translates to:
  /// **'Cars behind'**
  String get walkBehind;

  /// No description provided for @walkBehindHelp.
  ///
  /// In en, this message translates to:
  /// **'Wear the phone facing backward (rear camera pointing behind you) on a bag strap or in a chest pocket. It tells you by voice and vibration when a car is closing in.'**
  String get walkBehindHelp;

  /// No description provided for @walkSignal.
  ///
  /// In en, this message translates to:
  /// **'Read the light'**
  String get walkSignal;

  /// No description provided for @walkSignalHelp.
  ///
  /// In en, this message translates to:
  /// **'Point the rear camera at the traffic light and it says whether it\'s red or green. It can get it wrong, so always check with your own eyes and ears too.'**
  String get walkSignalHelp;

  /// No description provided for @walkStart.
  ///
  /// In en, this message translates to:
  /// **'Start watching'**
  String get walkStart;

  /// No description provided for @walkStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get walkStop;

  /// No description provided for @signalRedShort.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get signalRedShort;

  /// No description provided for @signalGoShort.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get signalGoShort;

  /// No description provided for @signalUnknownShort.
  ///
  /// In en, this message translates to:
  /// **'Looking for a light'**
  String get signalUnknownShort;

  /// No description provided for @emergencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Hard impact detected'**
  String get emergencyTitle;

  /// No description provided for @emergencyBody.
  ///
  /// In en, this message translates to:
  /// **'Are you hurt? Call for help if you need it. This screen never calls anyone on its own. The clips from just before and after were protected.'**
  String get emergencyBody;

  /// No description provided for @emergencyCall119.
  ///
  /// In en, this message translates to:
  /// **'Call 119 (ambulance/fire, Japan)'**
  String get emergencyCall119;

  /// No description provided for @emergencyCall110.
  ///
  /// In en, this message translates to:
  /// **'Call 110 (police, Japan)'**
  String get emergencyCall110;

  /// No description provided for @emergencyCallIntl.
  ///
  /// In en, this message translates to:
  /// **'Call emergency 112'**
  String get emergencyCallIntl;

  /// No description provided for @emergencyShare.
  ///
  /// In en, this message translates to:
  /// **'Send my location'**
  String get emergencyShare;

  /// No description provided for @emergencyOk.
  ///
  /// In en, this message translates to:
  /// **'I\'m OK (close)'**
  String get emergencyOk;

  /// No description provided for @emergencyShareText.
  ///
  /// In en, this message translates to:
  /// **'I\'ve been in a crash. My location: {url}'**
  String emergencyShareText(String url);

  /// No description provided for @roadLaneDeparture.
  ///
  /// In en, this message translates to:
  /// **'You\'re drifting out of your lane'**
  String get roadLaneDeparture;

  /// No description provided for @roadDriverUnresponsive.
  ///
  /// In en, this message translates to:
  /// **'No response'**
  String get roadDriverUnresponsive;

  /// No description provided for @unresponsiveTitle.
  ///
  /// In en, this message translates to:
  /// **'No response'**
  String get unresponsiveTitle;

  /// No description provided for @unresponsiveCountdown.
  ///
  /// In en, this message translates to:
  /// **'Calling {number} in {seconds} s'**
  String unresponsiveCountdown(String seconds, String number);

  /// No description provided for @unresponsiveNoContact.
  ///
  /// In en, this message translates to:
  /// **'Add a family member\'s number and the app can call them when you don\'t respond (Monitor → Sensitivity and placement).'**
  String get unresponsiveNoContact;

  /// No description provided for @unresponsiveCalled.
  ///
  /// In en, this message translates to:
  /// **'Calling now'**
  String get unresponsiveCalled;

  /// No description provided for @unresponsiveDialer.
  ///
  /// In en, this message translates to:
  /// **'The dialer is open. Tap call to place the call.'**
  String get unresponsiveDialer;

  /// No description provided for @imAwake.
  ///
  /// In en, this message translates to:
  /// **'I\'m awake (stop)'**
  String get imAwake;

  /// No description provided for @unresponsiveCallToggle.
  ///
  /// In en, this message translates to:
  /// **'Call family if you don\'t respond (driver emergency)'**
  String get unresponsiveCallToggle;

  /// No description provided for @unresponsiveCallHelp.
  ///
  /// In en, this message translates to:
  /// **'In car mode, if the drowsiness alarm keeps ringing for 20 seconds, the app waits 15 more seconds and then calls the number you saved. It never calls emergency services on its own. The number is stored only on this device.'**
  String get unresponsiveCallHelp;

  /// No description provided for @emergencyContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Family member\'s phone number'**
  String get emergencyContactLabel;

  /// No description provided for @laneDepartureToggle.
  ///
  /// In en, this message translates to:
  /// **'Lane departure warning (LDW)'**
  String get laneDepartureToggle;

  /// No description provided for @laneDepartureHelp.
  ///
  /// In en, this message translates to:
  /// **'Above 60 km/h, it tells you when you drift well off your usual position between the lines. It doesn\'t work on faded lines, at night, in rain or on curves. Off by default.'**
  String get laneDepartureHelp;

  /// No description provided for @carWatchSummary.
  ///
  /// In en, this message translates to:
  /// **'In the car it watches for: drowsiness (DDAW), looking away and phone use (ADDW), speed limits (ISA)'**
  String get carWatchSummary;

  /// No description provided for @placementTitle.
  ///
  /// In en, this message translates to:
  /// **'Where you use it'**
  String get placementTitle;

  /// No description provided for @roadUserAhead.
  ///
  /// In en, this message translates to:
  /// **'Person or rider ahead. Pay attention.'**
  String get roadUserAhead;

  /// No description provided for @roadUserToggle.
  ///
  /// In en, this message translates to:
  /// **'Pedestrians and riders (experimental)'**
  String get roadUserToggle;

  /// No description provided for @roadUserHelp.
  ///
  /// In en, this message translates to:
  /// **'Off by default. Looks across the full image for pedestrians, bicycles and motorcycles near the center ahead, without a network connection. May miss distant vehicles more often than the normal zoomed view. Not a collision prediction; misses and false alerts are possible. Change this before recording starts.'**
  String get roadUserHelp;

  /// No description provided for @termsLink.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get termsLink;

  /// No description provided for @aboutDrivingBody.
  ///
  /// In en, this message translates to:
  /// **'The driver remains responsible for paying attention and driving safely. The app cannot serve as a driver-assistance or safety system. It may miss signs of drowsiness or sound an alert while you are awake. The operator assumes no responsibility for accidents or damages resulting from relying on the app’s operation, failure to operate or display. Avoid using the phone while driving. Secure it where it does not obstruct your view or the controls, and follow local traffic laws. If you feel sleepy, pull over safely and rest, regardless of what the app shows.'**
  String get aboutDrivingBody;

  /// No description provided for @aboutDrivingTitle.
  ///
  /// In en, this message translates to:
  /// **'Using the app in a vehicle'**
  String get aboutDrivingTitle;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'The camera checks eyelid closure and head tilt on the device. When signs of drowsiness persist, the app alerts you with sound, vibration, the screen or the flashlight. It does not send camera footage or record microphone audio. Video is saved locally only when you start the rear-camera dashcam yourself.\n\nIf enabled in car mode, speed-limit alerts send an approximate area (about 2 km on each side) to an OpenStreetMap server to look up the limit.\n\nVoice commands use the phone’s speech recognition, which may process audio outside the device while the alarm rings. You can turn this off in Settings.\n\nThe app is an aid and cannot replace sleep, medical care or a safety system. Low light, glasses, sunglasses, masks and head angle can cause missed detections and false alarms. Talk to a healthcare professional if severe drowsiness persists.'**
  String get aboutBody;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About this app'**
  String get aboutTitle;

  /// No description provided for @developerEnabled.
  ///
  /// In en, this message translates to:
  /// **'Developer mode enabled. Ads are hidden.'**
  String get developerEnabled;

  /// No description provided for @developerPassphraseWrong.
  ///
  /// In en, this message translates to:
  /// **'Incorrect passphrase'**
  String get developerPassphraseWrong;

  /// No description provided for @enableAction.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enableAction;

  /// No description provided for @cancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelAction;

  /// No description provided for @developerPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get developerPassphrase;

  /// No description provided for @developerMode.
  ///
  /// In en, this message translates to:
  /// **'Developer mode'**
  String get developerMode;

  /// No description provided for @supportCoffeeHint.
  ///
  /// In en, this message translates to:
  /// **'Open Buy Me a Coffee'**
  String get supportCoffeeHint;

  /// No description provided for @supportCoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy the developer a coffee ☕'**
  String get supportCoffee;

  /// No description provided for @supportPostHint.
  ///
  /// In en, this message translates to:
  /// **'Share your thoughts'**
  String get supportPostHint;

  /// No description provided for @supportPost.
  ///
  /// In en, this message translates to:
  /// **'Post on 𝕏'**
  String get supportPost;

  /// No description provided for @supportShareHint.
  ///
  /// In en, this message translates to:
  /// **'Send it to friends through your messaging apps'**
  String get supportShareHint;

  /// No description provided for @supportShare.
  ///
  /// In en, this message translates to:
  /// **'Share the app'**
  String get supportShare;

  /// No description provided for @supportReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Rate the app on Google Play'**
  String get supportReviewHint;

  /// No description provided for @supportReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get supportReview;

  /// No description provided for @supportHint.
  ///
  /// In en, this message translates to:
  /// **'Sharing the app helps keep development going.'**
  String get supportHint;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support the app'**
  String get supportTitle;

  /// No description provided for @premiumPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'Purchase failed: {error}'**
  String premiumPurchaseFailed(String error);

  /// No description provided for @premiumRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get premiumRestore;

  /// No description provided for @premiumStoreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the store. Try again in a moment.'**
  String get premiumStoreUnavailable;

  /// No description provided for @premiumUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This product is not yet available.'**
  String get premiumUnavailable;

  /// No description provided for @premiumBuy.
  ///
  /// In en, this message translates to:
  /// **'Get Premium · {price}'**
  String premiumBuy(String price);

  /// No description provided for @premiumLegacy.
  ///
  /// In en, this message translates to:
  /// **'Previous purchases of ad removal or themes already include Premium.'**
  String get premiumLegacy;

  /// No description provided for @premiumAllThemes.
  ///
  /// In en, this message translates to:
  /// **'Unlock every theme'**
  String get premiumAllThemes;

  /// No description provided for @premiumNoAds.
  ///
  /// In en, this message translates to:
  /// **'Remove ads from the history screen'**
  String get premiumNoAds;

  /// No description provided for @premiumHint.
  ///
  /// In en, this message translates to:
  /// **'Pay once for permanent access. Wake-up features remain free.'**
  String get premiumHint;

  /// No description provided for @premiumPurchased.
  ///
  /// In en, this message translates to:
  /// **'You already own Premium. Thank you!'**
  String get premiumPurchased;

  /// No description provided for @premiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumTitle;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @themeApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get themeApply;

  /// No description provided for @themePremiumHint.
  ///
  /// In en, this message translates to:
  /// **'Paid themes are included in Premium. All themes follow your device’s light or dark setting.'**
  String get themePremiumHint;

  /// No description provided for @themeFollowsSystem.
  ///
  /// In en, this message translates to:
  /// **'All themes follow your device’s light or dark setting.'**
  String get themeFollowsSystem;

  /// No description provided for @themeTitle.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeTitle;

  /// No description provided for @watchBridgeLimitations.
  ///
  /// In en, this message translates to:
  /// **'This screen cannot verify connection or delivery. Outside Wear OS, forwarding depends on the watch manufacturer. If the watch shows a Stop action, you can use it to stop the alarm. Swiping away the notification leaves the alarm running.'**
  String get watchBridgeLimitations;

  /// No description provided for @watchBridgeTroubleshooting.
  ///
  /// In en, this message translates to:
  /// **'If it does not arrive, allow this app’s notifications in your watch’s companion app. Check the connection and whether Silent or Do Not Disturb mode is on. Some watches need an option to forward notifications while the phone is in use.'**
  String get watchBridgeTroubleshooting;

  /// No description provided for @watchBridgeTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the notification. Check notification permission on your phone.'**
  String get watchBridgeTestFailed;

  /// No description provided for @watchBridgeTestSent.
  ///
  /// In en, this message translates to:
  /// **'Test notification sent. Check if your watch vibrated. Your phone may vibrate too.'**
  String get watchBridgeTestSent;

  /// No description provided for @watchBridgeTest.
  ///
  /// In en, this message translates to:
  /// **'Test watch notification'**
  String get watchBridgeTest;

  /// No description provided for @watchBridgeToggleHint.
  ///
  /// In en, this message translates to:
  /// **'Turning this off leaves phone vibration and sound unchanged.'**
  String get watchBridgeToggleHint;

  /// No description provided for @watchBridgeToggle.
  ///
  /// In en, this message translates to:
  /// **'Forward alerts to the watch'**
  String get watchBridgeToggle;

  /// No description provided for @watchBridgeHint.
  ///
  /// In en, this message translates to:
  /// **'Alerts are forwarded to compatible watches, which can vibrate according to their settings. Wear OS does not require a separate watch app.'**
  String get watchBridgeHint;

  /// No description provided for @watchBridgeTitle.
  ///
  /// In en, this message translates to:
  /// **'Send alerts to your smartwatch'**
  String get watchBridgeTitle;

  /// No description provided for @settingsRearCameraHint.
  ///
  /// In en, this message translates to:
  /// **'Position the screen facing away from you so the rear camera can see your face.{flashHint} Leave this off when using the app at your desk.'**
  String settingsRearCameraHint(String flashHint);

  /// No description provided for @settingsRearCamera.
  ///
  /// In en, this message translates to:
  /// **'Use the rear camera for monitoring'**
  String get settingsRearCamera;

  /// No description provided for @experimentalFeaturesHint.
  ///
  /// In en, this message translates to:
  /// **'These features may not work on every device or in every situation.'**
  String get experimentalFeaturesHint;

  /// No description provided for @experimentalFeatures.
  ///
  /// In en, this message translates to:
  /// **'Experimental features (beta)'**
  String get experimentalFeatures;

  /// No description provided for @carOtherShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Other shortcuts: add the app tile to Quick Settings to start with one tap. Attach an NFC tag (URI: inemuri://start) to your mount to open the app. Automation apps can use com.stop.sleeping.START.'**
  String get carOtherShortcuts;

  /// No description provided for @carActivityPermission.
  ///
  /// In en, this message translates to:
  /// **'Activity recognition permission is required.'**
  String get carActivityPermission;

  /// No description provided for @carDetectDrivingHint.
  ///
  /// In en, this message translates to:
  /// **'Activity recognition detects when you enter a vehicle. It cannot distinguish a car from a bus or train, so you may also get a notification on public transport. Location access is not used.'**
  String get carDetectDrivingHint;

  /// No description provided for @carDetectDriving.
  ///
  /// In en, this message translates to:
  /// **'Start when driving is detected (experimental)'**
  String get carDetectDriving;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @carStartOnConnect.
  ///
  /// In en, this message translates to:
  /// **'Start when {device} connects'**
  String carStartOnConnect(String device);

  /// No description provided for @carSelectBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Select your car stereo. Location access is not used.'**
  String get carSelectBluetooth;

  /// No description provided for @carStartBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Start when car Bluetooth connects'**
  String get carStartBluetooth;

  /// No description provided for @carAutoStartHint.
  ///
  /// In en, this message translates to:
  /// **'When the app detects that you are in the car, it opens and starts monitoring if the phone is locked. If the phone is unlocked, tap the notification to start. Monitoring stops when you get out.'**
  String get carAutoStartHint;

  /// No description provided for @carAutoStart.
  ///
  /// In en, this message translates to:
  /// **'Start monitoring when you get in the car'**
  String get carAutoStart;

  /// No description provided for @carChooseAudio.
  ///
  /// In en, this message translates to:
  /// **'Which device is your car stereo?'**
  String get carChooseAudio;

  /// No description provided for @carNoPairedDevices.
  ///
  /// In en, this message translates to:
  /// **'No paired Bluetooth devices found. Pair your phone with the car in device settings and grant Bluetooth access.'**
  String get carNoPairedDevices;

  /// No description provided for @settingsFlashAlarmHint.
  ///
  /// In en, this message translates to:
  /// **'Sound and vibration still work with this option off. Leave it off if flashing lights bother you.'**
  String get settingsFlashAlarmHint;

  /// No description provided for @settingsFlashAlarm.
  ///
  /// In en, this message translates to:
  /// **'Flash the screen during an alarm'**
  String get settingsFlashAlarm;

  /// No description provided for @settingsIlluminateHint.
  ///
  /// In en, this message translates to:
  /// **'If the app cannot find your face in the dark, the screen brightens to light it. The brightness returns to normal when your face is detected.'**
  String get settingsIlluminateHint;

  /// No description provided for @settingsIlluminate.
  ///
  /// In en, this message translates to:
  /// **'Light up the screen in the dark'**
  String get settingsIlluminate;

  /// No description provided for @settingsStartOnOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Opening the app starts the camera.'**
  String get settingsStartOnOpenHint;

  /// No description provided for @settingsStartOnOpen.
  ///
  /// In en, this message translates to:
  /// **'Start monitoring when the app opens'**
  String get settingsStartOnOpen;

  /// No description provided for @settingsDetection.
  ///
  /// In en, this message translates to:
  /// **'Detection settings'**
  String get settingsDetection;

  /// No description provided for @breathingPermissionHint.
  ///
  /// In en, this message translates to:
  /// **'Could not start the microphone. Allow microphone access in Settings.'**
  String get breathingPermissionHint;

  /// No description provided for @breathingStart.
  ///
  /// In en, this message translates to:
  /// **'Start microphone detection'**
  String get breathingStart;

  /// No description provided for @secondUnit.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get secondUnit;

  /// No description provided for @breathingThreshold.
  ///
  /// In en, this message translates to:
  /// **'How long before the alarm sounds?'**
  String get breathingThreshold;

  /// No description provided for @breathingRegularFor.
  ///
  /// In en, this message translates to:
  /// **'Time with regular breathing'**
  String get breathingRegularFor;

  /// No description provided for @breathingVolume.
  ///
  /// In en, this message translates to:
  /// **'Sound level'**
  String get breathingVolume;

  /// No description provided for @breathingSensorHint.
  ///
  /// In en, this message translates to:
  /// **'Detects sustained, quiet, regular breathing sounds. You can use it with the camera.'**
  String get breathingSensorHint;

  /// No description provided for @breathingSensorTitle.
  ///
  /// In en, this message translates to:
  /// **'Breathing sensor (microphone)'**
  String get breathingSensorTitle;

  /// No description provided for @hourOfDay.
  ///
  /// In en, this message translates to:
  /// **'{hour}:00'**
  String hourOfDay(int hour);

  /// No description provided for @hydrationTimingHint.
  ///
  /// In en, this message translates to:
  /// **'Battery-saving features may delay or suppress reminders. If reminders don’t arrive, check this app’s battery optimization settings.'**
  String get hydrationTimingHint;

  /// No description provided for @hydrationHours.
  ///
  /// In en, this message translates to:
  /// **'Reminder hours'**
  String get hydrationHours;

  /// No description provided for @shortMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String shortMinutes(int minutes);

  /// No description provided for @intervalLabel.
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get intervalLabel;

  /// No description provided for @hydrationToggle.
  ///
  /// In en, this message translates to:
  /// **'Remind me to drink water'**
  String get hydrationToggle;

  /// No description provided for @hydrationHint.
  ///
  /// In en, this message translates to:
  /// **'Mild dehydration can worsen drowsiness and fatigue. Reminders suggest taking a sip at set intervals, even while the app is closed.'**
  String get hydrationHint;

  /// No description provided for @hydrationNext.
  ///
  /// In en, this message translates to:
  /// **'Next reminder around {time}{day}'**
  String hydrationNext(String time, String day);

  /// No description provided for @hydrationInvalidHours.
  ///
  /// In en, this message translates to:
  /// **'Set the start time earlier than the end time.'**
  String get hydrationInvalidHours;

  /// No description provided for @pomodoroNotificationHint.
  ///
  /// In en, this message translates to:
  /// **'If a session ends while you use another app, you’ll get a notification. Battery-saving features can delay it by a few minutes.'**
  String get pomodoroNotificationHint;

  /// No description provided for @longer.
  ///
  /// In en, this message translates to:
  /// **'Longer'**
  String get longer;

  /// No description provided for @shorter.
  ///
  /// In en, this message translates to:
  /// **'Shorter'**
  String get shorter;

  /// No description provided for @minuteUnit.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minuteUnit;

  /// No description provided for @pomodoroBreak.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get pomodoroBreak;

  /// No description provided for @pomodoroWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get pomodoroWork;

  /// No description provided for @resetAction.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetAction;

  /// No description provided for @pauseAction.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseAction;

  /// No description provided for @resumeAction.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resumeAction;

  /// No description provided for @startAction.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startAction;

  /// No description provided for @pomodoroRound.
  ///
  /// In en, this message translates to:
  /// **'Round {round}'**
  String pomodoroRound(int round);

  /// No description provided for @pomodoroHint.
  ///
  /// In en, this message translates to:
  /// **'Alternating work and breaks can help you stay focused and notice when you get sleepy. The app alerts you at the end of a session. Start the next session manually.'**
  String get pomodoroHint;

  /// No description provided for @pomodoroBreakDone.
  ///
  /// In en, this message translates to:
  /// **'Break is complete. Tap Start to work again.'**
  String get pomodoroBreakDone;

  /// No description provided for @pomodoroWorkDone.
  ///
  /// In en, this message translates to:
  /// **'Work is complete. Tap Start for your break.'**
  String get pomodoroWorkDone;

  /// No description provided for @pomodoroOnBreak.
  ///
  /// In en, this message translates to:
  /// **'On a break'**
  String get pomodoroOnBreak;

  /// No description provided for @pomodoroPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get pomodoroPaused;

  /// No description provided for @pomodoroWorking.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get pomodoroWorking;

  /// No description provided for @pomodoroIdle.
  ///
  /// In en, this message translates to:
  /// **'Tap Start to begin working'**
  String get pomodoroIdle;

  /// No description provided for @pomodoroBreakEndedMessage.
  ///
  /// In en, this message translates to:
  /// **'Break time is over. Start the next work session.'**
  String get pomodoroBreakEndedMessage;

  /// No description provided for @pomodoroWorkEndedMessage.
  ///
  /// In en, this message translates to:
  /// **'Work time is over. Take a break.'**
  String get pomodoroWorkEndedMessage;

  /// No description provided for @adPrivacyOptional.
  ///
  /// In en, this message translates to:
  /// **'You can use monitoring without opening these settings.'**
  String get adPrivacyOptional;

  /// No description provided for @adPrivacyLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load ad settings. Tap to try again. Monitoring is available.'**
  String get adPrivacyLoadError;

  /// No description provided for @adPrivacyBusy.
  ///
  /// In en, this message translates to:
  /// **'Stop monitoring and timers to change these settings.'**
  String get adPrivacyBusy;

  /// No description provided for @adPrivacySettings.
  ///
  /// In en, this message translates to:
  /// **'Ad privacy settings'**
  String get adPrivacySettings;

  /// No description provided for @detectionHistory.
  ///
  /// In en, this message translates to:
  /// **'Detection history'**
  String get detectionHistory;

  /// No description provided for @alarmTonePreview.
  ///
  /// In en, this message translates to:
  /// **'Preview sound'**
  String get alarmTonePreview;

  /// No description provided for @alarmTone.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound'**
  String get alarmTone;

  /// No description provided for @improveDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This is general health information and cannot replace individual diagnosis or treatment. Results vary. If daytime sleepiness persists despite improving your sleep habits, talk to a healthcare professional. A condition such as sleep apnea may need treatment.'**
  String get improveDisclaimer;

  /// No description provided for @improveCbtBody.
  ///
  /// In en, this message translates to:
  /// **'The American Academy of Sleep Medicine recommends CBT-I as first-line treatment for chronic insomnia. A meta-analysis found that participants fell asleep about 19 minutes sooner and spent about 26 fewer minutes awake during the night. Benefits persisted after treatment and have been reported to be comparable to or greater than those of sleeping pills, with longer-lasting effects.'**
  String get improveCbtBody;

  /// No description provided for @improveCbtTitle.
  ///
  /// In en, this message translates to:
  /// **'CBT-I for persistent insomnia'**
  String get improveCbtTitle;

  /// No description provided for @improveShortNapBody.
  ///
  /// In en, this message translates to:
  /// **'In one study, a 10-minute nap improved sleepiness, fatigue and cognitive performance immediately, with benefits lasting up to 155 minutes. A nap can help when you feel sleepy, but cannot make up for lost nighttime sleep.'**
  String get improveShortNapBody;

  /// No description provided for @improveShortNap.
  ///
  /// In en, this message translates to:
  /// **'Take a 10-minute nap when you feel sleepy'**
  String get improveShortNap;

  /// No description provided for @improveAasmSource.
  ///
  /// In en, this message translates to:
  /// **'AASM clinical practice guideline (Edinger JD et al., J Clin Sleep Med. 2021;17(2):255–262)'**
  String get improveAasmSource;

  /// No description provided for @improveBedForSleepBody.
  ///
  /// In en, this message translates to:
  /// **'Working or using your phone in bed can train your brain to associate it with being awake. If you have been unable to fall asleep for about 20 minutes, get out of bed for a while. This is stimulus control, a core CBT-I technique.'**
  String get improveBedForSleepBody;

  /// No description provided for @improveBedForSleep.
  ///
  /// In en, this message translates to:
  /// **'Use your bed for sleep'**
  String get improveBedForSleep;

  /// No description provided for @improveMorningLightSource.
  ///
  /// In en, this message translates to:
  /// **'General advice on how light affects the body clock, included in the AASM guideline’s sleep habits guidance.'**
  String get improveMorningLightSource;

  /// No description provided for @improveMorningLightBody.
  ///
  /// In en, this message translates to:
  /// **'Bright morning light shifts your body clock earlier, which can help you fall asleep earlier at night. Spend a few minutes by a window, or go outside for a short walk to get brighter light.'**
  String get improveMorningLightBody;

  /// No description provided for @improveMorningLight.
  ///
  /// In en, this message translates to:
  /// **'Get light within an hour of waking up'**
  String get improveMorningLight;

  /// No description provided for @improveCaffeineBody.
  ///
  /// In en, this message translates to:
  /// **'In a meta-analysis, caffeine shortened total sleep by 45 minutes on average and delayed sleep onset by about nine minutes. The estimated cutoff for one coffee (about 107 mg of caffeine) was 8.8 hours before bed. For an 11 p.m. bedtime, that is around 2 p.m.'**
  String get improveCaffeineBody;

  /// No description provided for @improveCaffeine.
  ///
  /// In en, this message translates to:
  /// **'Avoid caffeine about nine hours before bed'**
  String get improveCaffeine;

  /// No description provided for @improveWakeScheduleBody.
  ///
  /// In en, this message translates to:
  /// **'A consistent wake-up time helps stabilize your body clock more than a fixed bedtime. Sleeping in on weekends can produce a jet-lag effect and make Monday sleepiness worse.'**
  String get improveWakeScheduleBody;

  /// No description provided for @improveWakeSchedule.
  ///
  /// In en, this message translates to:
  /// **'Wake up at the same time every day'**
  String get improveWakeSchedule;

  /// No description provided for @improveInsomniaIntro.
  ///
  /// In en, this message translates to:
  /// **'Research shows that sleep hygiene alone does not provide enough clinical improvement for chronic insomnia. If trouble sleeping persists, look for a healthcare professional who offers cognitive behavioral therapy for insomnia (CBT-I).'**
  String get improveInsomniaIntro;

  /// No description provided for @improveIntro.
  ///
  /// In en, this message translates to:
  /// **'These habits are supported by research. You can find the sources below.'**
  String get improveIntro;

  /// No description provided for @improveTitle.
  ///
  /// In en, this message translates to:
  /// **'Reduce daytime sleepiness'**
  String get improveTitle;

  /// No description provided for @deleteEntry.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry'**
  String get deleteEntry;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No entries yet.'**
  String get historyEmpty;

  /// No description provided for @historyRetention.
  ///
  /// In en, this message translates to:
  /// **'Entries are saved only on this device and removed automatically after about 90 days.'**
  String get historyRetention;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @logDrivingWarning.
  ///
  /// In en, this message translates to:
  /// **'Drowsy driving can be life-threatening. Avoid driving until you know the cause, and seek medical advice promptly.'**
  String get logDrivingWarning;

  /// No description provided for @logSymptomsHint.
  ///
  /// In en, this message translates to:
  /// **'Check what applies to help you describe it during an appointment. The number of checked items does not indicate a condition.'**
  String get logSymptomsHint;

  /// No description provided for @logSymptoms.
  ///
  /// In en, this message translates to:
  /// **'Symptoms to mention'**
  String get logSymptoms;

  /// No description provided for @logDiagnosisDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'The app keeps a record of your observations. It cannot diagnose a health condition.'**
  String get logDiagnosisDisclaimer;

  /// No description provided for @logConsiderCareHint.
  ///
  /// In en, this message translates to:
  /// **'Daytime drowsiness has continued for several days. It can be related to treatable conditions such as sleep apnea, narcolepsy, diabetes, hypothyroidism or anemia.\n\nTalk to a sleep clinic or your primary care provider. Showing this log can help you explain when and how often you get sleepy.'**
  String get logConsiderCareHint;

  /// No description provided for @logConsiderCare.
  ///
  /// In en, this message translates to:
  /// **'Consider talking to a healthcare professional'**
  String get logConsiderCare;

  /// No description provided for @logHourDistribution.
  ///
  /// In en, this message translates to:
  /// **'Episodes by time of day (last 30 days)'**
  String get logHourDistribution;

  /// No description provided for @logAroundHour.
  ///
  /// In en, this message translates to:
  /// **'Around {time}'**
  String logAroundHour(String time);

  /// No description provided for @logPeakHour.
  ///
  /// In en, this message translates to:
  /// **'Most common time'**
  String get logPeakHour;

  /// No description provided for @logEpisodeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 episode} other{{count} episodes}}'**
  String logEpisodeCount(int count);

  /// No description provided for @logReportedCount.
  ///
  /// In en, this message translates to:
  /// **'Episodes noticed by others in the past two weeks'**
  String get logReportedCount;

  /// No description provided for @logDayCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 day} other{{count} days}}'**
  String logDayCount(int count);

  /// No description provided for @logAffectedDays.
  ///
  /// In en, this message translates to:
  /// **'Days with drowsiness in the past two weeks'**
  String get logAffectedDays;

  /// No description provided for @logWeekEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Drowsiness episodes this week'**
  String get logWeekEpisodes;

  /// No description provided for @logPatterns.
  ///
  /// In en, this message translates to:
  /// **'Patterns'**
  String get logPatterns;

  /// No description provided for @logSaved.
  ///
  /// In en, this message translates to:
  /// **'Entry saved'**
  String get logSaved;

  /// No description provided for @logReportedAction.
  ///
  /// In en, this message translates to:
  /// **'Someone noticed'**
  String get logReportedAction;

  /// No description provided for @logDrowsinessHint.
  ///
  /// In en, this message translates to:
  /// **'Tap below when someone tells you that you dozed off. You can record episodes the app did not detect.'**
  String get logDrowsinessHint;

  /// No description provided for @logDrowsiness.
  ///
  /// In en, this message translates to:
  /// **'Record a drowsiness episode'**
  String get logDrowsiness;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @napEasterEggBody.
  ///
  /// In en, this message translates to:
  /// **'You’ve napped for more than 30 minutes today.\n\nI’m Kuiya, an imaginary animal Hitoshi Matsumoto made up on the Japanese quiz show Gaki no Tsukai. I have a tail, dislike the number nine, and have no other special talents.\n\nSleeping only 30 minutes a day is a challenge for a rare group with unusual sleep traits. It isn’t something most people can safely copy.\n\nUse this app for short naps that help you wake up. Give yourself enough time to sleep at night, too.'**
  String get napEasterEggBody;

  /// No description provided for @napEasterEggTitle.
  ///
  /// In en, this message translates to:
  /// **'🦄 A note from Kuiya'**
  String get napEasterEggTitle;

  /// No description provided for @napAnimalReveal.
  ///
  /// In en, this message translates to:
  /// **'{emoji} {animal} is here! {message}'**
  String napAnimalReveal(String emoji, String animal, String message);

  /// No description provided for @napGenericMessage.
  ///
  /// In en, this message translates to:
  /// **'Well rested? Good to see you.'**
  String get napGenericMessage;

  /// No description provided for @napGenericAnimal.
  ///
  /// In en, this message translates to:
  /// **'Sleepy friend'**
  String get napGenericAnimal;

  /// No description provided for @napKoalaMessage.
  ///
  /// In en, this message translates to:
  /// **'You might feel a little groggy.'**
  String get napKoalaMessage;

  /// No description provided for @napKoala.
  ///
  /// In en, this message translates to:
  /// **'Koala'**
  String get napKoala;

  /// No description provided for @napOtterMessage.
  ///
  /// In en, this message translates to:
  /// **'You should feel the benefits soon.'**
  String get napOtterMessage;

  /// No description provided for @napOtter.
  ///
  /// In en, this message translates to:
  /// **'Otter'**
  String get napOtter;

  /// No description provided for @napSquirrelMessage.
  ///
  /// In en, this message translates to:
  /// **'Just the right length!'**
  String get napSquirrelMessage;

  /// No description provided for @napSquirrel.
  ///
  /// In en, this message translates to:
  /// **'Squirrel'**
  String get napSquirrel;

  /// No description provided for @napHamsterMessage.
  ///
  /// In en, this message translates to:
  /// **'Nice little nap!'**
  String get napHamsterMessage;

  /// No description provided for @napHamster.
  ///
  /// In en, this message translates to:
  /// **'Hamster'**
  String get napHamster;

  /// No description provided for @napResearchDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'These studies involved small groups of healthy adults, so results vary. Naps cannot replace nighttime sleep. If severe daytime sleepiness persists, talk to a healthcare professional. A condition such as sleep apnea may need treatment.'**
  String get napResearchDisclaimer;

  /// No description provided for @napLongBody.
  ///
  /// In en, this message translates to:
  /// **'Sleep inertia temporarily slows judgment and reaction after waking. It tends to be stronger when you wake from deeper sleep. Keeping a workday nap short helps avoid that grogginess.'**
  String get napLongBody;

  /// No description provided for @napLongTitle.
  ///
  /// In en, this message translates to:
  /// **'Longer naps can leave you groggy'**
  String get napLongTitle;

  /// No description provided for @napTenBestBody.
  ///
  /// In en, this message translates to:
  /// **'A study compared 5-, 10-, 20- and 30-minute naps in the same participants. Only the 10-minute nap immediately improved sleepiness, fatigue and cognitive performance, with benefits lasting up to 155 minutes. Five minutes provided little benefit. Benefits from 20 minutes took about 35 minutes to appear, and 30 minutes temporarily impaired performance after waking (sleep inertia).'**
  String get napTenBestBody;

  /// No description provided for @napTenBestTitle.
  ///
  /// In en, this message translates to:
  /// **'Ten minutes gave the best results'**
  String get napTenBestTitle;

  /// No description provided for @napResearch.
  ///
  /// In en, this message translates to:
  /// **'Research behind the timer'**
  String get napResearch;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @napStart.
  ///
  /// In en, this message translates to:
  /// **'Start nap'**
  String get napStart;

  /// No description provided for @napLength.
  ///
  /// In en, this message translates to:
  /// **'Nap length'**
  String get napLength;

  /// No description provided for @timeRemaining.
  ///
  /// In en, this message translates to:
  /// **'Time remaining'**
  String get timeRemaining;

  /// No description provided for @napWakeTime.
  ///
  /// In en, this message translates to:
  /// **'Time to wake up'**
  String get napWakeTime;

  /// No description provided for @napPowerHint.
  ///
  /// In en, this message translates to:
  /// **'Research suggests that a short nap can improve daytime alertness and performance more than trying to push through sleepiness.'**
  String get napPowerHint;

  /// No description provided for @napPowerTitle.
  ///
  /// In en, this message translates to:
  /// **'Power nap timer'**
  String get napPowerTitle;

  /// No description provided for @napThirtyEvidence.
  ///
  /// In en, this message translates to:
  /// **'May cause grogginess'**
  String get napThirtyEvidence;

  /// No description provided for @napTwentyEvidence.
  ///
  /// In en, this message translates to:
  /// **'Benefits after about 35 minutes'**
  String get napTwentyEvidence;

  /// No description provided for @napTenEvidence.
  ///
  /// In en, this message translates to:
  /// **'Benefits start immediately'**
  String get napTenEvidence;

  /// No description provided for @napFiveEvidence.
  ///
  /// In en, this message translates to:
  /// **'Very little benefit'**
  String get napFiveEvidence;

  /// No description provided for @sleepWeeklyAverage.
  ///
  /// In en, this message translates to:
  /// **'7-day average: {duration} ({days})'**
  String sleepWeeklyAverage(String duration, String days);

  /// No description provided for @saveEntry.
  ///
  /// In en, this message translates to:
  /// **'Save entry'**
  String get saveEntry;

  /// No description provided for @sleepWakeTime.
  ///
  /// In en, this message translates to:
  /// **'Wake-up time'**
  String get sleepWakeTime;

  /// No description provided for @bedtimeHint.
  ///
  /// In en, this message translates to:
  /// **'If bedtime is later than wake-up time, we count it as the previous night.'**
  String get bedtimeHint;

  /// No description provided for @bedtime.
  ///
  /// In en, this message translates to:
  /// **'Bedtime'**
  String get bedtime;

  /// No description provided for @wakeDate.
  ///
  /// In en, this message translates to:
  /// **'Wake-up date'**
  String get wakeDate;

  /// No description provided for @sleepTimeHint.
  ///
  /// In en, this message translates to:
  /// **'Record when you went to bed and when you woke up. Looking back can help you see if you may be getting too little sleep. This diary does not provide a diagnosis.'**
  String get sleepTimeHint;

  /// No description provided for @sleepTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep duration'**
  String get sleepTimeTitle;

  /// No description provided for @sleepDurationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String sleepDurationHours(String hours);

  /// No description provided for @sleepTimeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the bedtime and wake-up time.'**
  String get sleepTimeInvalid;

  /// No description provided for @sleepTimeSaved.
  ///
  /// In en, this message translates to:
  /// **'Entry saved. {duration}'**
  String sleepTimeSaved(String duration);

  /// No description provided for @skinSakuraHint.
  ///
  /// In en, this message translates to:
  /// **'Soft pinks inspired by a spring afternoon.'**
  String get skinSakuraHint;

  /// No description provided for @skinSakura.
  ///
  /// In en, this message translates to:
  /// **'Cherry blossom'**
  String get skinSakura;

  /// No description provided for @skinForestHint.
  ///
  /// In en, this message translates to:
  /// **'A quiet forest retreat with soft greens.'**
  String get skinForestHint;

  /// No description provided for @skinForest.
  ///
  /// In en, this message translates to:
  /// **'Forest'**
  String get skinForest;

  /// No description provided for @skinMidnightHint.
  ///
  /// In en, this message translates to:
  /// **'A late-night desk with deep purple tones.'**
  String get skinMidnightHint;

  /// No description provided for @skinMidnight.
  ///
  /// In en, this message translates to:
  /// **'Midnight'**
  String get skinMidnight;

  /// No description provided for @skinPaperHint.
  ///
  /// In en, this message translates to:
  /// **'The default theme with a calm paper-and-ink palette.'**
  String get skinPaperHint;

  /// No description provided for @skinPaper.
  ///
  /// In en, this message translates to:
  /// **'Paper'**
  String get skinPaper;

  /// No description provided for @conditionRestlessLegs.
  ///
  /// In en, this message translates to:
  /// **'Restless legs syndrome'**
  String get conditionRestlessLegs;

  /// No description provided for @symptomRestlessLegsHint.
  ///
  /// In en, this message translates to:
  /// **'Your legs may feel uncomfortable while resting and feel better when you move them.'**
  String get symptomRestlessLegsHint;

  /// No description provided for @symptomRestlessLegs.
  ///
  /// In en, this message translates to:
  /// **'An urge to move my legs keeps me from falling asleep'**
  String get symptomRestlessLegs;

  /// No description provided for @conditionAnemia.
  ///
  /// In en, this message translates to:
  /// **'Anemia'**
  String get conditionAnemia;

  /// No description provided for @conditionHypothyroidism.
  ///
  /// In en, this message translates to:
  /// **'Hypothyroidism'**
  String get conditionHypothyroidism;

  /// No description provided for @symptomFatigueHint.
  ///
  /// In en, this message translates to:
  /// **'Metabolic or blood-related conditions can sometimes explain these symptoms.'**
  String get symptomFatigueHint;

  /// No description provided for @symptomFatigue.
  ///
  /// In en, this message translates to:
  /// **'I feel tired despite enough sleep, feel unusually cold or notice swelling'**
  String get symptomFatigue;

  /// No description provided for @conditionDiabetes.
  ///
  /// In en, this message translates to:
  /// **'Diabetes'**
  String get conditionDiabetes;

  /// No description provided for @symptomThirstHint.
  ///
  /// In en, this message translates to:
  /// **'These general symptoms can occur alongside drowsiness.'**
  String get symptomThirstHint;

  /// No description provided for @symptomThirst.
  ///
  /// In en, this message translates to:
  /// **'I am very thirsty, urinate frequently or have lost weight'**
  String get symptomThirst;

  /// No description provided for @conditionHypersomnia.
  ///
  /// In en, this message translates to:
  /// **'Idiopathic hypersomnia'**
  String get conditionHypersomnia;

  /// No description provided for @conditionNarcolepsy.
  ///
  /// In en, this message translates to:
  /// **'Narcolepsy'**
  String get conditionNarcolepsy;

  /// No description provided for @symptomSleepAttackHint.
  ///
  /// In en, this message translates to:
  /// **'You may fall asleep in situations where you would normally stay awake, such as talking or eating.'**
  String get symptomSleepAttackHint;

  /// No description provided for @symptomSleepAttack.
  ///
  /// In en, this message translates to:
  /// **'I suddenly get overwhelmingly sleepy'**
  String get symptomSleepAttack;

  /// No description provided for @symptomSleepParalysisHint.
  ///
  /// In en, this message translates to:
  /// **'You may be conscious but unable to move, or see or hear things that are not there.'**
  String get symptomSleepParalysisHint;

  /// No description provided for @symptomSleepParalysis.
  ///
  /// In en, this message translates to:
  /// **'I have sleep paralysis or hallucinations while falling asleep or waking up'**
  String get symptomSleepParalysis;

  /// No description provided for @symptomCataplexyHint.
  ///
  /// In en, this message translates to:
  /// **'Your knees may buckle or your jaw may go slack with a strong emotion. This is called cataplexy.'**
  String get symptomCataplexyHint;

  /// No description provided for @symptomCataplexy.
  ///
  /// In en, this message translates to:
  /// **'My muscles go weak when I laugh or get startled'**
  String get symptomCataplexy;

  /// No description provided for @conditionSleepApnea.
  ///
  /// In en, this message translates to:
  /// **'Sleep apnea'**
  String get conditionSleepApnea;

  /// No description provided for @symptomMorningHeadacheHint.
  ///
  /// In en, this message translates to:
  /// **'This can happen when breathing is shallow during the night.'**
  String get symptomMorningHeadacheHint;

  /// No description provided for @symptomMorningHeadache.
  ///
  /// In en, this message translates to:
  /// **'I wake up with a headache or a dry mouth'**
  String get symptomMorningHeadache;

  /// No description provided for @symptomSnoreHint.
  ///
  /// In en, this message translates to:
  /// **'What someone at home notices can be important. Tell your healthcare professional during the appointment.'**
  String get symptomSnoreHint;

  /// No description provided for @symptomSnore.
  ///
  /// In en, this message translates to:
  /// **'I have been told that I snore loudly or stop breathing during sleep'**
  String get symptomSnore;

  /// No description provided for @symptomSeekCare.
  ///
  /// In en, this message translates to:
  /// **'Seek medical advice promptly'**
  String get symptomSeekCare;

  /// No description provided for @symptomDrivingHint.
  ///
  /// In en, this message translates to:
  /// **'Drowsy driving can be life-threatening. Avoid driving until you know what is causing the drowsiness.'**
  String get symptomDrivingHint;

  /// No description provided for @symptomDriving.
  ///
  /// In en, this message translates to:
  /// **'I have felt drowsy or had a close call while driving'**
  String get symptomDriving;

  /// No description provided for @hydrationReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Time for a sip of water.'**
  String get hydrationReminderBody;

  /// No description provided for @pomodoroBreakEndedBody.
  ///
  /// In en, this message translates to:
  /// **'Start your next work session.'**
  String get pomodoroBreakEndedBody;

  /// No description provided for @pomodoroWorkEndedBody.
  ///
  /// In en, this message translates to:
  /// **'Take a break.'**
  String get pomodoroWorkEndedBody;

  /// No description provided for @pomodoroBreakEndedTitle.
  ///
  /// In en, this message translates to:
  /// **'Break time is over'**
  String get pomodoroBreakEndedTitle;

  /// No description provided for @pomodoroWorkEndedTitle.
  ///
  /// In en, this message translates to:
  /// **'Work time is over'**
  String get pomodoroWorkEndedTitle;

  /// No description provided for @logPlannedNap.
  ///
  /// In en, this message translates to:
  /// **'Planned nap'**
  String get logPlannedNap;

  /// No description provided for @logReported.
  ///
  /// In en, this message translates to:
  /// **'Noticed by someone else'**
  String get logReported;

  /// No description provided for @logDetected.
  ///
  /// In en, this message translates to:
  /// **'Detected by the app'**
  String get logDetected;

  /// No description provided for @cameraStreamStopped.
  ///
  /// In en, this message translates to:
  /// **'Camera input stopped'**
  String get cameraStreamStopped;

  /// No description provided for @debugNotificationTest.
  ///
  /// In en, this message translates to:
  /// **'Notification test (dart-define)'**
  String get debugNotificationTest;

  /// No description provided for @settingsRearFlashHint.
  ///
  /// In en, this message translates to:
  /// **' The flashlight can also flash during an alarm.'**
  String get settingsRearFlashHint;

  /// No description provided for @hydrationTomorrow.
  ///
  /// In en, this message translates to:
  /// **' tomorrow'**
  String get hydrationTomorrow;

  /// No description provided for @supportShareText.
  ///
  /// In en, this message translates to:
  /// **'Drowsiness Guard: camera-based drowsiness alerts and a nap timer. Try the English Web app and keep the page visible while using it.'**
  String get supportShareText;

  /// No description provided for @loggedEyeClosure.
  ///
  /// In en, this message translates to:
  /// **'Eyelid movement'**
  String get loggedEyeClosure;

  /// No description provided for @loggedHeadTilt.
  ///
  /// In en, this message translates to:
  /// **'Head tilt'**
  String get loggedHeadTilt;

  /// No description provided for @loggedBreathing.
  ///
  /// In en, this message translates to:
  /// **'Sleep-like breathing'**
  String get loggedBreathing;

  /// No description provided for @logEventWithDetail.
  ///
  /// In en, this message translates to:
  /// **'{label} · {detail}'**
  String logEventWithDetail(String label, String detail);

  /// No description provided for @readoutEyes.
  ///
  /// In en, this message translates to:
  /// **'Eyes'**
  String get readoutEyes;

  /// No description provided for @readoutClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get readoutClosed;

  /// No description provided for @readoutFace.
  ///
  /// In en, this message translates to:
  /// **'Face'**
  String get readoutFace;

  /// No description provided for @readoutAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get readoutAlerts;

  /// No description provided for @dashcamRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get dashcamRecording;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
