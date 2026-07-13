
import 'package:dio/dio.dart';



class ApiServices {

  final Dio _dio = Dio(BaseOptions(

      baseUrl: 'https://eqwcqopxhkvgiimgjytx.supabase.co/rest/v1/',

      headers: {

        "apikey":

       "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVxd2Nxb3B4aGt2Z2lpbWdqeXR4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODI4MzIzNDEsImV4cCI6MjA5ODQwODM0MX0.LqyWMhS-zG4togoWw6XSz7MZVnWUGic6MyfJNP6mMTo"
      }));

  Future<Response> getData({required String path}) async {

    return await _dio.get(path);

  }

  Future<Response> deleteData({required String path}) async {

    return await _dio.delete(path);

  }



  Future<Response> postData(

      {required String path, required Map<String, dynamic> data}) async {

    return await _dio.post(

      path,

      data: data,

    );

  }



  Future<Response>



  patchData(

      {required String path, required Map<String, dynamic> data}) async {

    return await _dio.patch(path, data: data);

  }

}


