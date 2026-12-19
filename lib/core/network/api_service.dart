
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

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

      final response = await _send(request);

      return _handleResponse(response);

    } on TimeoutException {
      print('Error');
      return null;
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