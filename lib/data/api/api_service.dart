import 'package:bookly/core/constants/links.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio dio;

  ApiService({required this.dio});

  Future<Map<String, dynamic>> get({required String endPoint}) async {
    var response = await dio.get('${AppLinks.urlBase}$endPoint');
    return response.data;
  }
}
