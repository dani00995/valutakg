import 'package:dio/dio.dart';
import 'package:valutakg/features/rates/data/models/rates_widget_response_dto.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';

class RatesRemoteDataSource {
  const RatesRemoteDataSource(this._dio, {String endpoint = _defaultEndpoint})
    : _endpoint = endpoint;

  static const _defaultEndpoint = 'https://banks.kg/api/rates/widgets-cached';

  final Dio _dio;
  final String _endpoint;

  Future<RatesWidgetResponseDto> getRates() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(_endpoint);
      final responseData = response.data;
      if (responseData == null) {
        throw const RatesFailure('Rates response has invalid format');
      }

      return RatesWidgetResponseDto.fromJson(responseData);
    } on RatesFailure {
      rethrow;
    } on DioException catch (error) {
      throw RatesFailure(_mapDioError(error, 'Rates request failed'));
    } catch (_) {
      throw const RatesFailure('Failed to load currency rates');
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
