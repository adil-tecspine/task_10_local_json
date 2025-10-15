import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:task_10_local_json/service/api_exception.dart';

class ApiService {
  final http.Client _client;

  ApiService._internal([http.Client? client])
    : _client = client ?? http.Client();

  static final ApiService instance = ApiService._internal();

  factory ApiService({http.Client? client}) {
    if (client != null) {
      return ApiService._internal(client);
    }
    return instance;
  }

  static const String _defaultAuthority = 'jsonplaceholder.typicode.com';
  static const Map<String, String> _defaultHeaders = {
    'User-Agent':
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
    'Accept': 'application/json, text/plain, */*',
    'Accept-Language': 'en-US,en;q=0.9',
    'Referer': 'https://fakestoreapi.com/',
    'Connection': 'keep-alive',
  };

  Future<http.Response> get(
    String endpoint, {
    String authority = _defaultAuthority,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final normalisedEndpoint = endpoint.startsWith('/')
        ? endpoint
        : '/$endpoint';
    final uri = Uri.https(
      authority,
      normalisedEndpoint,
      queryParameters?.map((key, value) => MapEntry(key, '$value')),
    );

    final mergedHeaders = {..._defaultHeaders, if (headers != null) ...headers};

    log('GET $uri', name: 'ApiService');

    try {
      final response = await _client
          .get(uri, headers: mergedHeaders)
          .timeout(const Duration(seconds: 15));

      log('Status ${response.statusCode} for $uri', name: 'ApiService');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return response;
      }

      final preview = response.body.length > 200
          ? '${response.body.substring(0, 200)}…'
          : response.body;
      throw ApiException(
        message: 'Request to $uri failed',
        statusCode: response.statusCode,
        responseBody: preview,
      );
    } on SocketException catch (error) {
      throw ApiException(
        message: 'Network error while fetching $uri',
        cause: error,
      );
    } on TimeoutException catch (error) {
      throw ApiException(message: 'Request to $uri timed out', cause: error);
    } on http.ClientException catch (error) {
      throw ApiException(message: 'HTTP client error for $uri', cause: error);
    }
  }

  // method for post request
  Future<http.Response> post(
    String endpoint, {
    String authority = _defaultAuthority,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) async {
    final normalisedEndpoint = endpoint.startsWith('/')
        ? endpoint
        : '/$endpoint';
    final uri = Uri.https(authority, normalisedEndpoint);

    final mergedHeaders = {
      ..._defaultHeaders,
      'Content-Type': 'application/json',
      if (headers != null) ...headers,
    };

    log('POST $uri', name: 'ApiService');

    try {
      final response = await _client
          .post(uri, headers: mergedHeaders, body: body)
          .timeout(const Duration(seconds: 15));

      log('Status ${response.statusCode} for $uri', name: 'ApiService');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return response;
      }

      final preview = response.body.length > 200
          ? '${response.body.substring(0, 200)}…'
          : response.body;
      throw ApiException(
        message: 'Request to $uri failed',
        statusCode: response.statusCode,
        responseBody: preview,
      );
    } on SocketException catch (error) {
      throw ApiException(
        message: 'Network error while fetching $uri',
        cause: error,
      );
    } on TimeoutException catch (error) {
      throw ApiException(message: 'Request to $uri timed out', cause: error);
    } on http.ClientException catch (error) {
      throw ApiException(message: 'HTTP client error for $uri', cause: error);
    }
  }
}
