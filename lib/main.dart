import 'package:flutter/material.dart';

void main() {
  runApp(const ValutaKgApp());
}

class ValutaKgApp extends StatefulWidget {
  const ValutaKgApp({super.key});

  @override
  State<ValutaKgApp> createState() => _ValutaKgAppState();
}

class _ValutaKgAppState extends State<ValutaKgApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Valuta KG',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: CryptoHomeScreen(
        themeMode: _themeMode,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}

class AppTheme {
  static const Color accent = Color(0xFF5B7CFA);
  static const Color success = Color(0xFF6BCB77);
  static const Color danger = Color(0xFFFF5C7A);
  static const Color darkBackground = Color(0xFF181C28);
  static const Color darkSurface = Color(0xFF252A34);
  static const Color lightBackground = Color(0xFFF5F7FB);
  static const Color lightSurface = Colors.white;

  static ThemeData dark() {
    return _base(
      brightness: Brightness.dark,
      scaffold: darkBackground,
      surface: darkSurface,
      onSurface: Colors.white,
      muted: const Color(0xFF949BAA),
    );
  }

  static ThemeData light() {
    return _base(
      brightness: Brightness.light,
      scaffold: lightBackground,
      surface: lightSurface,
      onSurface: const Color(0xFF151925),
      muted: const Color(0xFF7A8294),
    );
  }

  static ThemeData _base({
    required Brightness brightness,
    required Color scaffold,
    required Color surface,
    required Color onSurface,
    required Color muted,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: brightness,
      surface: surface,
      onSurface: onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: scaffold,
      colorScheme: colorScheme.copyWith(
        primary: accent,
        secondary: success,
        error: danger,
      ),
      fontFamily: 'Roboto',
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: onSurface,
          height: 1.1,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: onSurface,
        ),
        titleLarge: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w700,
          color: onSurface,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: onSurface,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: onSurface,
        ),
        bodyMedium: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: muted,
        ),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: muted,
        ),
      ),
    );
  }
}

class CryptoHomeScreen extends StatelessWidget {
  const CryptoHomeScreen({
    required this.themeMode,
    required this.onThemeChanged,
    super.key,
  });

  final ThemeMode themeMode;
  final VoidCallback onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _HomeHeader(themeMode: themeMode, onThemeChanged: onThemeChanged),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                children: const [
                  _PortfolioSummary(),
                  SizedBox(height: 24),
                  _SectionTitle(title: 'Recently Risen'),
                  SizedBox(height: 12),
                  _TrendingCoins(),
                  SizedBox(height: 24),
                  _SectionTitle(title: 'Market Watch'),
                  SizedBox(height: 12),
                  _MarketList(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const _HomeNavigation(),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.themeMode, required this.onThemeChanged});

  final ThemeMode themeMode;
  final VoidCallback onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDark = themeMode == ThemeMode.dark;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Row(
        children: [
          _IconButton(icon: Icons.menu_rounded, onPressed: () {}),
          const Spacer(),
          Text('Home', style: textTheme.titleMedium),
          const Spacer(),
          _IconButton(
            icon: isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            onPressed: onThemeChanged,
          ),
        ],
      ),
    );
  }
}

class _PortfolioSummary extends StatelessWidget {
  const _PortfolioSummary();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppTheme.accent,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accent.withValues(alpha: 0.3),
            blurRadius: 28,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Portfolio',
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.72),
                  ),
                ),
                const Spacer(),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    child: Text(
                      '+12.8%',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              r'$53,591.85',
              style: textTheme.headlineLarge?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 88,
              width: double.infinity,
              child: CustomPaint(
                painter: _ChartPainter(
                  lineColor: Colors.white,
                  fillColor: colorScheme.primaryContainer.withValues(
                    alpha: 0.45,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  }
}

class _TrendingCoins extends StatelessWidget {
  const _TrendingCoins();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: trendingCoins.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          return _TrendingCoinCard(coin: trendingCoins[index]);
        },
      ),
    );
  }
}

class _TrendingCoinCard extends StatelessWidget {
  const _TrendingCoinCard({required this.coin});

  final CoinInfo coin;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isPositive = coin.change > 0;

