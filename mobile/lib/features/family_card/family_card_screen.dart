import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/strings.dart';
import '../../data/grave_repository.dart';

/// Family Card: a QR code that opens the grave's memorial page.
class FamilyCardScreen extends StatelessWidget {
  final SavedGrave grave;

  const FamilyCardScreen({super.key, required this.grave});

  String get _link => 'https://gorse-hill.github.io/Graveyard-Finder/#/g/${grave.token}';

  Widget _guide(BuildContext context, String title, List<String> steps, String note) {
    final theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.titleMedium),
        const SizedBox(height: 8),
        for (var i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text('${i + 1}. ${steps[i]}'),
          ),
        const SizedBox(height: 4),
        Text(note, style: theme.bodySmall),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${grave.name} - ${Strings.familyCard}')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  grave.name,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 24),
              Center(child: QrImageView(data: _link, size: 260)),
              const SizedBox(height: 16),
              SelectableText(_link, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 24),
              _guide(context, FamilyGuideText.titleSo, FamilyGuideText.stepsSo, FamilyGuideText.noteSo),
              const SizedBox(height: 20),
              _guide(context, FamilyGuideText.titleEn, FamilyGuideText.stepsEn, FamilyGuideText.noteEn),
            ],
          ),
        ),
      ),
    );
  }
}
