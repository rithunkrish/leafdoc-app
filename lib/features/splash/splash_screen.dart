import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/navigation/fade_route.dart';
import '../../core/theme/app_colors.dart';
import '../../services/onboarding_store.dart';
import '../home/home_screen.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _routeNext();
  }

  Future<void> _routeNext() async {
    final seenFuture = OnboardingStore.hasSeen();
    await Future.delayed(const Duration(milliseconds: 2400)); // let the animation play
    final seen = await seenFuture;
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      fadeRoute(seen ? const HomeScreen() : const OnboardingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              scheme.primaryContainer,
              Theme.of(context).scaffoldBackgroundColor,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 112,
              height: 112,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.leaf, Color(0xFF1E5B38)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 24,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: const Icon(Icons.eco_rounded, size: 56, color: Colors.white),
            )
                .animate()
                .scale(
              begin: const Offset(0.5, 0.5),
              duration: 800.ms,
              curve: Curves.elasticOut,
            )
                .fadeIn(duration: 400.ms),
            const SizedBox(height: 28),
            Text('LeafDoc', style: text.displaySmall)
                .animate(delay: 500.ms)
                .fadeIn(duration: 500.ms)
                .slideY(begin: 0.3, end: 0, curve: Curves.easeOutCubic),
            const SizedBox(height: 8),
            Text(
              'Your pocket plant doctor',
              style: text.bodyLarge?.copyWith(color: scheme.onSurfaceVariant),
            ).animate(delay: 800.ms).fadeIn(duration: 500.ms),
          ],
        ),
      ),
    );
  }
}