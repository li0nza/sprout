import 'package:dio/dio.dart';

/// True when a [DioException] is a connectivity problem (offline, DNS, timeout)
/// rather than an HTTP response error. Web-safe (no dart:io).
bool isConnectivityError(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionError:
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return true;
    case DioExceptionType.unknown:
      // No HTTP response reached us — almost always a network failure.
      return e.response == null;
    default:
      return false;
  }
}
