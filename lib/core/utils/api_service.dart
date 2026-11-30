
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ApiService {
  final String _baseUrl = 'https://openlibrary.org/';

  final Dio dio;

  ApiService(this.dio);




Future<Map<String, dynamic>> getBookEditions({
  required String workId,
}) async {
  var response = await dio.get(
    '${_baseUrl}works/$workId/editions.json?limit=10',
  );

  return response.data;
}


Future<String?> getFreePreviewUrl({
  required String editionId,
}) async {
  try {
    var response = await dio.get(
      '${_baseUrl}api/volumes/brief/olid/$editionId.json',
    );

    final data = response.data;
    final items = data['items'] as List?;

    if (items == null || items.isEmpty) {
      return null;
    }

    for (var item in items) {
      final status = item['status'];
      final itemUrl = item['itemURL'];

      if (status == 'full access' &&
          itemUrl is String &&
          itemUrl.isNotEmpty) {
        return itemUrl;
      }
    }

    return null;
  } catch (e) {
    debugPrint('Read API Error: $e');
    return null;
  }
}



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
