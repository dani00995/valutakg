import 'package:dio/dio.dart';
import 'package:valutakg/features/rates/data/models/rate_organizations_response_dto.dart';
import 'package:valutakg/features/rates/domain/failures/rates_failure.dart';

class RateOrganizationsRemoteDataSource {
  const RateOrganizationsRemoteDataSource(
    this._dio, {
    String endpoint = _defaultEndpoint,
  }) : _endpoint = endpoint;

  static const _defaultEndpoint =
      'https://banks.kg/api/rates/organizations-cached';

  final Dio _dio;
  final String _endpoint;

  Future<RateOrganizationsResponseDto> getOrganizations() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        _endpoint,
        queryParameters: const {'lang': 'ru'},
      );
      final responseData = response.data;
      if (responseData == null) {
        throw const RatesFailure('Organizations response has invalid format');
      }

      return RateOrganizationsResponseDto.fromJson(responseData);
    } on RatesFailure {
      rethrow;
    } on DioException catch (error) {
      throw RatesFailure(_mapDioError(error));
    } catch (_) {
      throw const RatesFailure('Failed to load organization rates');
    }
  }

  String _mapDioError(DioException error) {
    final statusCode = error.response?.statusCode;
    if (statusCode != null) {
      return 'Organizations request failed with status $statusCode';
    }
    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout) {
      return 'No internet connection';
    }
    return 'Failed to load organization rates';
  }
}
