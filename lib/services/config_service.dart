import 'package:firebase_database/firebase_database.dart';
import '../models/app_config_model.dart';

class ConfigService {
  static const String databaseUrl =
      'https://erification-default-rtdb.firebaseio.com';

  final DatabaseReference _configRef = FirebaseDatabase.instanceFor(
    app: FirebaseDatabase.instance.app,
    databaseURL: databaseUrl,
  ).ref('config');

  Stream<bool> watchOrdersEnabled() {
    return _configRef.child('ordersEnabled').onValue.map(
          (e) => e.snapshot.value == null ? true : e.snapshot.value == true,
        );
  }

  Future<void> setOrdersEnabled(bool enabled) async {
    await _configRef.child('ordersEnabled').set(enabled);
  }

  Stream<AnnouncementConfig> watchAnnouncement() {
    return _configRef.child('announcement').onValue.map((e) {
      final v = e.snapshot.value;
      if (v is Map) return AnnouncementConfig.fromMap(v);
      return AnnouncementConfig();
    });
  }

  Future<void> sendAnnouncement({
    required String title,
    required String body,
    required bool enabled,
  }) async {
    await _configRef.child('announcement').set({
      'title': title.trim(),
      'body': body.trim(),
      'enabled': enabled,
      'updatedAt': ServerValue.timestamp,
    });
  }

  Stream<List<CurrencyConfig>> watchCurrencies() {
    return _configRef.child('currencies').onValue.map((e) {
      final v = e.snapshot.value;
      if (v is! Map) return <CurrencyConfig>[];
      final out = <CurrencyConfig>[];
      v.forEach((k, raw) {
        if (raw is Map) out.add(CurrencyConfig.fromMap(k.toString(), raw));
      });
      return out;
    });
  }

  Future<void> upsertCurrency(CurrencyConfig currency) async {
    await _configRef
        .child('currencies')
        .child(currency.code.toUpperCase())
        .set(currency.toMap());
  }

  Future<void> deleteCurrency(String code) async {
    await _configRef.child('currencies').child(code.toUpperCase()).remove();
  }

  Stream<List<FabricConfig>> watchFabrics() {
    return _configRef.child('fabrics').onValue.map((e) {
      final v = e.snapshot.value;
      if (v is! Map) return <FabricConfig>[];
      final out = <FabricConfig>[];
      v.forEach((k, raw) {
        if (raw is Map) out.add(FabricConfig.fromMap(k.toString(), raw));
      });
      return out;
    });
  }

  Future<void> addOrUpdateFabric(FabricConfig fabric) async {
    final ref = fabric.id.isEmpty
        ? _configRef.child('fabrics').push()
        : _configRef.child('fabrics').child(fabric.id);
    await ref.set({
      'name': fabric.name.trim(),
      'pricePerMeter': fabric.pricePerMeter,
      'active': fabric.active,
    });
  }

  Future<void> deleteFabric(String id) async {
    await _configRef.child('fabrics').child(id).remove();
  }
}
