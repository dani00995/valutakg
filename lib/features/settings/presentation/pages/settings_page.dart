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
              return Column(
                children: [
                  _ThemeModeTile(
                    title: context.l10n.systemTheme,
                    value: ThemeMode.system,
                    groupValue: themeMode,
                  ),
                  _ThemeModeTile(
                    title: context.l10n.lightTheme,
                    value: ThemeMode.light,
                    groupValue: themeMode,
                  ),
                  _ThemeModeTile(
                    title: context.l10n.darkTheme,
                    value: ThemeMode.dark,
                    groupValue: themeMode,
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _ThemeModeTile extends StatelessWidget {
  const _ThemeModeTile({
    required this.title,
    required this.value,
    required this.groupValue,
  });

  final String title;
  final ThemeMode value;
  final ThemeMode groupValue;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: groupValue == value ? const Icon(Icons.check_rounded) : null,
      onTap: () {
        context.read<ThemeCubit>().setThemeMode(value);
      },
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
