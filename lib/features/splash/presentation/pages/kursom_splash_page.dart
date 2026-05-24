import 'package:flutter/material.dart';
import 'package:valutakg/core/theme/app_theme.dart';

class KursomSplashPage extends StatefulWidget {
  const KursomSplashPage({required this.onCompleted, super.key});

  final VoidCallback onCompleted;

  @override
  State<KursomSplashPage> createState() => _KursomSplashPageState();
}

class _KursomSplashPageState extends State<KursomSplashPage>
    with SingleTickerProviderStateMixin {
  static const _brand = 'KURSOM';
  static const _animationDuration = Duration(milliseconds: 1700);
  static const _navigationDelay = Duration(milliseconds: 220);

  late final AnimationController _controller;
  late final Animation<double> _markScale;
  late final Animation<double> _markOpacity;
  late final Animation<double> _wordOpacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: _animationDuration,
    );
    _markScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.45, curve: Curves.easeOutBack),
    );
    _markOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.25, curve: Curves.easeOut),
    );
    _wordOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.3, 0.75, curve: Curves.easeOut),
    );

    _startAnimation();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FadeTransition(
                  opacity: _markOpacity,
                  child: ScaleTransition(
                    scale: _markScale,
                    child: const _SplashMark(),
                  ),
                ),
                const SizedBox(height: 28),
                Opacity(
                  opacity: _wordOpacity.value,
                  child: _AnimatedBrandText(
                    brand: _brand,
                    progress: _controller.value,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _startAnimation() async {
    await _controller.forward();
    await Future<void>.delayed(_navigationDelay);

    widget.onCompleted();
  }
}

class _SplashMark extends StatelessWidget {
  const _SplashMark();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppTheme.accent.withValues(alpha: 0.24),
            blurRadius: 34,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Image.asset(
        'assets/images/kursom_logo.png',
        width: 112,
        height: 112,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _AnimatedBrandText extends StatelessWidget {
  const _AnimatedBrandText({required this.brand, required this.progress});

  final String brand;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(brand.length, (index) {
        final letterProgress = ((progress - 0.28 - index * 0.07) / 0.25).clamp(
          0.0,
          1.0,
        );

        return _AnimatedBrandLetter(
          letter: brand[index],
          isAccent: index >= 3,
          progress: Curves.easeOutCubic.transform(letterProgress),
        );
      }),
    );
  }
}

class _AnimatedBrandLetter extends StatelessWidget {
  const _AnimatedBrandLetter({
    required this.letter,
    required this.isAccent,
    required this.progress,
  });

  final String letter;
  final bool isAccent;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: progress,
      child: Transform.translate(
        offset: Offset(0, 12 * (1 - progress)),
        child: Text(
          letter,
          style: TextStyle(
            color: isAccent ? AppTheme.success : Colors.white,
            fontSize: 34,
            fontWeight: FontWeight.w900,
            letterSpacing: 0,
          ),
        ),
      ),
    );
  }
}
