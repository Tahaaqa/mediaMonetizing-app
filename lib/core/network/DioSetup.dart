import 'package:dio/dio.dart';
import '../SharedPref/SharedPrefService.dart';
import '../utils/consts/Strings.dart';
import 'DioInterceptors.dart';


class DioClient {
  late final SharedPrefrenceServices _pref ;
  late Dio _dio;

  DioClient(this._pref) {
    _dio = Dio(
        BaseOptions(
          baseUrl: Const_Strings.base_url,
          //connectTimeout: const Duration(seconds : 10),
          //receiveTimeout: const Duration(seconds : 10),
          validateStatus: (status) {
            return status! < 487;
          },
        )
    );
    _dio.interceptors.add(DioInterceptors(_dio , _pref));

  }

  Dio get dio => _dio ;

}