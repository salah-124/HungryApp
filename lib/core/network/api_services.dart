import 'package:dio/dio.dart';
import 'package:hungry_app/core/network/api_exceptions.dart';
import 'package:hungry_app/core/network/dio_client.dart';

class ApiServices {
  final DioClient _dioClient = DioClient();

  Future<dynamic> get(String endPoint, {bool isKfc = false}) async  {
    try {
       final Response = await (isKfc
      ? _dioClient.dioBurger.get(endPoint)
      : _dioClient.dio.get(endPoint));
      return Response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    }
  }

  // Future<dynamic> post(String endPoint, Map<String, dynamic> body) async {
  //   try {

  //     final Response = await _dioClient.dio.post(endPoint, data: body);

  //     return Response.data;
  //   } on DioException catch (e) {
  //     throw ApiExceptions.handelError(e);

  //   }

  // }
  Future<dynamic> post(String endPoint, Map<String, dynamic> body) async {
    try {
      print('POST START: $endPoint');

      final response = await _dioClient.dio.post(endPoint, data: body);

      print('POST DONE');
      print('STATUS: ${response.statusCode}');
      print('DATA: ${response.data}');
      print('BEFORE RETURN');

      return response.data;
    } on DioException catch (e) {
      print('DIO ERROR: $e');
      throw ApiExceptions.handelError(e);
    }
  }

  Future<dynamic> put(String endPoint, Map<String, dynamic> body) async {
    try {
      final Response = await _dioClient.dio.put(endPoint, data: body);
      return Response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    }
  }

  Future<dynamic> delete(String endPoint, Map<String, dynamic> body) async {
    try {
      final Response = await _dioClient.dio.delete(endPoint, data: body);
      return Response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    }
  }
}
