
import 'package:dio/dio.dart';

class ApiService {
  final String _baseUrl = 'https://openlibrary.org/';

  final Dio dio;

  ApiService(this.dio);

  Future<Map<String, dynamic>> get({
    required String endPoint,
  }) async {
    var response = await dio.get('$_baseUrl$endPoint');

    return response.data;
  }

  Future<Map<String, dynamic>> getRatings({
    required String workId,
  }) async {
    var response = await dio.get('${_baseUrl}works/$workId/ratings.json');

    return response.data;
  }
}
