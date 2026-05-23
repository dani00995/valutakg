import 'package:flutter/material.dart';
import 'package:valutakg/features/rates/domain/entities/rates_snapshot.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';
import 'package:valutakg/features/rates/domain/use_cases/get_rates_snapshot.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_loaded_view.dart';
import 'package:valutakg/features/rates/presentation/widgets/rates_message_card.dart';

class RatesHeaderSection extends StatefulWidget {
  const RatesHeaderSection({required this.getRatesSnapshot, super.key});

  final GetRatesSnapshot getRatesSnapshot;

  @override
  State<RatesHeaderSection> createState() => _RatesHeaderSectionState();
}

class _RatesHeaderSectionState extends State<RatesHeaderSection> {
  late Future<RatesSnapshot> _ratesFuture;

  @override
  void initState() {
    super.initState();
    _ratesFuture = widget.getRatesSnapshot();
  }

  @override
  void didUpdateWidget(covariant RatesHeaderSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.getRatesSnapshot != widget.getRatesSnapshot) {
      _ratesFuture = widget.getRatesSnapshot();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<RatesSnapshot>(
      future: _ratesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const RatesMessageCard(
            message: 'Loading exchange rates...',
            isLoading: true,
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return RatesMessageCard(message: _errorMessage(snapshot.error));
        }

        return RatesLoadedView(snapshot: snapshot.data!);
      },
    );
  }

  String _errorMessage(Object? error) {
    if (error is RatesFailure) {
      return error.message;
    }
    return 'Failed to load currency rates';
  }
}
