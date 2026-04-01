import 'package:dio/dio.dart';
import '../models/domain_model.dart';
import '../../core/constants/api_constants.dart';

class DomainRepository {
  late final Dio _dio;

  DomainRepository() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  Future<DomainModel> fetchDomain(String domain) async {
    try {
      final response = await _dio.get(
        '${ApiConstants.registroBrPath}/$domain',
      );
      return DomainModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _handleDioException(e);
    }
  }

  Exception _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Tempo de conexão esgotado. Tente novamente.');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 404) {
          return Exception('Domínio não encontrado ou inválido.');
        }
        if (statusCode == 400) {
          return Exception('Domínio inválido. Verifique o formato informado.');
        }
        return Exception('Erro no servidor (código $statusCode).');
      case DioExceptionType.connectionError:
        return Exception('Sem conexão com a internet.');
      default:
        return Exception('Erro inesperado. Tente novamente.');
    }
  }
}