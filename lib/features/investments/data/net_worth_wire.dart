import 'package:lar_em_dia/core/dates/dates.dart';
import 'package:lar_em_dia/core/network/api_client.dart';
import 'package:lar_em_dia/features/investments/domain/net_worth.dart';

abstract final class NetWorthWire {
  static String _camel(String value) => value.replaceAllMapped(
    RegExp('_([a-z])'),
    (match) => match[1]!.toUpperCase(),
  );

  static T? _byWire<T extends Enum>(List<T> values, String wire) =>
      values.where((value) => value.name == _camel(wire)).firstOrNull;

  static NetWorthSlice _slice(Json json) => NetWorthSlice(
    contributedCents: json['contributed_cents']! as int,
    valueCents: json['value_cents']! as int,
  );

  static Map<AssetClass, NetWorthSlice> _classes(
    Iterable<(String, Json)> rows,
  ) => {
    for (final (key, json) in rows)
      ?_byWire(AssetClass.values, key): _slice(json),
  };

  static NetWorth parse(Json json) => NetWorth(
    totals: _slice(json['totals']! as Json),
    classes: _classes([
      for (final item in json['classes']! as List<dynamic>)
        ((item as Json)['key']! as String, item),
    ]),
    allocation: [
      for (final item in json['allocation']! as List<dynamic>)
        if (_byWire(AllocationGroup.values, (item as Json)['group']! as String)
            case final group?)
          AllocationSlice(
            group: group,
            valueCents: item['value_cents']! as int,
            shareBps: item['share_bps']! as int,
          ),
    ],
    history: [
      for (final item in json['history']! as List<dynamic>)
        NetWorthMonth(
          month: Dates.parseMonth((item as Json)['month']! as String)!,
          total: _slice(item),
          classes: _classes([
            for (final MapEntry(:key, :value)
                in (item['classes']! as Json).entries)
              (key, value as Json),
          ]),
        ),
    ],
  );
}
