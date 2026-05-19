import 'package:dio/dio.dart';

class ApiService {
  const ApiService({required this.dio});
  final String _baseUrl = "https://www.googleapis.com/books/v1/";
  final Dio dio;

  Future<Map<String, dynamic>> get({required String ednPoint}) async {
    Response response = await dio.get(_baseUrl + ednPoint);
    return response.data;
  }
}
