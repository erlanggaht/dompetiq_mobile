import 'package:dio/dio.dart';

import 'package:dompetiq/core/config.dart';
import 'package:dompetiq/core/cache_manager.dart';
import 'package:dompetiq/core/network/dio_client.dart';

class ResetDataService {
  Future<void> reset() async {
    try {
      await DioClient.instance.delete(ApiRouteConfig.resetData);
      await CacheManager.clearAll();
    } on DioException catch (e) {
      final message =
          e.response?.data?['error']?['message'] ?? 'Failed to reset data';
      throw Exception(message);
    }
  }
}
