import 'dart:convert';
import 'dart:io';

import 'package:valutakg/features/credit_offers/data/models/credit_widget_response_dto.dart';
import 'package:valutakg/features/credit_offers/domain/failures/credit_offers_failure.dart';

class CreditOffersRemoteDataSource {
  CreditOffersRemoteDataSource({HttpClient? httpClient, Uri? endpoint})
    : _httpClient = httpClient ?? HttpClient(),
      _endpoint = endpoint ?? Uri.parse(_defaultEndpoint);

  static const _defaultEndpoint = 'https://api.banks.kg/api/widget/valutakg';
  static const _allowedOrigin = 'https://valuta.kg';

  final HttpClient _httpClient;
  final Uri _endpoint;

  Future<CreditWidgetResponseDto> getCreditOffers() async {
    try {
      final request = await _httpClient.getUrl(_endpoint);
      request.headers
        ..set(HttpHeaders.acceptHeader, 'application/json')
        ..set('Origin', _allowedOrigin)
        ..set(HttpHeaders.refererHeader, '$_allowedOrigin/');

      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();

      if (response.statusCode != HttpStatus.ok) {
        throw CreditOffersFailure(
          'Credit widget request failed with status ${response.statusCode}',
        );
      }

      final decodedJson = jsonDecode(responseBody);
      if (decodedJson is! Map<String, dynamic>) {
        throw const CreditOffersFailure(
          'Credit widget response has invalid format',
        );
      }

      return CreditWidgetResponseDto.fromJson(decodedJson);
    } on CreditOffersFailure {
      rethrow;
    } on SocketException {
      throw const CreditOffersFailure('No internet connection');
    } on FormatException {
      throw const CreditOffersFailure(
        'Credit widget response is not valid JSON',
      );
    } catch (_) {
      throw const CreditOffersFailure('Failed to load credit offers');
    }
  }
}
