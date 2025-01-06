import "package:get_storage/get_storage.dart";

class KeyValueStorage {
  KeyValueStorage._();

  static final KeyValueStorage instance = KeyValueStorage._();

  factory KeyValueStorage() => instance;

  final _box = GetStorage();

  static Future<bool> init() => GetStorage.init();

  Future<void> write(String key, dynamic value) async => _box.write(key, value);

  T? read<T>(String key) => _box.read<T>(key);
}
