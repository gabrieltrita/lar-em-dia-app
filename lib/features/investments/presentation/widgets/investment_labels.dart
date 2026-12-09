import 'package:lar_em_dia/features/investments/domain/asset.dart';
import 'package:lar_em_dia/features/investments/domain/distribution.dart';
import 'package:lar_em_dia/features/investments/domain/investment_transaction.dart';
import 'package:lar_em_dia/features/investments/domain/net_worth.dart';
import 'package:lar_em_dia/l10n/gen/app_localizations.dart';

extension InvestmentGoalLabel on InvestmentGoal {
  String label(AppLocalizations l10n) => switch (this) {
    InvestmentGoal.income => l10n.investmentGoalIncome,
    InvestmentGoal.growth => l10n.investmentGoalGrowth,
  };
}

extension InvestmentKindLabel on InvestmentKind {
  String label(AppLocalizations l10n) => switch (this) {
    InvestmentKind.buy => l10n.investmentKindBuy,
    InvestmentKind.sell => l10n.investmentKindSell,
    InvestmentKind.split => l10n.investmentKindSplit,
    InvestmentKind.reverseSplit => l10n.investmentKindReverseSplit,
    InvestmentKind.bonus => l10n.investmentKindBonus,
  };
}

extension AssetTypeLabel on AssetType {
  String label(AppLocalizations l10n) => switch (this) {
    AssetType.stock => l10n.assetTypeStock,
    AssetType.fii => l10n.assetTypeFii,
  };

  InvestmentGoal get defaultGoal => switch (this) {
    AssetType.stock => InvestmentGoal.growth,
    AssetType.fii => InvestmentGoal.income,
  };
}

extension DistributionKindLabel on DistributionKind {
  String label(AppLocalizations l10n) => switch (this) {
    DistributionKind.fiiIncome => l10n.distributionKindFiiIncome,
    DistributionKind.dividend => l10n.distributionKindDividend,
    DistributionKind.jcp => l10n.distributionKindJcp,
  };
}

extension AssetClassLabel on AssetClass {
  String label(AppLocalizations l10n) => switch (this) {
    AssetClass.stock => l10n.assetClassStock,
    AssetClass.fii => l10n.assetClassFii,
    AssetClass.etf => l10n.assetClassEtf,
    AssetClass.internationalStock => l10n.assetClassInternationalStock,
    AssetClass.crypto => l10n.assetClassCrypto,
    AssetClass.reserve => l10n.assetClassReserve,
    AssetClass.fund => l10n.assetClassFund,
    AssetClass.cdb => l10n.assetClassCdb,
    AssetClass.selicTreasury => l10n.reserveKindSelicTreasury,
    AssetClass.fixedRate => l10n.reserveKindFixedRate,
    AssetClass.vgbl => l10n.reserveKindVgbl,
    AssetClass.pgbl => l10n.reserveKindPgbl,
    AssetClass.savings => l10n.reserveKindSavings,
    AssetClass.idle => l10n.reserveKindIdle,
  };
}

extension AllocationGroupLabel on AllocationGroup {
  String label(AppLocalizations l10n) => switch (this) {
    AllocationGroup.nationalStocks => l10n.wealthAllocationNationalStocks,
    AllocationGroup.fiis => l10n.assetClassFii,
    AllocationGroup.etfs => l10n.assetClassEtf,
    AllocationGroup.internationalStocks => l10n.assetClassInternationalStock,
    AllocationGroup.crypto => l10n.assetClassCrypto,
    AllocationGroup.fixedIncome => l10n.wealthAllocationFixedIncome,
    AllocationGroup.pension => l10n.wealthAllocationPension,
  };
}
