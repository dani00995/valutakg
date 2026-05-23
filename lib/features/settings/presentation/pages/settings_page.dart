import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/app/language_cubit.dart';
import 'package:valutakg/app/theme_cubit.dart';
import 'package:valutakg/core/localization/app_localizations.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Text(context.l10n.settings, style: textTheme.titleLarge),
        const SizedBox(height: 16),
        _SettingsPanel(
          title: context.l10n.language,
          child: BlocBuilder<LanguageCubit, AppLanguage>(
            builder: (context, language) {
              return Column(
                children: AppLanguage.values
                    .map(
                      (item) => ListTile(
                        title: Text(item.nativeName),
                        trailing: language == item
                            ? const Icon(Icons.check_rounded)
                            : null,
                        onTap: () {
                          context.read<LanguageCubit>().setLanguage(item);
                        },
                      ),
                    )
                    .toList(growable: false),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        _SettingsPanel(
          title: context.l10n.appearance,
          child: BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return SwitchListTile(
                value: themeMode == ThemeMode.dark,
                onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
                title: Text(context.l10n.theme),
                subtitle: Text(
                  themeMode == ThemeMode.dark
                      ? context.l10n.darkTheme
                      : context.l10n.lightTheme,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SettingsPanel extends StatelessWidget {
  const _SettingsPanel({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
