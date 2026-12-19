
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recipe/core/network/api_exception.dart';

class ApiService {

  ApiService({
   required http.Client client,
   required String baseUrl,
  }) : _client = client, _baseUrl = Uri.parse(baseUrl);

  final http.Client _client;
  final Uri _baseUrl;

  static const _timeout = Duration( seconds: 20 );

  final Map<String, String> _defaultHeaders = {
    'Content-Type' : 'application/json',
    'Accept' : 'application/json'
  };


  // GET METHOD
  Future<Object?> get( String endpoint , { Map<String , String>? queryParameters } ) {
    return _request('GET', endpoint, queryParameters: queryParameters );
  }
  // POST METHOD
  // PUT METHOD
  // DELETE METHOD

  Future<Object?> _request( String method , String endpoint, { Map<String , String>? queryParameters, Object? body} ) async {
    final uri = _buildUri( endpoint , queryParameters );
    try {
      final request = http.Request(method, uri);
      request.headers.addAll(_defaultHeaders);

      if (body != null) {
        request.body = jsonEncode(body);
      }

      final response = await _send(request).timeout( _timeout );

      return _handleResponse(response);

    } on TimeoutException {
      throw const ApiException(
          message: 'Request timed out, Please try again',
          type: ApiErrorType.timeout
      );
    } on http.ClientException {
      throw const ApiException(
          message: 'Unable to connect to the server',
          type: ApiErrorType.network
      );
    } on FormatException {
      throw const ApiException(
          message: 'Invalid response from the server',
          type: ApiErrorType.invalidResponse
      );
    }
  }

  Object? _handleResponse(http.Response response) {

    final statusCode = response.statusCode;

    if( statusCode >= 200 && statusCode < 300 ) {
      if( response.bodyBytes.isEmpty) {
        return null;
      }
      return jsonDecode(utf8.decode( response.bodyBytes));
    }

    throw ApiException(
        message: _getErrorMessage( statusCode),
        type: ApiErrorType.http,
        statusCode: statusCode
    );


  }

  String _getErrorMessage( int statusCode ) {

    switch ( statusCode ) {
      case 400:
        return 'Bad Request';
      case 401:
        return 'Authentication required';
      case 403:
        return 'Access denied';
      case 404:
        return 'Resource not found';
      default:
        if( statusCode >= 500) {
          return 'Server error, Please try again later';
        }

        return 'Request failed ( $statusCode ).';
    }

  }

  Future<http.Response> _send( http.Request request) async {
    final streamResponse = await _client.send(request);
    return http.Response.fromStream(streamResponse);
  }

  Uri _buildUri( String endpoint, Map<String , String>? queryParameters) {

    final basePath = _baseUrl.path.replaceFirst(RegExp(r'/+$'), '');

    final cleanEndpoint = endpoint.replaceFirst(RegExp(r'^/+'), '');

    return _baseUrl.replace( path: '$basePath/$cleanEndpoint', queryParameters: queryParameters);
  }
}