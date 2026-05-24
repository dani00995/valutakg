import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:valutakg/app/theme_cubit.dart';
import 'package:valutakg/features/crypto_market/presentation/pages/crypto_home_page.dart';
import 'package:valutakg/features/splash/presentation/pages/kursom_splash_page.dart';

class AppStartupPage extends StatefulWidget {
  const AppStartupPage({
    required this.themeMode,
    this.showSplash = true,
    this.showAds = true,
    super.key,
  });

  final ThemeMode themeMode;
  final bool showSplash;
  final bool showAds;

  @override
  State<AppStartupPage> createState() => _AppStartupPageState();
}

class _AppStartupPageState extends State<AppStartupPage> {
  late var _isSplashVisible = widget.showSplash;

  @override
  Widget build(BuildContext context) {
    if (_isSplashVisible) {
      return KursomSplashPage(onCompleted: _showHome);
    }

    return CryptoHomePage(
      themeMode: widget.themeMode,
      onThemeChanged: context.read<ThemeCubit>().toggleTheme,
      showAds: widget.showAds,
    );
  }

  void _showHome() {
    if (!mounted) {
      return;
    }

    setState(() => _isSplashVisible = false);
  }
}
