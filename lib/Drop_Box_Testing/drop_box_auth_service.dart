import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:test_components/Drop_Box_Testing/drop_box_config.dart';

class DropboxAuthService {
  static final DropboxAuthService _instance = DropboxAuthService._internal();
  factory DropboxAuthService() => _instance;
  DropboxAuthService._internal();
  static const String _tokenUrl = 'https://api.dropbox.com/oauth2/token';

  String? _cachedAccessToken;
  DateTime? _expiresAt;

  Future<String?> getAccessToken({bool forceRefresh = false}) async {
    final now = DateTime.now();

    if (!forceRefresh &&
        _cachedAccessToken != null &&
        _expiresAt != null &&
        now.isBefore(_expiresAt!.subtract(const Duration(seconds: 60)))) {
      return _cachedAccessToken;
    }

    try {
      final response = await http.post(
        Uri.parse(_tokenUrl),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {
          'grant_type': 'refresh_token',
          'refresh_token': DropboxConfig.refreshToken,
          'client_id': DropboxConfig.appKey,
          'client_secret': DropboxConfig.appSeciret,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final accessToken = data['access_token'] as String?;
        final expiresIn =
            (data['expires_in'] as num?)?.toInt() ?? 14400; 

        if (accessToken != null && accessToken.isNotEmpty) {
          _cachedAccessToken = accessToken;
          _expiresAt = DateTime.now().add(Duration(seconds: expiresIn));
          return _cachedAccessToken;
        }
      }

      debugPrint(
        'Failed to refresh token (${response.statusCode}): ${response.body}',
      );
      return null;
    } catch (e) {
      debugPrint('Error refreshing Dropbox token: $e');
      return null;
    }
  }
}
