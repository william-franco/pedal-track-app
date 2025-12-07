import 'package:shared_preferences/shared_preferences.dart';

abstract interface class StorageService {
  Future<void> initStorage();

  Future<bool?> getBoolValue({required String key});
  Future<void> setBoolValue({required String key, required bool value});

  Future<int?> getIntValue({required String key});
  Future<void> setIntValue({required String key, required int value});

  Future<String?> getStringValue({required String key});
  Future<void> setStringValue({required String key, required String value});

  Future<double?> getDoubleValue({required String key});
  Future<void> setDoubleValue({required String key, required double value});

  Future<List<String>?> getListStringValue({required String key});
  Future<void> setListStringValue({
    required String key,
    required List<String> value,
  });

  Future<void> removeValue({required String key});
  Future<void> clearStorage();

  Future<bool> containsKey({required String key});
  Future<Set<String>> getAllKeys();
  Future<Map<String, Object>> getAllValues();
}

class StorageServiceImpl implements StorageService {
  late final SharedPreferences _storage;

  @override
  Future<void> initStorage() async {
    try {
      _storage = await SharedPreferences.getInstance();
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<bool?> getBoolValue({required String key}) async {
    try {
      return _storage.getBool(key);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<void> setBoolValue({required String key, required bool value}) async {
    try {
      await _storage.setBool(key, value);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<int?> getIntValue({required String key}) async {
    try {
      return _storage.getInt(key);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<void> setIntValue({required String key, required int value}) async {
    try {
      await _storage.setInt(key, value);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<String?> getStringValue({required String key}) async {
    try {
      return _storage.getString(key);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<void> setStringValue({
    required String key,
    required String value,
  }) async {
    try {
      await _storage.setString(key, value);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<double?> getDoubleValue({required String key}) async {
    try {
      return _storage.getDouble(key);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<void> setDoubleValue({
    required String key,
    required double value,
  }) async {
    try {
      await _storage.setDouble(key, value);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<List<String>?> getListStringValue({required String key}) async {
    try {
      return _storage.getStringList(key);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<void> setListStringValue({
    required String key,
    required List<String> value,
  }) async {
    try {
      await _storage.setStringList(key, value);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<void> removeValue({required String key}) async {
    try {
      await _storage.remove(key);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<void> clearStorage() async {
    try {
      await _storage.clear();
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<bool> containsKey({required String key}) async {
    try {
      return _storage.containsKey(key);
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<Set<String>> getAllKeys() async {
    try {
      return _storage.getKeys();
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }

  @override
  Future<Map<String, Object>> getAllValues() async {
    try {
      final keys = _storage.getKeys();
      final map = <String, Object>{};
      for (final key in keys) {
        final value = _storage.get(key);
        if (value != null) {
          map[key] = value;
        }
      }
      return map;
    } catch (error) {
      throw Exception('StorageService: $error');
    }
  }
}
