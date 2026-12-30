//基于dio进行二次封装

import 'dart:core';

import 'package:dio/dio.dart';
import 'package:hm_shop/constants/index.dart';
import 'package:hm_shop/stores/TokenManager.dart';

class DioRequest {
  final _dio = Dio();

  //基础地址拦截器
  DioRequest() {
    _dio.options
      ..baseUrl = GlobalConstants.BASE_URL
      ..connectTimeout = Duration(seconds: GlobalConstants.TIME_OUT)
      ..sendTimeout = Duration(seconds: GlobalConstants.TIME_OUT)
      ..receiveTimeout = Duration(seconds: GlobalConstants.TIME_OUT);

    //拦截器
    _addInterceptor();
  }

  void _addInterceptor() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (request, handler) {
          //注入token
          if(tokenManager.getToken().isNotEmpty){
            request.headers={
            "Authorization":"Bearer ${tokenManager.getToken()}"
            };
          }

          handler.next(request);
        },
        onResponse: (response, handler) {
          if (response.statusCode! >= 200 &&
              response.statusCode! < 300) {
            handler.next(response);
            return;
          }

          handler.reject(
            DioException(requestOptions: response.requestOptions),
          );
        },
        onError: (error, handler) {
          // handler.reject(error);
          handler.reject(DioException(
            requestOptions: error.requestOptions, 
            message: error.response?.data["msg"]??""));
        },
      ),
    );
  }

  Future<dynamic> get(String url, {Map<String, dynamic>? params}) {
    return _handleResponse(_dio.get(url, queryParameters: params));
  }

  //定义post接口
  Future<dynamic> post(String url, {Map<String, dynamic>? data}) {
    return _handleResponse(_dio.post(url, data: data));
  }

  //进一步处理返回结果的函数
  Future<dynamic> _handleResponse(Future<Response<dynamic>> task) async {
    try {
      Response<dynamic> res = await task;
      final data = res.data as Map<String, dynamic>;

      if (data["code"] == GlobalConstants.SUCCESS_CODE) {
        return data["result"];
      }

      // throw Exception(data["msg"] ?? "Failed to load data");
      throw DioException(requestOptions: res.requestOptions,
      message: data["msg"] ?? "Failed to load data");
    } catch (e) {
      rethrow;
    }
  }
}

//单例对象
final dioRequest = DioRequest();