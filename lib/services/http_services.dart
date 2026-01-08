import 'package:dio/dio.dart';
import 'package:coincap_app/models/app_config.dart';
import 'package:get_it/get_it.dart';

class HTTPServices {
  final Dio dio = Dio();
  late final String _baseUrl;

  HTTPServices() {
    AppConfig appConfig = GetIt.instance.get<AppConfig>();
    _baseUrl = appConfig.COIN_API_BASE_URL;
  }

  Future<dynamic> get(String path) async {
    try {
      final String url = "$_baseUrl$path";
      Response response = await dio.get(url);
      return response.data;
    } catch (e) {
      print("HTTP Service: Unable to complete request");
      print(e);
      return null;
    }
  }
}
