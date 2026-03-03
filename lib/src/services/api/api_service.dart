import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:fintrack/src/config/api_endpoints.dart';
import 'package:fintrack/src/constants/app_constants.dart';
import 'package:fintrack/src/models/api/api_response.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final String baseUrl = ApiEndpoints.baseUrl;
  final Map<String, String> _defaultHeaders = ApiHeaders.defaultHeaders;

  // Add token to headers
  Map<String, String> _getHeaders(String? token) {
    if (token != null) {
      return ApiHeaders.withAuth(token);
    }
    return _defaultHeaders;
  }

  // Generic GET request
  Future<ApiResponse<T>> get<T>(
      String endpoint, {
        String? token,
        Map<String, dynamic>? queryParams,
        T Function(Object?)? fromJsonT,
      }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint').replace(
        queryParameters: queryParams,
      );

      final response = await http.get(
        uri,
        headers: _getHeaders(token),
      ).timeout(const Duration(milliseconds: AppConstants.apiTimeout));

      return _handleResponse<T>(response, fromJsonT);
    } on SocketException {
      throw Exception('No Internet connection');
    } on http.ClientException {
      throw Exception('Failed to connect to server');
    } on Exception catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Generic POST request
  Future<ApiResponse<T>> post<T>(
      String endpoint, {
        String? token,
        Object? body,
        T Function(Object?)? fromJsonT,
      }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: _getHeaders(token),
        body: body != null ? jsonEncode(body) : null,
      ).timeout(const Duration(milliseconds: AppConstants.apiTimeout));

      return _handleResponse<T>(response, fromJsonT);
    } on SocketException {
      throw Exception('No Internet connection');
    } on http.ClientException {
      throw Exception('Failed to connect to server');
    } on Exception catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Generic PUT request
  Future<ApiResponse<T>> put<T>(
      String endpoint, {
        String? token,
        Object? body,
        T Function(Object?)? fromJsonT,
      }) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl$endpoint'),
        headers: _getHeaders(token),
        body: body != null ? jsonEncode(body) : null,
      ).timeout(const Duration(milliseconds: AppConstants.apiTimeout));

      return _handleResponse<T>(response, fromJsonT);
    } on SocketException {
      throw Exception('No Internet connection');
    } on http.ClientException {
      throw Exception('Failed to connect to server');
    } on Exception catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Generic PATCH request
  Future<ApiResponse<T>> patch<T>(
      String endpoint, {
        String? token,
        Object? body,
        T Function(Object?)? fromJsonT,
      }) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl$endpoint'),
        headers: _getHeaders(token),
        body: body != null ? jsonEncode(body) : null,
      ).timeout(const Duration(milliseconds: AppConstants.apiTimeout));

      return _handleResponse<T>(response, fromJsonT);
    } on SocketException {
      throw Exception('No Internet connection');
    } on http.ClientException {
      throw Exception('Failed to connect to server');
    } on Exception catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Generic DELETE request
  Future<ApiResponse<T>> delete<T>(
      String endpoint, {
        String? token,
        T Function(Object?)? fromJsonT,
      }) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl$endpoint'),
        headers: _getHeaders(token),
      ).timeout(const Duration(milliseconds: AppConstants.apiTimeout));

      return _handleResponse<T>(response, fromJsonT);
    } on SocketException {
      throw Exception('No Internet connection');
    } on http.ClientException {
      throw Exception('Failed to connect to server');
    } on Exception catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Multipart file upload
  Future<ApiResponse<T>> uploadFile<T>(
      String endpoint, {
        required String token,
        required String filePath,
        required String fieldName,
        Map<String, String>? fields,
        T Function(Object?)? fromJsonT,
      }) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl$endpoint'),
      );

      request.headers.addAll(ApiHeaders.multipartHeaders(token));

      if (fields != null) {
        request.fields.addAll(fields);
      }

      request.files.add(await http.MultipartFile.fromPath(
        fieldName,
        filePath,
      ));

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      return _handleResponse<T>(response, fromJsonT);
    } on SocketException {
      throw Exception('No Internet connection');
    } on http.ClientException {
      throw Exception('Failed to connect to server');
    } on Exception catch (e) {
      throw Exception('Network error: $e');
    }
  }

  // Handle HTTP response
  ApiResponse<T> _handleResponse<T>(
      http.Response response,
      T Function(Object?)? fromJsonT,
      ) {
    final statusCode = response.statusCode;
    final responseBody = response.body;

    if (AppConstants.logNetworkRequests) {
      print('API Response - Status: $statusCode, Body: $responseBody');
    }

    try {
      final jsonResponse = jsonDecode(responseBody);
      final apiResponse = ApiResponse<T>.fromJson(
        jsonResponse,
        fromJsonT ?? (data) => data as T,
      );

      if (statusCode >= 200 && statusCode < 300) {
        return apiResponse;
      } else {
        throw HttpException(
          apiResponse.message,
          statusCode: statusCode,
        );
      }
    } on FormatException {
      throw Exception('Invalid response format from server');
    }
  }

  void init({required String baseUrl, required int connectTimeout, required int receiveTimeout}) {}
}

class HttpException implements Exception {
  final String message;
  final int statusCode;

  HttpException(this.message, {this.statusCode = 0});

  @override
  String toString() {
    return 'HTTP $statusCode: $message';
  }
}