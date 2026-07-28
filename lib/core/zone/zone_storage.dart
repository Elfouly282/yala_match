import '../save data/save_data.dart';

class ZoneStorageKeys {
  static const String zoneId = 'selected_zone_id';
  static const String zoneName = 'selected_zone_name';
}

class ZoneStorage {
  ZoneStorage(this._cache);

  final CacheHelper _cache;

  int? _zoneId;
  String? _zoneName;

  int? get zoneId => _zoneId;
  String? get zoneName => _zoneName;

  bool get hasZone => _zoneId != null;

  void loadFromCache() {
    final cachedId = _cache.getData(key: ZoneStorageKeys.zoneId);
    if (cachedId is int) {
      _zoneId = cachedId;
    } else if (cachedId is String) {
      _zoneId = int.tryParse(cachedId);
    }
    _zoneName = _cache.getDataString(key: ZoneStorageKeys.zoneName);
  }

  Future<void> setZone({required int id, required String name}) async {
    _zoneId = id;
    _zoneName = name;
    await _cache.saveData(key: ZoneStorageKeys.zoneId, value: id);
    await _cache.saveData(key: ZoneStorageKeys.zoneName, value: name);
  }

  Future<void> clearZone() async {
    _zoneId = null;
    _zoneName = null;
    await _cache.removeData(key: ZoneStorageKeys.zoneId);
    await _cache.removeData(key: ZoneStorageKeys.zoneName);
  }
}
