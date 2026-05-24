import 'package:dio/dio.dart';
import 'package:valutakg/features/rates/data/models/rate_chart_response_dto.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';

class RateChartRemoteDataSource {
  const RateChartRemoteDataSource(
    this._dio, {
    String endpoint = _defaultEndpoint,
  }) : _endpoint = endpoint;

  static const _defaultEndpoint = 'https://valuta.kg/api/rates.json';

  final Dio _dio;
  final String _endpoint;

  Future<RateChartResponseDto> getRateChart(String currencyCode) async {
    try {
      final normalizedCurrency = currencyCode.toLowerCase();
      final response = await _dio.get<Map<String, dynamic>>(
        _endpoint,
        queryParameters: {'currency': normalizedCurrency},
      );
      final responseData = response.data;
      if (responseData == null) {
        throw const RatesFailure('Rate chart response has invalid format');
      }

      return RateChartResponseDto.fromJson(
        currencyCode: normalizedCurrency,
        json: responseData,
      );
    } on RatesFailure {
      rethrow;
    } on DioException catch (error) {
      throw RatesFailure(_mapDioError(error, 'Rate chart request failed'));
    } catch (_) {
      throw const RatesFailure('Failed to load rate chart');
    }
  }

  String _mapDioError(DioException error, String fallbackMessage) {
    final statusCode = error.response?.statusCode;
    if (statusCode != null) {
      return '$fallbackMessage with status $statusCode';
    }
    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout) {
      return 'No internet connection';
    }
    return fallbackMessage;
  }
}
