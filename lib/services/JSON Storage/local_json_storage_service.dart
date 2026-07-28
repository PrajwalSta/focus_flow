import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalJsonStorageService {
  LocalJsonStorageService._();

  static final LocalJsonStorageService instance =
      LocalJsonStorageService._();

  Future<void> saveJson({
    required String key,
    required Map<String, dynamic> value,
  }) async {
    final SharedPreferences preferences =
        await SharedPreferences.getInstance();

    final String encodedValue =
        jsonEncode(value);

    await preferences.setString(
      key,
      encodedValue,
    );
  }

  Future<Map<String, dynamic>?> readJson({
    required String key,
  }) async {
    final SharedPreferences preferences =
        await SharedPreferences.getInstance();

    final String? encodedValue =
        preferences.getString(key);

    if (encodedValue == null ||
        encodedValue.isEmpty) {
      return null;
    }

    final dynamic decodedValue =
        jsonDecode(encodedValue);

    if (decodedValue
        is Map<String, dynamic>) {
      return decodedValue;
    }

    return Map<String, dynamic>.from(
      decodedValue as Map,
    );
  }

  Future<void> saveJsonList({
    required String key,
    required List<Map<String, dynamic>>
        values,
  }) async {
    final SharedPreferences preferences =
        await SharedPreferences.getInstance();

    await preferences.setString(
      key,
      jsonEncode(values),
    );
  }

  Future<List<Map<String, dynamic>>>
      readJsonList({
    required String key,
  }) async {
    final SharedPreferences preferences =
        await SharedPreferences.getInstance();

    final String? encodedValue =
        preferences.getString(key);

    if (encodedValue == null ||
        encodedValue.isEmpty) {
      return <Map<String, dynamic>>[];
    }

    final dynamic decodedValue =
        jsonDecode(encodedValue);

    if (decodedValue is! List) {
      return <Map<String, dynamic>>[];
    }

    return decodedValue
        .map(
          (dynamic item) =>
              Map<String, dynamic>.from(
            item as Map,
          ),
        )
        .toList();
  }

  Future<void> remove({
    required String key,
  }) async {
    final SharedPreferences preferences =
        await SharedPreferences.getInstance();

    await preferences.remove(key);
  }

  Future<void> clearApplicationData() async {
    final SharedPreferences preferences =
        await SharedPreferences.getInstance();

    await preferences.clear();
  }
}