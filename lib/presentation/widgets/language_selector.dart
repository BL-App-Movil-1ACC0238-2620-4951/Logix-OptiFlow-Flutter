import 'package:flutter/material.dart';
import 'package:logix_optiflow/core/di/dependency_injection.dart';
import 'package:logix_optiflow/core/localization/app_text.dart';
import 'package:logix_optiflow/features/auth/presentation/session_view_model.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final session = getIt<SessionViewModel>();
    return DropdownButtonFormField<String>(
      isExpanded: true,
      initialValue: session.state.settings.languageTag,
      decoration: InputDecoration(
          labelText: AppText.current.language,
          prefixIcon: const Icon(Icons.language)),
      items: [
        DropdownMenuItem(
            value: 'en_US', child: Text(AppText.current.englishUnitedStates)),
        DropdownMenuItem(
            value: 'es_419', child: Text(AppText.current.spanishLatinAmerica)),
      ],
      onChanged: (value) async {
        if (value == null) return;
        try {
          await session.setLanguage(value);
        } catch (_) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(AppText.current.theChangeCouldNotBeSaved)));
          }
        }
      },
    );
  }
}
