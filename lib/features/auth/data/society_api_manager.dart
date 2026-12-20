import 'dart:convert';
import 'dart:io';

/// API calls used by the common Google authentication and society linking flow.
/// The Google SDK supplies the ID token; this manager exchanges it with MYCT.
class SocietyApiManager {
  SocietyApiManager({String? baseUrl, this.demoMode = false})
    : baseUrl = (baseUrl ?? _defaultBaseUrl()).replaceFirst(RegExp(r'/+$'), '');

  static String _defaultBaseUrl() {
    const configured = String.fromEnvironment('MYCT_API_BASE_URL');
    if (configured.isNotEmpty) return configured;
    return Platform.isAndroid
        ? 'http://10.0.2.2:8000'
        : 'http://localhost:8000';
  }

  final String baseUrl;
  final bool demoMode;
  String? _token;

  bool get isAuthenticated => _token != null;

  Future<Map<String, dynamic>> signInWithGoogle(String idToken) async {
    if (demoMode) {
      _token = 'local-demo-session';
      return {
        'data': {
          'token': _token,
          'user': {'name': 'Demo Resident'},
        },
      };
    }
    final result = await _request(
      'POST',
      '/api/v1/auth/google',
      body: {
        'id_token': idToken,
        'device_name': Platform.isAndroid ? 'Android' : 'iOS',
      },
      authenticated: false,
    );
    _token = _findToken(result);
    if (_token == null || _token!.isEmpty) {
      throw const SocietyApiException(
        'The server did not return an access token.',
      );
    }
    return result;
  }

  Future<Map<String, dynamic>> fetchCurrentAccount() async {
    if (demoMode) {
      return const {
        'data': {'memberships': []},
      };
    }
    return _request('GET', '/api/v1/auth/me');
  }

  Future<Map<String, dynamic>> verifyInvitationCode(
    String code, {
    String demoRole = 'HOF',
  }) async {
    if (demoMode) {
      final isHof = demoRole == 'HOF';
      return {
        'data': {
          'society_name': 'Green Valley Residency',
          'flat': 'Tower A · 101',
          'role': demoRole,
          'status': isHof ? 'Active' : 'Pending Approval',
          'code': code.trim().toUpperCase(),
        },
      };
    }
    return _request(
      'POST',
      '/api/v1/society/verify-code',
      body: {'code': code.trim().toUpperCase()},
    );
  }

  Future<Map<String, dynamic>> fetchMemberships() async {
    if (demoMode) return const {'data': <dynamic>[]};
    return _request('GET', '/api/v1/society/memberships');
  }

  Future<void> signOut() async {
    if (demoMode) {
      _token = null;
      return;
    }
    try {
      await _request(
        'POST',
        '/api/v1/auth/logout',
        body: {'clear_fcm_token': false},
      );
    } finally {
      _token = null;
    }
  }

  Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
    bool authenticated = true,
  }) async {
    final client = HttpClient();
    try {
      final request = await client.openUrl(method, Uri.parse('$baseUrl$path'));
      request.headers
        ..set(HttpHeaders.acceptHeader, 'application/json')
        ..set(HttpHeaders.contentTypeHeader, 'application/json');
      if (authenticated && _token != null) {
        request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $_token');
      }
      if (body != null) request.write(jsonEncode(body));
      final response = await request.close();
      final text = await response.transform(utf8.decoder).join();
      dynamic decoded;
      if (text.isNotEmpty) {
        try {
          decoded = jsonDecode(text);
        } on FormatException {
          decoded = {'message': text};
        }
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        final message = decoded is Map<String, dynamic>
            ? (decoded['message'] ?? decoded['error'] ?? 'Request failed')
                  .toString()
            : 'Request failed';
        throw SocietyApiException(message, statusCode: response.statusCode);
      }
      if (decoded is Map<String, dynamic>) return decoded;
      return {'data': decoded};
    } on SocietyApiException {
      rethrow;
    } on SocketException catch (error) {
      throw SocietyApiException('Could not reach MYCT API: ${error.message}');
    } finally {
      client.close(force: true);
    }
  }

  String? _findToken(Map<String, dynamic> response) {
    final data = response['data'];
    return response['token']?.toString() ??
        response['access_token']?.toString() ??
        (data is Map<String, dynamic>
            ? (data['token'] ?? data['access_token'])?.toString()
            : null);
  }
}

class SocietyApiException implements Exception {
  const SocietyApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}
