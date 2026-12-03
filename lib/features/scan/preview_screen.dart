import 'dart:io';

import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key, required this.imagePath});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Check your photo')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  clipBehavior: Clip.antiAlias,
                  // contain = show the whole photo, exactly what the model will get
                  child: Image.file(
                    File(imagePath),
                    fit: BoxFit.contain,
                    cacheWidth: 1200,
                  ),
                )
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .scale(begin: const Offset(0.95, 0.95), curve: Curves.easeOutCubic),
              ),
              const SizedBox(height: 16),
              Text(
                'Is the leaf sharp and filling most of the photo?',
                style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  // Step 12 will run the model here
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('The model hookup is our next step!')),
                  );
                },
                icon: const Icon(Icons.search_rounded),
                label: const Text('Analyze leaf'),
              ),
              const SizedBox(height: 4),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Retake'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}