import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:newflutter/services/shared_preferences/preferences_helper.dart';

class DioHelper {
  static final opts = BaseOptions(
    receiveDataWhenStatusError: true,
    followRedirects: false,
    validateStatus: (status) {
      return status! <= 500;
    },
  );

  static final dio = Dio(opts);

  static Future<Response?> postData(
      {required String url, Map<String, dynamic>? data}) async {
    final token = CacheHelper.getToken;
    try {
      final response = await dio.post(url,
          options: Options(headers: {'Authorization': 'Bearer $token'}),
          data: data);
      log('URL: ${response.realUri}');
      log('RESPONSE STATUS CODE:${response.statusCode}');
      log('RESPONSE DATA:${response.data}');
      log('RESPONSE REQUEST OPTIONS:${response.requestOptions.data}');

      return response;
    } catch (e) {
      log('$e');

      return e is DioException ? e.response : null;
    }
  }

  static Future<Response?> getData(
      {required String url,
      Map<String, dynamic>? data,
      Map<String, dynamic>? query}) async {
    String? token = CacheHelper.getToken;
    try {
      final response = await dio.get(url,
          options: Options(headers: {'Authorization': 'Bearer $token'}),
          data: data,
          queryParameters: query);
      log('RESPONSE STATUS CODE:${response.statusCode}');
      log('RESPONSE DATA:${response.data}');
      log('RESPONSE REQUEST OPTIONS:${response.requestOptions.data}');
      log('RESPONSE QUERYY:${response.requestOptions.queryParameters}');

      return response;
    } catch (e) {
      log('$e');

      return e is DioException ? e.response : null;
    }
  }
}
