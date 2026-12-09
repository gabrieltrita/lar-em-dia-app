import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:lar_em_dia/core/money/per_share.dart';
import 'package:lar_em_dia/features/investments/domain/portfolio.dart';

part 'net_worth.freezed.dart';

enum AssetClass {
  stock,
  fii,
  etf,
  internationalStock,
  crypto,
  reserve,
  fund,
  cdb,
  selicTreasury,
  fixedRate,
  vgbl,
  pgbl,
  savings,
  idle;

  bool get isListed => this == stock || this == fii;
}

enum AllocationGroup {
  nationalStocks,
  fiis,
  etfs,
  internationalStocks,
  crypto,
  fixedIncome,
  pension,
}

@freezed
abstract class NetWorthSlice with _$NetWorthSlice {
  const factory({required int contributedCents, required int valueCents}) =
      _NetWorthSlice;

  const new _();

  static const empty = NetWorthSlice(contributedCents: 0, valueCents: 0);

  int get gainCents => valueCents - contributedCents;

  int? get gainBps => PerShare.basisPoints(gainCents, contributedCents);
}

@freezed
abstract class AllocationSlice with _$AllocationSlice {
  const factory({
    required AllocationGroup group,
    required int valueCents,
    required int shareBps,
  }) = _AllocationSlice;
}

@freezed
abstract class NetWorthMonth with _$NetWorthMonth {
  const factory({
    required DateTime month,
    required NetWorthSlice total,
    required Map<AssetClass, NetWorthSlice> classes,
  }) = _NetWorthMonth;

  const new _();

  NetWorthSlice slice(AssetClass? filter) =>
      filter == null ? total : classes[filter] ?? NetWorthSlice.empty;
}

@freezed
abstract class NetWorth with _$NetWorth {
  const factory({
    required NetWorthSlice totals,
    required Map<AssetClass, NetWorthSlice> classes,
    required List<AllocationSlice> allocation,
    required List<NetWorthMonth> history,
  }) = _NetWorth;

  const new _();

  static const empty = NetWorth(
    totals: NetWorthSlice.empty,
    classes: {},
    allocation: [],
    history: [],
  );

  bool get isEmpty => classes.isEmpty;

  NetWorthSlice slice(AssetClass? filter) =>
      filter == null ? totals : classes[filter] ?? NetWorthSlice.empty;

  List<PortfolioMonth> historyFor(AssetClass? filter) => [
    for (final row in history)
      PortfolioMonth(
        month: row.month,
        contributedCents: row.slice(filter).contributedCents,
        marketValueCents: row.slice(filter).valueCents,
      ),
  ];
}