    return SizedBox(
      width: 150,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CoinAvatar(symbol: coin.symbol, color: coin.color),
              const Spacer(),
              Text(coin.symbol, style: textTheme.titleMedium),
              const SizedBox(height: 4),
              Text(coin.price, style: textTheme.bodyLarge),
              const SizedBox(height: 8),
              Text(
                '${isPositive ? '+' : ''}${coin.change.toStringAsFixed(2)}%',
                style: textTheme.labelMedium?.copyWith(
                  color: isPositive ? AppTheme.success : AppTheme.danger,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MarketList extends StatelessWidget {
  const _MarketList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: marketCoins.map((coin) => _MarketTile(coin: coin)).toList(),
    );
  }
}

class _MarketTile extends StatelessWidget {
  const _MarketTile({required this.coin});

  final CoinInfo coin;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isPositive = coin.change > 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _CoinAvatar(symbol: coin.symbol, color: coin.color),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(coin.symbol, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(coin.name, style: textTheme.bodyMedium),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(coin.price, style: textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    '${isPositive ? '+' : ''}${coin.change.toStringAsFixed(1)}%',
                    style: textTheme.labelMedium?.copyWith(
                      color: isPositive ? AppTheme.success : AppTheme.danger,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CoinAvatar extends StatelessWidget {
  const _CoinAvatar({required this.symbol, required this.color});

  final String symbol;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(15),
      ),
      child: SizedBox(
        width: 42,
        height: 42,
        child: Center(
          child: Text(
            symbol.characters.first,
            style: TextStyle(
              color: color,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeNavigation extends StatelessWidget {
  const _HomeNavigation();

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.search_rounded),
          label: 'Search',
        ),
        NavigationDestination(
          icon: Icon(Icons.pie_chart_outline_rounded),
          label: 'Statistic',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          label: 'Settings',
        ),
      ],
    );
  }
}

class _IconButton extends StatelessWidget {
  const _IconButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: onPressed,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        fixedSize: const Size.square(46),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  const _ChartPainter({required this.lineColor, required this.fillColor});

  final Color lineColor;
  final Color fillColor;

  static const List<double> _points = [
    0.70,
    0.76,
    0.62,
    0.65,
    0.50,
    0.55,
    0.43,
    0.48,
    0.34,
    0.38,
    0.24,
    0.30,
    0.22,
    0.18,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    final fillPath = Path();
    final step = size.width / (_points.length - 1);

    for (var index = 0; index < _points.length; index++) {
      final x = index * step;
      final y = size.height * _points[index];

      if (index == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = lineColor
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _ChartPainter oldDelegate) {
    return oldDelegate.lineColor != lineColor ||
        oldDelegate.fillColor != fillColor;
  }
}

class CoinInfo {
  const CoinInfo({
    required this.symbol,
    required this.name,
    required this.price,
    required this.change,
    required this.color,
  });

  final String symbol;
  final String name;
  final String price;
  final double change;
  final Color color;
}

const trendingCoins = [
  CoinInfo(
    symbol: 'LTC',
    name: 'Litecoin',
    price: r'$0.94',
    change: 12.49,
    color: Color(0xFF5B7CFA),
  ),
  CoinInfo(
    symbol: 'BTC',
    name: 'Bitcoin',
    price: r'$1.43',
    change: 27.46,
    color: Color(0xFFF7931A),
  ),
  CoinInfo(
    symbol: 'XMR',
    name: 'Monero',
    price: r'$0.81',
    change: 8.72,
    color: Color(0xFFFF6B35),
  ),
];

const marketCoins = [
  CoinInfo(
    symbol: 'ETH',
    name: 'Ethereum',
    price: r'$1,245.34',
    change: -0.9,
    color: Color(0xFF627EEA),
  ),
  CoinInfo(
    symbol: 'BTC',
    name: 'Bitcoin',
    price: r'$3,451.12',
    change: 1.4,
    color: Color(0xFFF7931A),
  ),
  CoinInfo(
    symbol: 'LTC',
    name: 'Litecoin',
    price: r'$2,125.68',
    change: 1.2,
    color: Color(0xFF5B7CFA),
  ),
  CoinInfo(
    symbol: 'XMR',
    name: 'Monero',
    price: r'$120.45',
    change: -0.4,
    color: Color(0xFFFF6B35),
  ),
];
