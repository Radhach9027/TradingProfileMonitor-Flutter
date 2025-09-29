import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:baraka_mobile_assignment/core/data_state.dart';

class BaseRepository {
  Future<DataState<R>> makeApiCall<R>({
    required Future<HttpResponse> Function() apiCall,
    required R Function(dynamic json) parse,
  }) async {
    try {
      final httpResponse = await apiCall();
      final status = httpResponse.response.statusCode ?? 0;

      if (status >= 200 && status < 300) {
        try {
          final data = parse(httpResponse.data);
          return DataSuccess<R>(data);
        } catch (e) {
          return DataFailure<R>('Parsing error: $e');
        }
      }

      final msg = _extractMessage(httpResponse.data) ?? 'HTTP $status';
      return DataFailure<R>('Unexpected status code: $msg');
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final serverMsg = _extractMessage(e.response?.data);
      final dioMsg = e.message;
      final msg = serverMsg ?? dioMsg ?? 'Network error';

      if (status != null) {
        return DataFailure<R>('HTTP $status: $msg');
      }
      return DataFailure<R>(msg);
    } catch (e) {
      return DataFailure<R>(e.toString());
    }
  }

  String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final keys = ['userMessage', 'message', 'error', 'detail'];
      for (final k in keys) {
        final v = data[k];
        if (v is String && v.trim().isNotEmpty) return v;
      }
    }
    return null;
  }
}
