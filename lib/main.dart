
import 'package:material_ui/material_ui.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';

void main() => runApp(const LeafDocApp());

class LeafDocApp extends StatelessWidget {
  const LeafDocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LeafDoc',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const ThemePreviewScreen(),
    );
  }
}

class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({super.key});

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
              Text(
                'Snap a leaf. Spot the disease. '
                    'Works offline, right in the field.',
                style: text.bodyLarge,
              ),
              const SizedBox(height: 32),
              const Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _StatusPill('Healthy', AppColors.leaf),
                  _StatusPill('Disease found', AppColors.alert),
                  _StatusPill('Not sure', AppColors.harvest),
                ],
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.camera_alt_rounded),
                label: const Text('Scan a leaf'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill(this.label, this.color);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
