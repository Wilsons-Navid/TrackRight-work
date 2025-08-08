import 'package:hive_flutter/hive_flutter.dart';

class LocalStore {
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox('app');
  }

  static T? read<T>(String key) => Hive.box('app').get(key) as T?;
  static Future<void> write<T>(String key, T value) => Hive.box('app').put(key, value);
}
