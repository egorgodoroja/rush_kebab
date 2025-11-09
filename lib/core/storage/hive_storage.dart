import "package:hive_flutter/hive_flutter.dart";

part "hive_storage_impl.dart";

abstract class HiveStorage{

  String? getLang();

  Future<void> setLang(String lang);

  String? getRefreshToken();

  Future<void> setRefreshToken(String token);

  static HiveStorage _instance = _HiveStorageImpl();

  static Future<void> init() async {
    await Hive.initFlutter();

    final Box box = await Hive.openBox('box');

    _instance = _HiveStorageImpl(box);
  }

  static HiveStorage get instance => _instance;

  static HiveStorage get I => _instance;

}