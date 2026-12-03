import 'package:material_ui/material_ui.dart';

import '../../core/navigation/fade_route.dart';
import '../../services/onboarding_store.dart';
import '../scan/scan_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Text('LeafDoc', style: text.displaySmall),
              const SizedBox(height: 8),
              Text('Ready to scan.', style: text.bodyLarge),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => Navigator.of(context).push(fadeRoute(const ScanScreen())),
                icon: const Icon(Icons.camera_alt_rounded),
                label: const Text('Scan a leaf'),
              ),
              const SizedBox(height: 8),
              // Dev only: remove before release
              TextButton(
                onPressed: () async {
                  await OnboardingStore.reset();
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Intro will show on next launch')),
                  );
                },
                child: const Text('Reset intro (dev only)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}