import 'package:flutter/material.dart';
import 'package:liv_e/ui/viewmodels/home_dashboard_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

// Helpers: convert Figma px (375x812) → responsive .w / .h
double cw(double px) => (px / 375.0) * 100.w;
double ch(double px) => (px / 812.0) * 100.h;

class HomeDashboardView extends StatelessWidget {
  const HomeDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeDashboardViewModel(),
      child: const _HomeDashboardBody(),
    );
  }
}

class _HomeDashboardBody extends StatelessWidget {
  const _HomeDashboardBody();

  static const kBlue = Color(0xFF3CA4DC);
  static const kDarkBlue = Color(0xFF334EA0);

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<HomeDashboardViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: cw(14), // ~side padding from mock
            vertical: ch(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TopBar(),
              SizedBox(height: ch(12)),
              _HeroCard(userName: vm.userName),
              SizedBox(height: ch(14)),

              // First row: Daily routine + Health
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DashboardFeatureCard(
                    title: 'Daily Routine &\nReminders',
                    imagePath:
                        'https://images.unsplash.com/photo-1522202176988-66273c2fd55f',
                    onTap: () => vm.openDailyRoutine(context),
                  ),
                  DashboardFeatureCard(
                    title: 'Health &\nWellness',
                    imagePath:
                        'https://images.unsplash.com/photo-1606206591675-4aa46e6fd5fe',
                    onTap: () => vm.openHealthWellness(context),
                  ),
                ],
              ),
              SizedBox(height: ch(12)),

              // Second row: Community + Transport
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DashboardFeatureCard(
                    title: 'Community &\nEvents',
                    imagePath:
                        'https://images.unsplash.com/photo-1524502397800-2eeaad7c3fe5',
                    onTap: () => vm.openCommunityEvents(context),
                  ),
                  DashboardFeatureCard(
                    title: 'Transportation\nAssistance',
                    imagePath:
                        'https://images.unsplash.com/photo-1519648023493-d82b5f8d7b8a',
                    onTap: () => vm.openTransport(context),
                  ),
                ],
              ),
              SizedBox(height: ch(18)),

              // SOS segmented bar
              _SOSBar(
                onSettings: () => vm.tapSettings(context),
                onSOS: () => vm.tapSOS(context),
                onMic: () => vm.tapMic(context),
              ),
              SizedBox(height: ch(14)),

              // Lower grid – 3 rows + 1 full card
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DashboardFeatureCard(
                    title: 'Financial\nManagement',
                    imagePath:
                        'https://images.unsplash.com/photo-1604594849809-df7bfc48f059',
                    onTap: () => vm.openFinancial(context),
                  ),
                  DashboardFeatureCard(
                    title: 'Safety &\nEmergency',
                    imagePath:
                        'https://images.unsplash.com/photo-1581091870627-3b6c03427c79',
                    onTap: () => vm.openSafety(context),
                  ),
                ],
              ),
              SizedBox(height: ch(12)),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DashboardFeatureCard(
                    title: 'Communication\nHub',
                    imagePath:
                        'https://images.unsplash.com/photo-1525182008055-f88b95ff7980',
                    onTap: () => vm.openCommunicationHub(context),
                  ),
                  DashboardFeatureCard(
                    title: 'Daily\nBriefing',
                    imagePath:
                        'https://images.unsplash.com/photo-1582106245867-dfb98dfdec4a',
                    onTap: () => vm.openDailyBriefing(context),
                  ),
                ],
              ),
              SizedBox(height: ch(12)),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DashboardFeatureCard(
                    title: 'Emotional Wellness\n& Self-Expression',
                    imagePath:
                        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d',
                    onTap: () => vm.openEmotionalWellness(context),
                  ),
                  DashboardFeatureCard(
                    title: 'Talk Tree',
                    imagePath:
                        'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
                    onTap: () => vm.openTalkTree(context),
                  ),
                ],
              ),
              SizedBox(height: ch(12)),

              // Last single card (Mood Mirror)
              Align(
                alignment: Alignment.centerLeft,
                child: DashboardFeatureCard(
                  title: 'Mood Mirror',
                  imagePath:
                      'https://images.unsplash.com/photo-1534528700563-3a7bdbe4c87b',
                  onTap: () => vm.openMoodMirror(context),
                  // make it same width but we'll keep left-aligned
                ),
              ),
              SizedBox(height: ch(12)),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  static const kBlue = Color(0xFF3CA4DC);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: ch(40),
      child: Row(
        children: [
          // Left circular icon (profile/settings)
          _roundIcon(Icons.person_outline),
          SizedBox(width: cw(8)),

          // Center logo + title
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: cw(32),
                  height: cw(32),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(cw(4)),
                    child: Image.asset(
                      'assets/images/logo.png', // your Liv-E circular logo
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(width: cw(6)),
                const Text(
                  'LiV-E',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          // Right circular icon
          _roundIcon(Icons.notifications_none_rounded),
        ],
      ),
    );
  }

  Widget _roundIcon(IconData icon) {
    return Container(
      width: cw(32),
      height: cw(32),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: Icon(icon, color: kBlue, size: 18),
    );
  }
}

class _HeroCard extends StatelessWidget {
  final String userName;
  const _HeroCard({required this.userName});

  static const kBlue = Color(0xFF3CA4DC);
  static const kDarkBlue = Color(0xFF334EA0);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: ch(128),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: AssetImage(
            'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withOpacity(0.45), Colors.transparent],
          ),
        ),
        padding: EdgeInsets.only(left: cw(16), bottom: ch(12)),
        alignment: Alignment.bottomLeft,
        child: Text(
          'Good Morning $userName',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}

// ───────────────── REUSABLE FEATURE CARD ─────────────────

class DashboardFeatureCard extends StatelessWidget {
  final String title;
  final String imagePath;
  final VoidCallback onTap;

  const DashboardFeatureCard({
    super.key,
    required this.title,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = cw(160); // approx two cards side-by-side
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(.06),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              child: SizedBox(
                height: ch(70),
                width: width,
                child: Image.asset(imagePath, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: cw(8), vertical: ch(8)),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────── SOS BAR ─────────────────

class _SOSBar extends StatelessWidget {
  final VoidCallback onSettings;
  final VoidCallback onSOS;
  final VoidCallback onMic;

  const _SOSBar({
    required this.onSettings,
    required this.onSOS,
    required this.onMic,
  });

  static const kBlue = Color(0xFF3CA4DC);
  static const kDarkBlue = Color(0xFF334EA0);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: ch(48),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(.08),
            blurRadius: 10,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: cw(12)),
      child: Row(
        children: [
          IconButton(
            onPressed: onSettings,
            icon: const Icon(Icons.settings, color: kBlue),
          ),
          Expanded(
            child: GestureDetector(
              onTap: onSOS,
              child: Container(
                height: ch(32),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: const LinearGradient(
                    colors: [kBlue, kDarkBlue],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'SOS',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: onMic,
            icon: const Icon(Icons.mic_none_rounded, color: kBlue),
          ),
        ],
      ),
    );
  }
}
