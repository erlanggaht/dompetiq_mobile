import 'package:dio/dio.dart';
import 'package:flutter_application_1/core/config.dart';
import 'package:flutter_application_1/core/network/dio_client.dart';
import 'package:flutter_application_1/core/cache_manager.dart';

class AccountTransferService {
  final Dio _dio = DioClient.instance;

  Future<Map<String, dynamic>> loadAccounts() async {
    try {
      final response = await _dio.get(ApiRouteConfig.accountTransfers);
      return (response.data['data'] as Map).cast<String, dynamic>();
    } on DioException catch (e) {
      throw Exception(_message(e, 'Failed to load accounts'));
    }
  }

  Future<Map<String, dynamic>> transfer({
    required String requestId,
    required int fromAccountId,
    required int toAccountId,
    required int amount,
    String? note,
    required DateTime transactionDate,
  }) async {
    try {
      final response = await _dio.post(
        ApiRouteConfig.accountTransfers,
        data: {
          'requestId': requestId,
          'fromAccountId': fromAccountId,
          'toAccountId': toAccountId,
          'amount': amount,
          if (note != null && note.isNotEmpty) 'note': note,
          'transactionDate': transactionDate.toUtc().toIso8601String(),
        },
      );
      await CacheManager.clearAll();
      return (response.data['data'] as Map).cast<String, dynamic>();
    } on DioException catch (e) {
      final data = e.response?.data;
      final message =
          data?['error']?['message'] ??
          data?['message'] ??
          _message(e, 'Failed to transfer');
      throw Exception(message);
    }
  }

  Future<void> cancel(int id) async {
    try {
      await _dio.post('${ApiRouteConfig.accountTransfers}/$id/cancel');
      await CacheManager.clearAll();
    } on DioException catch (e) {
      final data = e.response?.data;
      final message =
          data?['error']?['message'] ??
          data?['message'] ??
          _message(e, 'Failed to cancel transfer');
      throw Exception(message);
    }
  }

  String _message(DioException e, String fallback) =>
      e.response?.data?['error']?['message'] ?? fallback;
}
