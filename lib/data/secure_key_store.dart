import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureKeyStore {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  static const String _privateKeyField = 'private_key';

  Future<void> storePrivateKey(String privateKey) async {
    await _storage.write(key: _privateKeyField, value: privateKey);
  }

  Future<String?> getPrivateKey() async {
    return await _storage.read(key: _privateKeyField);
  }

  Future<void> clear() async {
    await _storage.delete(key: _privateKeyField);
  }
}
