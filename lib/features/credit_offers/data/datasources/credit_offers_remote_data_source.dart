import 'package:dio/dio.dart';
import 'package:valutakg/features/credit_offers/data/models/credit_widget_response_dto.dart';
import 'package:valutakg/features/credit_offers/domain/failures/credit_offers_failure.dart';

class CreditOffersRemoteDataSource {
  const CreditOffersRemoteDataSource(
    this._dio, {
    String endpoint = _defaultEndpoint,
  }) : _endpoint = endpoint;

  static const _defaultEndpoint = 'https://api.banks.kg/api/widget/valutakg';
  static const _allowedOrigin = 'https://valuta.kg';

  final Dio _dio;
  final String _endpoint;

  Future<CreditWidgetResponseDto> getCreditOffers() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        _endpoint,
        options: Options(
          headers: const {
            'Origin': _allowedOrigin,
            'Referer': '$_allowedOrigin/',
          },
        ),
      );
      final responseData = response.data;
      if (responseData == null) {
        throw const CreditOffersFailure(
          'Credit widget response has invalid format',
        );
      }

      return CreditWidgetResponseDto.fromJson(responseData);
    } on CreditOffersFailure {
      rethrow;
    } on DioException catch (error) {
      throw CreditOffersFailure(
        _mapDioError(error, 'Credit widget request failed'),
      );
    } catch (_) {
      throw const CreditOffersFailure('Failed to load credit offers');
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
