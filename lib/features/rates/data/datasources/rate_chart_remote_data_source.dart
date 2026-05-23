import 'dart:convert';
import 'dart:io';

import 'package:valutakg/features/rates/data/models/rate_chart_response_dto.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';

class RateChartRemoteDataSource {
  RateChartRemoteDataSource({HttpClient? httpClient, Uri? endpoint})
    : _httpClient = httpClient ?? HttpClient(),
      _endpoint = endpoint ?? Uri.parse(_defaultEndpoint);

  static const _defaultEndpoint = 'https://valuta.kg/api/rates.json';

  final HttpClient _httpClient;
  final Uri _endpoint;

  Future<RateChartResponseDto> getRateChart(String currencyCode) async {
    try {
      final normalizedCurrency = currencyCode.toLowerCase();
      final endpoint = _endpoint.replace(
        queryParameters: {'currency': normalizedCurrency},
      );
      final request = await _httpClient.getUrl(endpoint);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');

      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();

      if (response.statusCode != HttpStatus.ok) {
        throw RatesFailure(
          'Rate chart request failed with status ${response.statusCode}',
        );
      }

      final decodedJson = jsonDecode(responseBody);
      if (decodedJson is! Map<String, dynamic>) {
        throw const RatesFailure('Rate chart response has invalid format');
      }

      return RateChartResponseDto.fromJson(
        currencyCode: normalizedCurrency,
        json: decodedJson,
      );
    } on RatesFailure {
      rethrow;
    } on SocketException {
      throw const RatesFailure('No internet connection');
    } on FormatException {
      throw const RatesFailure('Rate chart response is not valid JSON');
    } catch (_) {
      throw const RatesFailure('Failed to load rate chart');
    }
  }
}
