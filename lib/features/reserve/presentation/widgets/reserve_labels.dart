import 'package:lar_em_dia/core/money/rates.dart';
import 'package:lar_em_dia/features/reserve/domain/reserve.dart';
import 'package:lar_em_dia/l10n/gen/app_localizations.dart';

extension ReserveKindLabel on ReserveKind {
  String label(AppLocalizations l10n) => switch (this) {
    ReserveKind.selicTreasury => l10n.reserveKindSelicTreasury,
    ReserveKind.cdb => l10n.reserveKindCdb,
    ReserveKind.savings => l10n.reserveKindSavings,
    ReserveKind.idle => l10n.reserveKindIdle,
    ReserveKind.fixedRate => l10n.reserveKindFixedRate,
    ReserveKind.fund => l10n.reserveKindFund,
    ReserveKind.vgbl => l10n.reserveKindVgbl,
    ReserveKind.pgbl => l10n.reserveKindPgbl,
    ReserveKind.crypto => l10n.assetClassCrypto,
    ReserveKind.internationalStock => l10n.assetClassInternationalStock,
    ReserveKind.etf => l10n.assetClassEtf,
  };
}

extension ReserveMovementKindLabel on ReserveMovementKind {
  String label(AppLocalizations l10n) => switch (this) {
    ReserveMovementKind.deposit => l10n.reserveMovementDeposit,
    ReserveMovementKind.withdrawal => l10n.reserveMovementWithdrawal,
    ReserveMovementKind.anchor => l10n.reserveMovementAnchor,
  };
}

extension ReserveAccountDescription on ReserveAccount {
  String description(AppLocalizations l10n) {
    final rate = switch ((kind, cdiPercentBps, annualRateBps)) {
      (final kind, final int bps, _) when kind.usesCdiPercent =>
        l10n.reserveRateCdi(Rates.percentFromBps(bps)),
      (ReserveKind.fixedRate, _, final int bps) => l10n.reserveRateAnnual(
        Rates.percentFromBps(bps),
      ),
      _ => null,
    };
    return [
      kind.label(l10n),
      ?rate,
      if (taxExempt && kind.canBeExempt) l10n.reserveTaxExempt,
    ].join(' · ');
  }
}
