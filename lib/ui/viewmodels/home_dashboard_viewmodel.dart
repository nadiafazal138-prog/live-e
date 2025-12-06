import 'package:flutter/material.dart';

class HomeDashboardViewModel extends ChangeNotifier {
  // For now static – later you can bind with API/user profile
  final String userName = 'Jill';

  // Here you can handle navigation to each module
  void openDailyRoutine(BuildContext context) {}
  void openHealthWellness(BuildContext context) {}
  void openCommunityEvents(BuildContext context) {}
  void openTransport(BuildContext context) {}
  void openFinancial(BuildContext context) {}
  void openSafety(BuildContext context) {}
  void openCommunicationHub(BuildContext context) {}
  void openDailyBriefing(BuildContext context) {}
  void openEmotionalWellness(BuildContext context) {}
  void openTalkTree(BuildContext context) {}
  void openMoodMirror(BuildContext context) {}

  void tapSOS(BuildContext context) {
    // TODO: open SOS flow
  }

  void tapSettings(BuildContext context) {
    // TODO: open settings
  }

  void tapMic(BuildContext context) {
    // TODO: start voice / TTS
  }
}
