part of "hive_storage.dart";


class _HiveStorageImpl implements HiveStorage{
  final Box? box;

  _HiveStorageImpl([this.box]);

  void _throw(){
    if(box==null) throw Exception("HiveStorage was not initialized. Please run 'await HiveStorage.init()'");
  }

  @override
  String? getLang() => _getValue('lang');

  @override
  Future<void> setLang(String lang) => _setValue('lang', lang);

  @override
  String? getRefreshToken() => _getValue('rt');

  @override
  Future<void> setRefreshToken(String token) => _setValue('rt', token);

  String? _getValue(String key){
    _throw();
    return box!.get(key);
  }

  Future<void> _setValue(String key, String value) async {
    _throw();
    await box!.put(key, value);
  }
}