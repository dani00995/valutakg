import 'dart:convert';
import 'dart:io';

import 'package:valutakg/features/rates/data/models/rates_widget_response_dto.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';

class RatesRemoteDataSource {
  RatesRemoteDataSource({HttpClient? httpClient, Uri? endpoint})
    : _httpClient = httpClient ?? HttpClient(),
      _endpoint = endpoint ?? Uri.parse(_defaultEndpoint);

  static const _defaultEndpoint = 'https://banks.kg/api/rates/widgets-cached';

  final HttpClient _httpClient;
  final Uri _endpoint;

  Future<RatesWidgetResponseDto> getRates() async {
    try {
      final request = await _httpClient.getUrl(_endpoint);
      final response = await request.close();
      final responseBody = await response.transform(utf8.decoder).join();

      if (response.statusCode != HttpStatus.ok) {
        throw RatesFailure(
          'Rates request failed with status ${response.statusCode}',
        );
      }

      final decodedJson = jsonDecode(responseBody);
      if (decodedJson is! Map<String, dynamic>) {
        throw const RatesFailure('Rates response has invalid format');
      }

      return RatesWidgetResponseDto.fromJson(decodedJson);
    } on RatesFailure {
      rethrow;
    } on SocketException {
      throw const RatesFailure('No internet connection');
    } on FormatException {
      throw const RatesFailure('Rates response is not valid JSON');
    } catch (_) {
      throw const RatesFailure('Failed to load currency rates');
    }
  }
}
