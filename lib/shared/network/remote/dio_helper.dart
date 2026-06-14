import 'package:dio/dio.dart';

class DioHelper {
  static Dio? dio;
  static init() {
    dio = Dio(BaseOptions(
    // baseUrl: 'https://student.valuxapps.com/api/',
      baseUrl:'https://step-alpha.com/a2z_backend/public/api/',
      receiveDataWhenStatusError: true,
    ));
  }

  static Future<Response> postData({
    required String url,
    Map<String, dynamic>? query,
    required dynamic data,

    String lang = "en",
    String? token,  Null Function(int sent, int total)? onSendProgress,
  }) {
    dio!.options.headers = {
      "lang": lang,
      "Content-Type": "application/json",
      "Authorization": token ?? "",
    };
    return dio!.post(
      url,
      data: data,
      queryParameters: query,
      onSendProgress: onSendProgress
    );
  }

  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    String lang = "en",
    String? token,
  }) {
    dio!.options.headers = {
      "lang": lang,
      "Content-Type": "application/json",
      "Authorization": token,
    };
    return dio!.get(
      url,
      queryParameters: query,
    );
  }

  static Future<Response> putData({
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic>? query,
    String lang = "en",
    String? token,
  }) {
    dio!.options.headers = {
      "lang": lang,
      "Content-Type": "application/json",
      "Authorization": token,
    };
    return dio!.put(
      url,
      queryParameters: query,
      data: data,
    );
  }
}












// import 'package:dio/dio.dart';

// class DioHelper {
//   static Dio? dio;

//   static init() {
//     dio = Dio(
//       BaseOptions(
//         baseUrl: 'https://student.valuxapps.com/api/',
//         receiveDataWhenStatusError: true,
//         validateStatus: (status) => true, // add this line
//       ),
//     );

//     dio?.interceptors.add(InterceptorsWrapper(
//       onError: (error, _) {
//         if (error is DioError) {
//           String errorMessage = error.message;
//           if (error.response != null && error.response!.data != null) {
//             errorMessage = error.response!.data.toString();
//           }
//           print(errorMessage);
//         } else {
//           print(error.toString());
//         }
//       },
//     ));
//   }

//   static Future<Response> postData({
//     required String url,
//     required Map<String, dynamic> data,
//     Map<String, dynamic>? qury,
//     String lang = "en",
//     String? token,
//   }) async {
//     dio!.options.headers = {
//       'lang': lang,
//       'Authorization': token ?? '',
//       'Content-Type': 'application/json',
//     };
//     return dio!.post(
//       url,
//       data: data,
//       queryParameters: qury,
//     );
//   }

//   static Future<Response> getData({
//     required String url,
//     Map<String, dynamic>? qury,
//     String lang = "en",
//     String? token,
//   }) async {
//     dio!.options.headers = {
//       'lang': lang,
//       'Authorization': token ?? '',
//       'Content-Type': 'application/json',
//     };
//     return dio!.post(
//       url,
//       queryParameters: qury,
//     );
//   }
// }
