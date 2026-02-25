import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../widgets/section_title.dart';
import '../widgets/theme_card.dart';
import '../widgets/tasbih_card.dart';

class TasbihCounterScreen extends StatefulWidget {
  const TasbihCounterScreen({super.key});

  @override
  State<TasbihCounterScreen> createState() => _TasbihCounterScreenState();
}

class _TasbihCounterScreenState extends State<TasbihCounterScreen> {
  // theme images
  static const theme1 = 'assets/images/theme1.jpg';
  static const theme2 = 'assets/images/theme2.jpg';

  String selectedTheme = theme1;

  int count = 46;
  Duration elapsed = const Duration(seconds: 40);
  Timer? timer;
  bool isRunning = true;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => elapsed += const Duration(seconds: 1));
    });
    setState(() => isRunning = true);
  }

  void _pauseTimer() {
    timer?.cancel();
    setState(() => isRunning = false);
  }

  void _stopAll() {
    timer?.cancel();
    setState(() => isRunning = false);
  }

  void _reset() {
    setState(() {
      count = 0;
      elapsed = Duration.zero;
    });
  }

  String _format(Duration d) {
    final mm = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '0:$mm:$ss';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {},
        ),
        title: const Text(
          'Tasbih Counter',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {},
          ),
          const SizedBox(width: 6),
        ],
      ),
      bottomNavigationBar: const _BottomNav(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.page),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TasbihCard(
              backgroundImage: selectedTheme,
              zikrText: 'الله أكبر',
              timerText: _format(elapsed),
              count: count,
              isRunning: isRunning,
              onReset: _reset,
              onStop: _stopAll,
              onPause: _pauseTimer,
            ),

            const SizedBox(height: AppSpacing.gap20),
            const SectionTitle('Add Theme'),
            const SizedBox(height: AppSpacing.gap12),

            Row(
              children: [
                Expanded(
                  child: ThemeCard(
                    selected: selectedTheme == theme1,
                    onTap: () => setState(() => selectedTheme = theme1),
                    child: Image.asset(theme1, fit: BoxFit.cover),
                  ),
                ),
                const SizedBox(width: AppSpacing.gap12),
                Expanded(
                  child: ThemeCard(
                    selected: selectedTheme == theme2,
                    onTap: () => setState(() => selectedTheme = theme2),
                    child: Image.asset(theme2, fit: BoxFit.cover),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => count++),
        backgroundColor: AppColors.purple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav();

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      onDestinationSelected: (_) {},
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.calendar_month_outlined), label: 'Calendar'),
        NavigationDestination(icon: Icon(Icons.schedule_outlined), label: 'Schedule'),
        NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Setting'),
      ],
    );
  }
}
