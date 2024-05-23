import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:electro_fix_application/core/constants/my_constants.dart';

class WebServices {
  Dio? dio;

  WebServices() {
    BaseOptions baseOptions = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      headers: {
        'Authorization':
            'Basic ${base64Encode(utf8.encode('user:d2d2aaf4-13f9-4dd6-8c99-2d4a309329e4'))}',
      },
    );

    dio = Dio(baseOptions);
  }

  Future<List<dynamic>> getAllRepairPosts() async {
    try {
      Response response = await dio!.get("repairPosts");
      print(response.data.toString());
      return response.data;
    } catch (e) {
      print(e.toString());
      return [];
    }
  }
}
