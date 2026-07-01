import 'package:dio/dio.dart';
import 'package:flutter_ioc/core/network/api_endpoints.dart';
import 'package:flutter_ioc/core/network/dio_client.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';

class MenuService {
  MenuService._();

  static Future<void> taiVaLuu() async {
    final token = await LocalStorage.getToken();
    final res = await DioClient().dio.get(
      ApiEndpoints.my_menus,
      queryParameters: {'appCode': 'ioc'},
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    final list = res.data as List<dynamic>;
    await LocalStorage.luuListMenu(
      list.map((e) => Map<String, dynamic>.from(e as Map)).toList(),
    );
  }
}
