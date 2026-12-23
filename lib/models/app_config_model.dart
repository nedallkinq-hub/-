class CurrencyConfig {
  final String code;
  final String name;
  final String symbol;
  final double rateToBase;
  final bool active;

  CurrencyConfig({
    required this.code,
    required this.name,
    required this.symbol,
    required this.rateToBase,
    this.active = true,
  });

  Map<String, dynamic> toMap() => {
        'code': code.trim().toUpperCase(),
        'name': name.trim(),
        'symbol': symbol.trim(),
        'rateToBase': rateToBase,
        'active': active,
      };

  factory CurrencyConfig.fromMap(String key, Map<dynamic, dynamic> map) =>
      CurrencyConfig(
        code: (map['code'] ?? key).toString(),
        name: (map['name'] ?? key).toString(),
        symbol: (map['symbol'] ?? '').toString(),
        rateToBase: double.tryParse((map['rateToBase'] ?? 1).toString()) ?? 1,
        active: map['active'] != false,
      );
}

class FabricConfig {
  final String id;
  final String name;
  final double pricePerMeter;
  final bool active;

  FabricConfig({
    required this.id,
    required this.name,
    required this.pricePerMeter,
    this.active = true,
  });

  Map<String, dynamic> toMap() => {
        'name': name.trim(),
        'pricePerMeter': pricePerMeter,
        'active': active,
      };

  factory FabricConfig.fromMap(String id, Map<dynamic, dynamic> map) =>
      FabricConfig(
        id: id,
        name: (map['name'] ?? '').toString(),
        pricePerMeter:
            double.tryParse((map['pricePerMeter'] ?? 0).toString()) ?? 0,
        active: map['active'] != false,
      );
}

class AnnouncementConfig {
  final bool enabled;
  final String title;
  final String body;
  final int updatedAt;

  AnnouncementConfig({
    this.enabled = false,
    this.title = '',
    this.body = '',
    this.updatedAt = 0,
  });

  Map<String, dynamic> toMap() => {
        'enabled': enabled,
        'title': title.trim(),
        'body': body.trim(),
        'updatedAt': updatedAt,
      };

  factory AnnouncementConfig.fromMap(Map<dynamic, dynamic> map) =>
      AnnouncementConfig(
        enabled: map['enabled'] == true,
        title: (map['title'] ?? '').toString(),
        body: (map['body'] ?? '').toString(),
        updatedAt: int.tryParse((map['updatedAt'] ?? 0).toString()) ?? 0,
      );
}
